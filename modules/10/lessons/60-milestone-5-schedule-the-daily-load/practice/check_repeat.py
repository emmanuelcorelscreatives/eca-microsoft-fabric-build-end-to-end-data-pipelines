"""Read-only lesson 24 inputs and an in-memory model, not a Fabric runner."""

import csv
import json
from datetime import date
from decimal import Decimal
from pathlib import Path


FIXTURES = (
    Path(__file__).resolve().parents[4]
    / "04/lessons/24-milestone-2-land-the-retail-files/inputs"
)
FILES = {
    "batch-001": "orders_2026-10-19_batch-001.csv",
    "batch-002": "orders_2026-10-20_batch-002.csv",
}


def load(batch_id):
    with (FIXTURES / FILES[batch_id]).open(newline="", encoding="utf-8") as source:
        rows = {}
        for row in csv.DictReader(source):
            key = (batch_id, row["order_id"], row["line_id"])
            if not all(key) or key in rows:
                raise ValueError(f"Blank or repeated fixture key: {key}")
            rows[key] = (
                date.fromisoformat(row["order_date"]),
                int(row["quantity"]) * Decimal(row["unit_price"]),
            )
        return rows


def decide(completed, batch_id):
    return "skip" if batch_id in completed else "new"


def totals(rows):
    result = {}
    for business_date, amount in rows:
        key = business_date.isoformat()
        result[key] = result.get(key, Decimal("0.00")) + amount
    return {key: str(value) for key, value in sorted(result.items())}


def run():
    first, second = FILES
    a, b = load(first), load(second)
    assert (len(a), len(b)) == (2, 3)
    expected = {"2026-10-19": "33.00", "2026-10-20": "47.00"}
    target, completed, attempts = {}, set(), []
    for run_id, batch_id, rows in [("local-1", first, a), ("local-2", second, b), ("local-3", first, a)]:
        branch = decide(completed, batch_id)
        before = target.copy()
        if branch == "new":
            target.update(rows)
            completed.add(batch_id)
        else:
            assert target == before
        attempts.append([run_id, batch_id, branch])
    assert [entry[2] for entry in attempts] == ["new", "new", "skip"]
    assert completed == {first, second} and len(target) == 5
    assert totals(target.values()) == expected

    # Force both lookups to happen before either completion record exists.
    empty = set()
    choices = [decide(empty, first), decide(empty, first)]
    assert choices == ["new", "new"]
    append_target = list(a.values()) + list(a.values())
    assert len(append_target) == 4 and totals(append_target) == {"2026-10-19": "66.00"}

    # A writer succeeds, but the run fails before marking the batch complete.
    partial_target = dict(a)
    assert decide(empty, first) == "new"
    # Compare append with reapplying the same existing values to the same keys.
    assert totals(list(partial_target.values()) + list(a.values())) == {"2026-10-19": "66.00"}
    partial_target.update(a)
    assert partial_target == a and totals(partial_target.values()) == {"2026-10-19": "33.00"}
    return {
        "scope": "offline model on unchanged lesson 24 fixtures; no Fabric runs",
        "attempts": attempts,
        "serial_totals": expected,
        "overlap_choices": choices,
        "overlap_append_total": "66.00",
        "retry_after_write_append_total": "66.00",
        "retry_after_write_keyed_total_for_identical_input": "33.00",
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
