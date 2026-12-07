# Validation sample and source-line tracking

Use the [clean six-column CSV](retail_orders_validation_sample.csv) for the
original lesson. The original download includes prose before and after the CSV
payload. The clean copy preserves the three valid and four rejected examples.
Follow the original lesson to create the raw, assessed, valid and rejected
queries, and record actual results separately from these worked expectations.

## Complete Power Query setup for the original six-column sample

In a separate authorized practice Dataflow Gen2, create three blank queries:

1. Name the first `orders_assessed` and paste [validation-query.m](validation-query.m)
   in Advanced Editor. It embeds the seven original input records as text, trims
   the six source fields and applies the original first-reason rejection formula.
2. Name the second `orders_valid` and paste [valid-rows.m](valid-rows.m).
   This references `orders_assessed`, selects null rejection reasons, and only
   then converts date and quantity; invalid rows are not coerced into zero.
3. Name the third `orders_rejected` and paste [rejected-rows.m](rejected-rows.m).
   It retains original text values and reasons for investigation.

Preview the expected 7 assessed / 3 valid / 4 rejected rows before configuring
any destination. Keep the staging/assessment query without a Lakehouse output;
configure only the two actual output queries to your own lab destinations using
the original lesson. Do not write these samples into trusted production tables.
The first rejection reason is not a complete list of every defect on a row.
This formula does not check product reference membership or duplicate business
keys; do not apply its passing result as if those checks had occurred.

Microsoft's M parser accepted all three supplied snippets and rejected each
missing-`in` mutation. The assessment branch text matches the original resource
apart from indentation. The prior Python reference check supplies arithmetic/
row expectations, not M evaluation. Actual refresh, destination writes and
locale behavior remain unverified until you observe them in your own workspace.
For the keyed CSV extension below, use that source instead of the embedded
six-column table and retain its key through the column-selection steps.

## Optional continuation: make the lesson 42 identity check runnable

Use the [keyed fixture](retail_orders_with_keys.csv), or reproduce it with Python
3 from this directory (the output must be a new file):

```sh
python3 stamp_input.py retail_orders_validation_sample.csv my_keyed_sample.csv --file-id validation-sample
```

The key combines a stable manifest file ID, the SHA-256 of the frozen file bytes,
and the one-based **logical CSV record ordinal**. It identifies occurrences, not
business orders or lines. Repeating the same bytes with the same manifest ID
reproduces the keys; any edit creates a different snapshot and different keys.
In a multi-file batch give each file its own recorded manifest ID, even if two
files have identical bytes. The script handles the small course sample in memory;
it is not a production ingestion or batch-ownership system.

Import the keyed fixture into a separate copy of your Dataflow. Retain
`source_line_key` as text alongside the original six input columns when selecting
columns. Apply the original rejection formula to the original fields; retain the
key in both output branches and through any later enrichment. Do not regenerate
it after a sort, join, filter, or refresh. If your flow has seven input columns,
update the column-selection step rather than applying the six-column projection
unchanged. Record the keyed snapshot and actual refresh used by each output.

| Source record | Expected original rule result |
|---:|---|
| 1–3 | Accepted |
| 4 | invalid order_date |
| 5 | invalid quantity |
| 6 | quantity must be positive |
| 7 | missing order_id |

Use the [lesson 42 checks](../../../../07/lessons/42-validate-dataflow-outputs/practice/README.md)
with the same snapshot. This exercise supplies keys, not a new enrichment rule:
when you enrich the three valid lines, verify all three keys are preserved once.
A deliberate keyed copy with one accepted line missing and another duplicated
must return two key anomalies even if the enrichment row count is still three.
Do not introduce that fault into the original evidence or shared tables.

Actual offline tests reproduced the committed fixture, preserved all seven rows,
verified the expected split with reference Python rules, and ran the lesson 42
SQL in SQLite against correct and corrupted outputs. No Power Query M refresh,
Fabric endpoint, or live enrichment was executed. Keep those outcomes pending
until you observe them in your authorized practice workspace.
