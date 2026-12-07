"""Read the course fixtures and exercise SQL against an in-memory model only."""
import csv
from collections import Counter
from contextlib import closing
from datetime import date
from decimal import Decimal
from hashlib import sha256
from io import StringIO
import json
from pathlib import Path
import re
import sqlite3

PRACTICE = Path(__file__).resolve().parents[1]
MODULES = PRACTICE.parents[3]
INPUTS = MODULES / "01/lessons/05-choose-the-lab-scope-and-sample-data/practice/inputs"
RECONCILIATION = MODULES / "07/lessons/42-validate-dataflow-outputs/practice/line-reconciliation.sql"
WRITER = (MODULES / "08/lessons/44-create-gold-reporting-tables/resources"
          / "01-Gold-reporting-tables-Spark-SQL-cells.txt")
REPORTS = {
    "gold_daily_sales": "reporting_date",
    "gold_product_performance": "reporting_date, product_id",
    "gold_store_performance": "reporting_date, store_id",
}
HEADERS = {
    "orders": "order_id,order_date,store_id,status",
    "order_lines": "line_id,order_id,product_id,quantity,unit_price",
    "products": "product_id,product_name,category",
    "stores": "store_id,store_name,region",
}


def read_csv(path, fields):
    payload = path.read_bytes()
    records = csv.reader(StringIO(payload.decode("utf-8"), newline=""), strict=True)
    header = fields.split(",")
    if next(records, None) != header:
        raise ValueError(f"Unexpected header: {path.name}")
    rows = []
    for values in records:
        if len(values) != len(header):
            raise ValueError(f"Wrong field count: {path.name}")
        rows.append(dict(zip(header, values)))
    if not rows:
        raise ValueError(f"No records: {path.name}")
    return sha256(payload).hexdigest(), rows


def unique_index(rows, key):
    result = {}
    for row in rows:
        value = row[key]
        if not value or value != value.strip() or value in result:
            raise ValueError(f"Blank, padded or duplicate {key}: {value!r}")
        result[value] = row
    return result


def canonical_date(value):
    try:
        return date.fromisoformat(value).isoformat() == value
    except ValueError:
        return False


def route_batch(root, batch):
    files = {name: root / (batch if name in ("orders", "order_lines") else "B001")
             / f"{name}.csv" for name in HEADERS}
    missing = [str(path.relative_to(root)) for path in files.values() if not path.is_file()]
    if missing:
        return {"batch": batch, "status": "incomplete", "missing": missing}
    data = {name: read_csv(path, HEADERS[name]) for name, path in files.items()}
    orders = unique_index(data["orders"][1], "order_id")
    products = unique_index(data["products"][1], "product_id")
    stores = unique_index(data["stores"][1], "store_id")
    digest, lines = data["order_lines"]
    occurrences = [f"{batch}/order_lines.csv/{digest}/{i}" for i in range(1, len(lines) + 1)]
    line_ids = Counter(line["line_id"] for line in lines)
    valid, rejected = [], []
    for source_key, line in zip(occurrences, lines):
        reasons = []
        line_id = line["line_id"]
        order = orders.get(line["order_id"])
        if not line_id or line_id != line_id.strip():
            reasons.append("invalid_line_id")
        if line_ids[line_id] > 1:
            reasons.append("duplicate_line_id")
        if not order:
            reasons.append("missing_order")
        else:
            if not canonical_date(order["order_date"]):
                reasons.append("invalid_order_date")
            if order["store_id"] not in stores:
                reasons.append("unknown_store")
            if order["status"] not in {"Completed", "Cancelled"}:
                reasons.append("unrecognized_status")
        if line["product_id"] not in products:
            reasons.append("unknown_product")
        # Fixture policy: positive whole quantities, nonnegative prices with two
        # decimal places. Compute amounts in exact integer cents, not floats.
        if not re.fullmatch(r"[1-9][0-9]{0,5}", line["quantity"]):
            reasons.append("invalid_quantity")
        if not re.fullmatch(r"[0-9]{1,9}\.[0-9]{2}", line["unit_price"]):
            reasons.append("invalid_unit_price")
        if reasons:
            rejected.append({"source_line_key": source_key, "line_id": line_id, "reasons": reasons})
            continue
        quantity = int(line["quantity"])
        amount = quantity * int(Decimal(line["unit_price"]) * 100)
        valid.append((source_key, order["order_date"], line["order_id"], line["product_id"],
                      order["store_id"], quantity, amount, order["status"]))
    orphan_orders = sorted(set(orders) - {line["order_id"] for line in lines})
    return {"batch": batch, "status": "quality_blocked" if rejected or orphan_orders else "eligible",
            "source": occurrences, "valid": valid, "rejected": rejected, "orphan_orders": orphan_orders}


