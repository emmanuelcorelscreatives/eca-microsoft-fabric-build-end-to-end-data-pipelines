# Verify the recovered daily-sales snapshot

Use this companion only for the lesson78 **full-snapshot copy** with source
`daily_sales_ready`, destination `daily_sales`, and one non-null key per
`reporting_date, store_id`. This is not lesson44's daily-only gold table or an
incremental upsert. If your data dictionary differs, adapt all five queries to
your actual grain, exact amount type and business columns before drawing a conclusion.

## Before any recovery run

Use an authorized isolated practice workspace. Retain the failed run ID/error
and inspect all possibly written destinations. Verify the source snapshot
contains every intended batch, including previously trusted data, and contains
no unauthorized/out-of-scope batch. Compare against the control record; the
reporting result does not necessarily carry batch IDs. Confirm no other run is
writing this source or destination. Do not select overwrite for a partial
snapshot, and do not replay an append whose duplicate prevention is unproven.
Follow the original recovery worksheet to document a safe boundary, or pause if
a prior write is uncertain. This companion runs only read-only verification.

## Evaluate the same stable source and target after the run

Start with the original count/amount totals. Also run these cells individually
in the lesson's Spark SQL query context, substituting only your actual names:

1. [Duplicate or null source key](01-source-grain.sql)
2. [Duplicate or null target key](02-target-grain.sql)
3. [Source rows missing or changed in target](03-source-minus-target.sql)
4. [Unexpected or changed target rows](04-target-minus-source.sql)
5. [Unknown amounts on either side](05-unknown-amounts.sql)

For this example each check should return **no rows**. EXCEPT compares sets; it
can hide exact duplicate rows, so run both grain checks as well. Include every
relevant business column in both EXCEPT projections, in matching order and
compatible types. Neither matching totals nor matching sets prove completeness
if both tables omit an expected batch. An unexpectedly empty snapshot is not a
pass; reconcile expected coverage and counts separately. Avoid comparing tables
while writes are in progress. Do not infer success from a green run badge.

## Worked offline cases

Synthetic snapshot: S01=33.00 and S02=12.50 on 2026-10-20. An exact copy has no
findings. Changing amounts to 32.00 and 13.50 preserves the count and total45.50
while both set differences report discrepancies. Appending exact duplicates
leaves both set differences empty, but the target grain check reports each
repeated key. Wrong store, null key, unknown amount and duplicated source are
also detected by their respective checks.

These seven scenarios were evaluated in SQLite; no live Fabric pipeline, Spark
SQL execution, actual overwrite or recovery outcome was verified. Record your
own post-run observations and both attempt IDs in the recovery worksheet. If a
check returns rows, investigate rather than rerunning blindly.
