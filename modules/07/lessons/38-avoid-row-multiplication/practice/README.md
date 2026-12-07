# Header versus detail grain: complete practice queries

In a separate practice Dataflow Gen2 create blank queries named `Orders`,
`OrderLines` and `CompareGrains`, using these files in Advanced Editor:

- [Orders](Orders.m)
- [OrderLines](OrderLines.m)
- [CompareGrains](CompareGrains.m)

`CompareGrains` returns a record of four tables for inspection. Click each table
value in the preview; do not configure the record itself as a Lakehouse output.
HeaderKeyCounts should contain O-101=1 and O-102=1; DetailKeyCounts should have
three distinct OrderID/LineID pairs with1each. ExpandedDetails has3rows because
O-101 has2details. That is correct **at line grain**, not at header grain.
OrderGrain aggregates the detail side first and returns2rows: O-101=2lines,
O-102=1line. Missing detail does not disappear: adding O-103 to the headers
should retain it with null LineCount, not prove zero lines were received.

Do not test detail uniqueness using LineID alone: L-1 legitimately occurs under
both O-101 and O-102. Conversely, a repeated pair requires investigation.
Aggregate only when the intended metric/grain permits it; aggregation is not a
repair for duplicated source records. Keep unmatched headers visible and decide
according to your declared completeness contract.

The rows parsed from the M fixtures were checked with real SQLite joins and
aggregations, including an unmatched header. Microsoft parser6.1.0 accepted the
three query snippets. Live Power Query refresh and Lakehouse output were not
executed. This is a small synthetic grain demonstration, not a continuation of
the course-opening B001 IDs or evidence of your own batch's correctness.
