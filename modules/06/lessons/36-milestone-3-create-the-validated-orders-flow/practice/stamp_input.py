"""Add repeatable occurrence IDs to one frozen, synthetic CSV before routing."""
import argparse
import csv
import hashlib
import io
from pathlib import Path
import re

COLUMNS = ['order_id', 'line_id', 'product_id', 'store_id', 'order_date', 'quantity']


def stamp(raw, file_id):
    if not re.fullmatch(r'[A-Za-z0-9_-]{1,80}', file_id):
        raise ValueError('file ID must be one stable manifest token: letters, numbers, _ or -')
    digest = hashlib.sha256(raw).hexdigest()
    source = csv.reader(io.StringIO(raw.decode('utf-8-sig'), newline=''), strict=True)
    if next(source, None) != COLUMNS:
        raise ValueError('unexpected input columns; use clean lesson 36 CSV')
    out = io.StringIO(newline='')
    writer = csv.writer(out, lineterminator='\n')
    writer.writerow(['source_line_key', *COLUMNS])
    for ordinal, row in enumerate(source, start=1):
        if len(row) != len(COLUMNS):
            raise ValueError(f'bad CSV structure at logical data record {ordinal}')
        writer.writerow([f'{file_id}:{digest}:{ordinal}', *row])
    if not out.getvalue().count('\n') > 1:
        raise ValueError('input contains no data records')
    return out.getvalue()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('input', type=Path)
    p.add_argument('output', type=Path)
    p.add_argument('--file-id', required=True, help='unique immutable manifest ID for this file within the batch')
    a = p.parse_args()
    try:
        payload = stamp(a.input.read_bytes(), a.file_id)
        with a.output.open('x', encoding='utf-8', newline='') as f:
            f.write(payload)
    except (OSError, ValueError, csv.Error) as e:
        raise SystemExit(str(e))


if __name__ == '__main__':
    main()
