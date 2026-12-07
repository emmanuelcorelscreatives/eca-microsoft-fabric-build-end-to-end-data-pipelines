# 88. Process Incomplete and Failed Batches

[Course index](../../../../README.md)

## Learning objective

Produce distinct outcomes for missing input, malformed records, and a controlled activity failure.

## Materials

- [Three-batch evidence worksheet](resources/01-Three-batch-evidence-worksheet.txt) — Record what each controlled test actually produced without treating a pipeline status as proof of publication.

## Optional offline preparation

Use the [source-to-report reference exercise](../../../08/lessons/48-milestone-4-publish-the-reporting-layer/practice/source-to-report/README.md)
to predict baseline, duplicate/invalid and missing-file behavior before using a
tenant. Its B001/B002/B003 outcomes are local expectations under an explicit
policy, not observed capstone runs. It does not simulate an actual failed Fabric
activity or satisfy the run IDs, timestamps and publication checks in this lesson.

## Check your understanding

Incomplete, quality-blocked, and failed processing can be distinguished from publication.

## Next lesson

Next, show how an operator investigates and recovers the affected batch.
