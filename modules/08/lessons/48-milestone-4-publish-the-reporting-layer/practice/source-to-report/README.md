# Offline source → silver contract → reporting exercise

This is a **local reference model**, not a Fabric pipeline implementation or a
replacement for observed capstone evidence. It reads the actual lesson 5 CSVs,
uses no network/packages/credentials, and writes no source or report files.
Python 3.10+ with its standard SQLite module is sufficient. Temporary mutation
fixtures in the tests are automatically removed. From the repository root:

```sh
python3 -B modules/08/lessons/48-milestone-4-publish-the-reporting-layer/practice/source-to-report/check_retail.py
python3 -B -m unittest discover -s modules/08/lessons/48-milestone-4-publish-the-reporting-layer/practice/source-to-report -v
```

## Contract being demonstrated

- Read batch-specific orders/lines; reuse B001 product/store references for B002.
  Require all four files before routing; never fill in B003's missing lines.
- Index headers/references by unique nonblank keys. Join each physical line to
  exactly one header and check its product and store. Preserve an occurrence
  identity made from batch, file path, SHA256 of the frozen line file and parsed
  record ordinal (header excluded). Changing bytes changes identity. This is a
  local convention, not proof of identity preservation through Dataflow Gen2.
- For this exercise only: reject **all occurrences** of duplicate business line
  IDs; reject invalid dates, unknown references, unknown statuses, nonpositive
  or non-whole quantities and prices outside the stated two-decimal format.
  Completed and Cancelled are the recognized fixture statuses; only Completed
  contributes to reports. An order with no lines blocks this model. A different
  business contract needs explicit review, not silent permissive conversion.
- Check physical routing using the actual lesson 42 reconciliation SQL.
  A zero-anomaly result does not override a rejected line or a missing file.
  Block the entire batch if any row is rejected. B002 has four rejected physical
  rows but **five findings** under this policy: L2003 has two reasons. This is
  not lesson 5's original four-rule finding summary or lesson 36's 3/4 split.
- Map `orders.order_date → reporting_date`, `orders.status → order_status`,
  and retain order/product/store IDs and quantity. `net_amount` is quantity ×
  unit_price with no discount/tax/currency conversion in these fixtures.
  Locally `net_amount` and `net_sales` hold **integer cents**, so 4550 means
  45.50; this differs from the decimal-currency values in the Fabric writer.
- Evaluate the three **actual lesson 44 aggregation SELECTs**, extracted from
  its resource, in an isolated in-memory SQLite database. The local harness
  never executes Spark's CREATE OR REPLACE or connects to a SQL endpoint.
  The new [grain comparison](../compare-report-grains.sql) compares row
  signatures and multiplicities with independently aggregated eligible silver.

## Expected results and exercise/solution

| Batch | Source / valid / rejected lines | Decision | Reporting |
|---|---|---|---|
| B001 | 3 / 3 / 0 | eligible in this model | daily 1 row; product 2; store 2; each totals 4550 cents and 4 units |
| B002 | 4 / 0 / 4 | quality_blocked | no reporting tables built |
| B003 | not evaluated | incomplete | no reporting tables built |

B001 daily is 3 lines, 2 orders, 4 units, 4550 cents. Product P10 is
2 lines / 2 orders / 3 units / 3750 cents; P20 is 1 / 1 / 1 / 800.
Store S01 is 2 / 1 / 3 / 3300; S02 is 1 / 1 / 1 / 1250.
Product distinct-order counts sum to 3, not the overall 2.

1. Predict whether adding 100 cents to P10 and subtracting 100 from P20 changes
   any grand total. Run the offsetting-change test to check your prediction.
   **Solution:** totals still match; the grain query returns four signatures
   (expected and actual for each product). Empty anomalies are expected only
   for matching content, not merely matching totals.
2. Predict the effect of an identical extra S02 gold row. **Solution:** one
   signature has expected multiplicity 1 and actual 2. No DISTINCT hides it.
3. Predict whether a Cancelled 10000-cent line contributes to reporting.
   **Solution:** unfiltered silver becomes 14550; each gold remains 4550.
4. Predict B002 duplicate routing. **Solution:** both physical L2001 occurrences
   are rejected with different occurrence identities. No deduplication or
   unaffected-partial publication is performed.

The tests also assert every baseline report row, all B002 reasons, B003 absence,
blocked-writer guards, wrong distinct counts, duplicate references, malformed
prices, unknown products and invalid header dates using copied inputs.

## Applying the comparison in an authorized lab

The SQL companion is read-only and uses lesson 44's table/column names and
Completed-only filter. Use a stable, complete snapshot; inspect required schema,
null handling, rounding, currency and exact numeric types first. Do not run
integer-cent and decimal-currency variants against one another. Signature
comparison detects mismatched gold content but cannot establish that silver
itself is correct or that source files are complete. No anomalies on empty
silver/golds is not authorization to publish. No snapshot lock is acquired.

Not verified here: Power Query evaluation, Spark/Delta writes, Fabric SQL syntax
submission, endpoint synchronization, triggers, Lookup output/branch wiring,
transactional concurrency, tenant permissions, monitoring or recovery. Keep
actual IDs/times/access outcomes pending until observed. Do not copy local
`eligible` into a live quality result. This model has no external side effects,
so it cannot supply the controlled-activity-failure evidence in lesson 88.
