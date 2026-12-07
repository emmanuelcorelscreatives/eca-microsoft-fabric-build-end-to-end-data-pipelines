# 57. Watermarks and Processed Batches

[Course index](../../../../README.md)

## Learning objective

Use a watermark or batch identifier in control data to prevent duplicate processing.

## Materials

- [Processed-batch control example](resources/01-Processed-batch-control-example.txt) — Copyable Warehouse statements and Fabric pipeline expressions for the batch-level duplicate check.

## Scheduling and retry companion

The completion Lookup skips a previously completed batch; it is not an atomic batch claim or proof that a failed run wrote nothing.
See the [practice setup and worked answer](../60-milestone-5-schedule-the-daily-load/practice/README.md).

## Check your understanding

The control record distinguishes new work from work already trusted.

## Next lesson

Next, handle a correction that belongs to an earlier business date.
