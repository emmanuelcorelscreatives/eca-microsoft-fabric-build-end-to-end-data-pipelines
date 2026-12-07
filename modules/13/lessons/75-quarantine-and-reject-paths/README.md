# 75. Quarantine and Reject Paths

[Course index](../../../../README.md)

## Learning objective

Separate invalid records and incomplete batches from trusted reporting data.

## Materials

- [orders.csv](resources/01-orders.csv) — Small synthetic arrived file for the incomplete-batch demonstration. Save the content as orders.csv before uploading it.
- [manifest.json](resources/02-manifest.json) — Evidence template for the demonstration batch. Save as manifest.json; update its status to QUARANTINED only after confirming the copy, and enter a real run identifier if one is available.

## Direct-import inputs

- [Clean files and expected setup](inputs/README.md)

## Confirm retention before updating the manifest

Keep the supplied [manifest template](inputs/manifest.json) unchanged and use a
working copy for `demo_incomplete_01`. It starts `AWAITING_COPY_CONFIRMATION`:
`orders.csv` is the arrived file and required `stores.csv` is missing. Confirm
that the **current** `CopyProblemBatch` run succeeded and that `orders.csv` is
present at `Files/quarantine/orders/batch=demo_incomplete_01` before marking
that working record `QUARANTINED`. Preserve the original landed file at
`Files/landing/orders/batch=demo_incomplete_01`. An empty destination folder,
prior run, or filename at a different path is not confirmation. Record a real
`pipeline_run_id` and `measured_row_counts` only if observed; otherwise keep
those fields `null`. The fixture's two rows are not copy telemetry.

This is a **copy-only** Binary retention exercise; it has no gold writer. A
successful copy verifies retention when paired with the destination check. It
does not complete the delivery, approve release, or prove that a separate real
pipeline blocks gold. For the full pipeline, trace and verify the actual quality
decision and accepted-only `PublishGold` path separately, with no quarantine
bypass. Keep batch-level missing-file evidence separate from the configured
row-level reject output; don't rename a reject table or invent missing input.

## Check your understanding

A quarantined batch remains available to investigate without becoming trusted data.

## Next lesson

Next, choose the earliest safe point from which to rerun.
