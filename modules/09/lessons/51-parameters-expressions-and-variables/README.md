# 51. Parameters, Expressions and Variables

[Course index](../../../../README.md)

## Learning objective

Pass run date, batch ID, and paths while distinguishing parameters from temporary variables.

## Materials

- [Retail pipeline batch-context reference](resources/01-Retail-pipeline-batch-context-reference.txt) — Keep the example inputs, expressions, and checks together while editing the pipeline.

## Copy the literal expression, not the caption

Use the [batch-context reference](resources/01-Retail-pipeline-batch-context-reference.txt)
for executable syntax. The first argument in `BuildBatchContext` is `'batch='`
and **must be followed by a comma**, even if it appears split across captions:

```text
@concat('batch=', pipeline().parameters.BatchId, '; date=', pipeline().parameters.RunDate, '; source=', pipeline().parameters.SourceFolder, '; landing=', variables('LandingBatchPath'))
```

Use the exact names `BatchId`, `RunDate`, `SourceFolder` and `LandingBatchPath`
from this lesson. Run `BuildLandingPath` before `BuildBatchContext`; this only
constructs temporary text. With the worksheet defaults, the expected text is:

```text
batch=orders-20261020-01; date=2026-10-20; source=source/orders; landing=bronze/orders/run_date=2026-10-20/batch_id=orders-20261020-01/
```

An expected or evaluated string is not evidence that Copy moved a file.

## Check your understanding

Activities can share consistent batch context without hard-coded dates.

## Next lesson

Next, record what the pipeline expected and did.
