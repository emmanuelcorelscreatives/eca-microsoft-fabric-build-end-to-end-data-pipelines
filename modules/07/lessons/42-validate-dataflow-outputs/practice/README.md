# Silver validation: reconcile identities, not just counts

The original notebook checks source=valid+rejected and valid=enriched, which are
useful first checks but not sufficient. Dropping source row b and duplicating a
can preserve both equalities. Use the [read-only reconciliation query](line-reconciliation.sql)
to inspect the same stable batch at line identity level.

## Required identity contract

Preserve a non-null, nonblank `source_line_key` for **each physical input row
occurrence** from landing through valid/rejected/enriched outputs. For example,
a frozen input manifest plus file identity and stable record ordinal can identify
an occurrence, but document how it is actually produced in your ingestion. A raw
business `line_id` may repeat (the course's B002 has that defect), so it is not
a safe substitute. Do not derive a new row_number in independently reordered
output queries or hash only business values: identical duplicate records would
collapse to the same identity. Do not change data just to make the check pass.

In a Fabric notebook, after adapting the original batch-filtered DataFrames:

```python
raw.select("source_line_key").createOrReplaceTempView("source_lines")
valid.select("source_line_key").createOrReplaceTempView("valid_lines")
rejected.select("source_line_key").createOrReplaceTempView("rejected_lines")
enriched.select("source_line_key").createOrReplaceTempView("enriched_lines")
```

Run the supplied query in a `%%sql` cell after those views exist. The course's
original CSVs do **not** contain this field. Implement and verify identity
preservation in your own authorized lab before using the query; if it is absent,
report that the line-level check is not yet available instead of inventing IDs.
For a runnable synthetic example, the [lesson 36 keyed fixture and setup](../../../../06/lessons/36-milestone-3-create-the-validated-orders-flow/practice/README.md) supplies that field before routing. This is a separate snapshot, not a change to your original input.
These views are session-local; use the same notebook session and stable batch.
No table writes are required by this check.

## Interpretation

For each source identity expect source1, valid+rejected1, and enriched=valid.
The query returns only anomalies. A line routed to both outputs, dropped source
identity, unexpected output, duplicate source identity or enrichment multiplication
is reported even when coarse counts happen to match. If your reject log has one
row per **defect**, project one rejected line per physical source identity for
this routing check, retaining the full defect log separately. Do not simply
DISTINCT away unexplained duplicates in the primary output to hide a defect.

The worked offline tests covered10states: balanced, missing/duplicated with equal
counts, enrichment key substitution, valid/rejected overlap, null/blank identity,
duplicated source identity, orphan reject, all-rejected, and empty input. Empty
input has no line anomaly; you must still verify expected files/batch coverage.
All-rejected is reconciled but not permission to publish. Follow the declared
quality gate, unknown-reference policy, amount checks and actual business rules.

These tests evaluated the SQL in SQLite. They did not verify Fabric Spark SQL,
source-key generation, Dataflow preservation, row values, amounts or a refresh.
Even identical identity counts cannot prove all business values are unchanged.
Record those limitations beside your actual validation observations.
