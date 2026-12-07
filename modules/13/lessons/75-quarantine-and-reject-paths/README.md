# 75. Quarantine and Reject Paths

[Course index](../../../../README.md)

## Learning objective

Separate invalid records and incomplete batches from trusted reporting data.

## Materials

- [orders.csv](resources/01-orders.csv) — Small synthetic arrived file for the incomplete-batch demonstration. Save the content as orders.csv before uploading it.
- [manifest.json](resources/02-manifest.json) — Evidence template for the demonstration batch. Save as manifest.json; update its status to QUARANTINED only after confirming the copy, and enter a real run identifier if one is available.

## Direct-import inputs

- [Clean files and expected setup](inputs/README.md)

## Check your understanding

A quarantined batch remains available to investigate without becoming trusted data.

## Next lesson

Next, choose the earliest safe point from which to rerun.