def reporting_selects():
    selections = dict(re.findall(r"(?m)^CREATE OR REPLACE TABLE dbo\.(\w+) AS\n(SELECT[^;]+);",
                                 WRITER.read_text(encoding="utf-8")))
    if selections.keys() != REPORTS.keys():
        raise ValueError("Lesson 44 table contract changed; review the lab mapping")
    return selections


def check_routing(db, batch):
    # Local enrichment uses the unique reference indexes above. It cannot multiply rows.
    valid_keys = [row[0] for row in batch["valid"]]
    for table, keys in (("source_lines", batch["source"]), ("valid_lines", valid_keys),
                        ("rejected_lines", [row["source_line_key"] for row in batch["rejected"]]),
                        ("enriched_lines", valid_keys)):
        db.execute(f"CREATE TEMP TABLE {table}(source_line_key TEXT)")
        db.executemany(f"INSERT INTO {table} VALUES (?)", ((key,) for key in keys))
    return db.execute(RECONCILIATION.read_text(encoding="utf-8")).fetchall()


def build_reports(db, batch):
    if batch["status"] != "eligible":
        raise ValueError("Do not build reporting from incomplete or quality-blocked input")
    db.execute("ATTACH DATABASE ':memory:' AS dbo")
    db.execute("""CREATE TABLE dbo.validated_order_lines (
               source_line_key TEXT PRIMARY KEY, reporting_date TEXT, order_id TEXT,
               product_id TEXT, store_id TEXT, quantity INTEGER, net_amount INTEGER, order_status TEXT)""")
    db.executemany("INSERT INTO dbo.validated_order_lines VALUES (?,?,?,?,?,?,?,?)", batch["valid"])
    for table, select in reporting_selects().items():
        # Evaluate the actual SELECT using SQLite, not the Spark/Delta writer.
        db.execute(f"CREATE TABLE dbo.{table} AS {select}")


def differences(db):
    return db.execute((PRACTICE / "compare-report-grains.sql").read_text(encoding="utf-8")).fetchall()


def run(root=INPUTS):
    result = []
    for name in ("B001", "B002", "B003"):
        batch = route_batch(root, name)
        if batch["status"] == "incomplete":
            result.append(batch)
            continue
        with closing(sqlite3.connect(":memory:")) as db:
            if check_routing(db, batch):
                raise ValueError(f"Occurrence reconciliation failed for {name}")
            entry = {"batch": name, "status": batch["status"], "source_lines": len(batch["source"]),
                     "valid_lines": len(batch["valid"]), "rejected_lines": batch["rejected"],
                     "orphan_orders": batch["orphan_orders"]}
            if batch["status"] == "eligible":
                build_reports(db, batch)
                if differences(db):
                    raise ValueError(f"Gold grain comparison failed for {name}")
                entry["totals_in_cents"] = db.execute(
                    (PRACTICE / "compare-lesson44-schema.sql").read_text(encoding="utf-8")
                ).fetchall()
                entry["reports_in_cents"] = {
                    table: db.execute(f"SELECT * FROM dbo.{table} ORDER BY {grain}").fetchall()
                    for table, grain in REPORTS.items()
                }
            result.append(entry)
    return result


if __name__ == "__main__":
    print(json.dumps({"scope": "Local fixture and SQLite checks only", "batches": run()}, indent=2))
