# Dashboard readiness needs the whole quality contract

The original query is a teaching example for joining run evidence. It could
label a published attempt **Ready** after one passing check even if a second
required check never ran. Do not use that status as a release decision. Use the
[fail-closed query](run-status-strict.sql) after establishing the inputs below.

## Setup in your authorized lab

Use the worksheet's `expected_batches`, `pipeline_runs`, `quality_results` and
`publications` relations, all with UTC timestamps. Extend the example with:

- `required_quality_checks(batch_id, check_id)`: one row per required check ID,
  predeclared for the batch. Keep that contract frozen across attempts in this
  example. If it can change, version it and join on the applicable version;
  never reinterpret a past run using a silently changed contract.
- `quality_results(batch_id, run_id, check_id, status)`: exactly one final row
  per required check for an attempt. Status values must be `Passed` or `Failed`.
  Keep intermediate, optional or exploratory signals outside this relation.

For example, declare `shape` and `totals` for B1 before running. A succeeded run
with its own publication and one `Passed` record for each is Ready. With only
`shape` recorded it is Incomplete—even if publication exists. A `Failed` record
blocks quality. A duplicate record, undeclared or null check ID, invalid status,
or missing/invalid check contract is not Ready. Never backfill missing results
with assumed passes.

Run the SELECT in your SQL editor before saving a view. Keep unique expected
batch and run records; tie-break ordering assumes distinct run IDs for equal
start times. `publication_freshness` describes a publication timestamp relative
to the deadline; it can be On time while quality evidence remains incomplete.
Inspect status and diagnostic separately. This view does not enforce the
pre-publication decision: wire the lesson86 quality gate on the writer path,
and reconcile the actual published data using the recovery checks.

## Verified expectations and limitations

An offline SQLite test of the original and corrected queries used a fixed UTC
clock and 18 states. It reproduced the original false Ready and checked the
corrected result for complete, missing, duplicate, malformed and stale-attempt
evidence, blocked quality, failed and running attempts, and missing/future runs.
An earlier successful attempt's records do not satisfy the latest attempt.
This is query-logic evidence only: Fabric SQL endpoint execution, permissions,
writer enforcement and live dashboard results have not been verified here.
