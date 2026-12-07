# 78. Milestone 8: Recover a Failed Batch

[Course index](../../../../README.md)

## Learning objective

Correct a controlled failure and rerun from a safe boundary without duplicating trusted rows.

## Materials

- [Failed-batch recovery record](resources/01-Failed-batch-recovery-record.txt) — Keep the original failure, the recovery decision, and verification evidence together without replacing one attempt with another.
- [Daily-sales verification queries](resources/02-Daily-sales-verification-queries.txt) — Compare the complete validated snapshot with the reporting result and check the example day-and-store grain.

## Read-only recovery verification

- [Key and row-level checks with worked negative cases](practice/README.md)

## Check your understanding

The corrected batch is trusted, and its earlier failure remains traceable.

## Next lesson

Next, protect the solution while giving each persona the access they need.
