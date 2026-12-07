# Clean retail inputs and offline worked checks

The original lesson resources have prose headers/footer around their CSV payloads.
For direct CSV import use the [clean inputs](inputs/B001/orders.csv) in this
folder, not the entire wrapped handout. All original data fields are preserved;
no invalid rows were repaired and the absent B003 lines file was not invented.

| Batch | Supplied files | Intended role |
|---|---|---|
| B001 | [orders](inputs/B001/orders.csv), [order_lines](inputs/B001/order_lines.csv), [products](inputs/B001/products.csv), [stores](inputs/B001/stores.csv) | clean baseline |
| B002 | [orders](inputs/B002/orders.csv), [order_lines](inputs/B002/order_lines.csv) | deliberately defective; reuse B001 reference data |
| B003 | [orders](inputs/B003/orders.csv) only | incomplete: order_lines.csv intentionally missing |

Keep the three batch directories distinct when landing files in your authorized
Fabric workspace. Preserve batch identifiers; never upload a made-up empty or
copied B003 lines file just to satisfy an existence check. Copy reference data
according to your declared lab design, not by pretending B002 includes new
product/store reference extracts. These examples are synthetic, not customer data.

## Setup and reproducible answers

With Python3 and no external packages, from this directory:

```sh
python3 check_inputs.py
```

This read-only fixture checker prints JSON; findings in the deliberately defective
batch are expected, so its exit0 is not a global validation-pass flag.

- B001 has2orders and3lines,2known products,2known stores. O1001 is
  2×12.50+1×8.00=33.00; O1002 is1×12.50=12.50; total45.50. This is only a
  Decimal arithmetic answer from the clean fixture, not a measured gold-table result.
- B002 has the invalid date2026-13-22 on O2002, unknown productP99 on L2002,
  quantity−2 on L2003, and L2001 repeated twice. The checker reports four rule
  findings, not four rejected rows: findings can overlap or apply to an entire
  duplicate group. Do not infer a row-routing policy or silently deduplicate.
- B003 is incomplete with order_lines.csv missing. It is not a zero-sales batch.
  Do not publish it merely because its orders file parses successfully.

Original checks and two mutations were run offline: an unrelated copied B003
lines file was detected as orphan lines; changing B001quantity changed the total.
The checker does not execute Power Query, Lakehouse writes, quality gates, retries,
control tables, metrics or gold publication. The later lesson36 flat validation
sample and its3accepted/4rejected expectation are a **different fixture**; its
formula alone does not establish B002 duplicate/product routing. Later pipeline
worksheets may expect three input files; record the actual source contract for
that exercise rather than replacing this lesson's four/two/one-file batch design.

Access, capacity and Fabric execution remain your authorized-workspace steps.
Keep expected and observed outcomes separate in the supplied evidence worksheets.
