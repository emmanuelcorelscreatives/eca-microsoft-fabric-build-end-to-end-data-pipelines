# Pre-publication quality decision for one batch and one attempt

Use the [read-only decision query](quality-gate-select.sql) in your authorized
Fabric SQL endpoint. It shares the same required check IDs and final result
records as the [lesson 71 dashboard](../../../../12/lessons/71-operational-dashboard/practice/README.md),
but does **not** depend on a publication record. That record is written only
after reporting succeeds; requiring it here would make the gate circular.

## Setup and wiring

1. Finalize the batch's check contract before the run. Supply
   `dbo.required_quality_checks(batch_id, check_id)` and
   `dbo.quality_results(batch_id, run_id, check_id, status)` as documented in
   lesson 71. Use one final `Passed` or `Failed` record per check per attempt.
   If contracts change mid-lifecycle, pin and join the version for that attempt.
2. In the SQL editor substitute the two demonstration literals with your own
   authorized test values. In a pipeline, use your connector's supported bound
   parameters or a parameterized database wrapper, not raw unvalidated string
   interpolation. Map the exact pipeline batch and attempt identity used when
   writing quality results. A notebook-made UUID is not the pipeline run ID
   unless you explicitly record and use that mapping throughout.
3. Configure a Lookup after the quality results are committed. In first-row
   mode inspect the actual successful Lookup output, including `firstRow`,
   `checked_batch_id`, `checked_run_id`, the numeric `gate_pass` field,
   and the counts. The query always returns one decision row when it executes
   successfully, even if no evidence exists. Lookups with errors or unexpected
   output must not reach reporting; verify the actual shape in your connector.
4. Put reporting **only** on the branch that confirms both returned IDs match
   the requested IDs and `gate_pass` equals numeric `1`. Do not use truthiness,
   string presence, or a successful Lookup status as approval. Route `0`,
   missing or malformed output, identity mismatch, and activity error to a
   recorded blocked/failure outcome and a terminal Fail activity. Ensure that
   an expression error cannot bypass the gate via an on-completion dependency.
5. Keep the batch source and evidence stable between decision and write. Verify
   required landing, writer scope, and safe rerun behavior separately. This
   query alone does not check file arrival, grant write authority, lock the
   snapshot, or prevent a second publication. Record Published only after the
   writer succeeds and retain the run-specific evidence.

## Worked checks

Declare `schema` and `balance` for B1. For R1, one `Passed` per ID yields
`gate_pass=1`, required 2, observed 2, confirmed 2. Remove one result and the
same query yields `gate_pass=0`, required 2, observed 1, confirmed 1. The R1
results cannot satisfy R2. Failed, duplicate, missing, null or unexpected result
records cannot produce a pass. Capture the actual Lookup row, selected branch,
and resulting reporting state for both allowed and blocked attempts in your lab.

The SELECT logic passed 21 offline SQLite scenarios using bound parameters.
This verifies the decision logic, not T-SQL submission, a Fabric Lookup's output
shape, pipeline branches, or publication. Do not mark those as tested until
observed in your authorized workspace.
