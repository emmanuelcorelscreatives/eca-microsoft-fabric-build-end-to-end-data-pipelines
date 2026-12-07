# 66. Milestone 6: Block an Invalid Batch

[Course index](../../../../README.md)

## Learning objective

Run a deliberately defective batch, record its quality failure, and prevent its gold refresh.

## Materials

- [Deliberately defective orders batch](resources/01-Deliberately-defective-orders-batch.txt) — A small synthetic input for testing the positive-quantity publication gate.
- [CheckQuality notebook cells](resources/02-CheckQuality-notebook-cells.txt) — Write the batch-specific quality record and return a fail-closed publication decision.
- [Gold baseline and milestone practice](resources/03-Gold-baseline-and-milestone-practice.txt) — Capture evidence that the bad batch remains identifiable without changing trusted reporting.

## Read before wiring the gate

- [Delivered gate contract clarification](resources/04-Delivered-gate-contract-clarification.md) — Use the isolated table and positive PASS expression with its matching branches as one contract; expected fixture results are not measured runs.

## Import-ready fixture

- [orders.csv](inputs/orders.csv) — Upload to the incoming path in the original handout. OL6602 must remain negative; expect one issue and a blocked path, not a recorded Fabric run.
- The notebook uses its own `lesson66_quality_results` table. It is not a continuation of lesson 65’s storage schema; lessons 71 and 86 use a separate attempt-specific release contract.

## Check your understanding

A known-bad batch remains identifiable without being presented as complete.

## Next lesson

Next, read the operational evidence left by successful and stopped runs.
