"""Read-only, fixture-specific input check; not a Fabric transformation or quality policy."""
import csv
from collections import Counter
from datetime import date
from decimal import Decimal
from pathlib import Path
import json


def rows(path):
    with path.open(newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        result = list(reader)
    if not result or any(None in row or None in row.values() for row in result):
        raise ValueError(f'Incomplete CSV records: {path.name}')
    return result


def check(root):
    products = {r['product_id'] for r in rows(root / 'B001/products.csv')}
    stores = {r['store_id'] for r in rows(root / 'B001/stores.csv')}
    findings = {}
    for batch in ['B001', 'B002', 'B003']:
        orders = rows(root / batch / 'orders.csv')
        errors = []
        for r in orders:
            try:
                date.fromisoformat(r['order_date'])
            except ValueError:
                errors.append({'rule': 'invalid order date', 'order_id': r['order_id']})
            if r['store_id'] not in stores:
                errors.append({'rule': 'unknown store', 'order_id': r['order_id']})
        lines_path = root / batch / 'order_lines.csv'
        if not lines_path.exists():
            findings[batch] = {'orders': len(orders), 'complete': False,
                               'missing': ['order_lines.csv'], 'findings': errors}
            continue
        lines = rows(lines_path)
        ids = Counter(r['line_id'] for r in lines)
        for key, count in ids.items():
            if count > 1:
                errors.append({'rule': 'duplicate line ID', 'line_id': key, 'occurrences': count})
        for r in lines:
            if r['product_id'] not in products:
                errors.append({'rule': 'unknown product', 'line_id': r['line_id'], 'product_id': r['product_id']})
            if Decimal(r['quantity']) <= 0:
                errors.append({'rule': 'nonpositive quantity', 'line_id': r['line_id']})
            if r['order_id'] not in {o['order_id'] for o in orders}:
                errors.append({'rule': 'orphan line', 'line_id': r['line_id']})
        findings[batch] = {'orders': len(orders), 'lines': len(lines), 'complete': True, 'findings': errors}
        if batch == 'B001' and not errors:
            totals = {r['order_id']: Decimal(0) for r in orders}
            for r in lines:
                totals[r['order_id']] += Decimal(r['quantity']) * Decimal(r['unit_price'])
            findings[batch]['syntheticOrderTotals'] = {k: str(v) for k, v in totals.items()}
            findings[batch]['syntheticTotal'] = str(sum(totals.values()))
    return findings


if __name__ == '__main__':
    print(json.dumps(check(Path(__file__).parent / 'inputs'), indent=2))
