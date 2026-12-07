# 59. Concurrency and Overlap

[Course index](../../../../README.md)

## Learning objective

Prevent concurrent runs from corrupting shared outputs and record what happens while an earlier run remains active.

## Materials

- [Overlap observation worksheet](resources/01-Overlap-observation-worksheet.txt) — Record the two live requests and the decision made while the destination is in use.

## Scheduling and retry companion

A single pipeline’s concurrency setting does not serialize other writers to the same destination.
See the [practice setup and worked answer](../60-milestone-5-schedule-the-daily-load/practice/README.md).

## Check your understanding

A second run has a defined response when its destination is already in use.

## Next lesson

Next, process two batches under the daily plan.
