# Lesson 66 — use the complete delivered gate contract

Read this clarification **before wiring the gate**. It supplements the existing
[CheckQuality notebook](02-CheckQuality-notebook-cells.txt),
[negative fixture](01-Deliberately-defective-orders-batch.txt), and
[baseline/practice record](03-Gold-baseline-and-milestone-practice.txt).
It does not replace or modify that notebook. Older teaching may refer to generic
`quality_results` and a negated condition. **Do not mix either older variant with
the delivered notebook and branches below.** This clarification does not certify
that any current video, image, narration or saved timeline matches these materials.

## 1. Establish the isolated lab contract

Use only an approved disposable lab lakehouse and an authorized capacity route;
review charges before any tenant execution. There is no need to create a tenant
or run a paid test merely to read this clarification. Keep the original failed
input and previous evidence. Do not point this exercise at production tables.

The notebook uses **`lesson66_quality_results`**, with exactly these six fields:
`rule_name`, `batch_id`, `severity`, `affected_count`, `sample_reference`, `status`.
It is not lesson 65's schema, generic `quality_results`, or the attempt-specific
contract in lessons 71/86. Do not rename/alias those tables to make them seem
interchangeable. Pin the intended lakehouse as the notebook default. Run one
attempt at a time with a fresh approved batch ID; this lab has no atomic
ownership or concurrency guarantee. Reusing an existing batch result is refused,
not permission to delete history or clear the guard.

Keep the established `CopyOrders` → `ValidateOrders` → `CheckQuality` sequence.
Pass pipeline `batch_id` into the notebook base parameter `batch_id` using
`@pipeline().parameters.batch_id`. The demonstration input starts at
`Files/incoming/orders/batch_id=LAB_BAD_066/orders.csv`; Copy must land that file
at `Files/bronze/orders/batch_id=LAB_BAD_066/orders.csv`. CheckQuality reads the
landed bronze file, not the input folder or only the already-filtered valid rows.

## 2. Notebook decision is not activity success

Use the supplied notebook's exact cells, including its `try_cast(quantity AS INT)`
handling, required-field/nonempty-file guards and separate final exit cell.
It writes the quality result before evaluating the gate. The strict `decide`
function permits only **one** final record equal to:

```text
(POSITIVE_QUANTITY, BLOCKING, 0, PASS)
```

The tuple is `(rule_name, severity, affected_count, status)` for the selected
batch. It returns `BLOCK` for missing, multiple or any other tuple. Exactly one
record alone is insufficient. A notebook can complete successfully while
returning `BLOCK`: it successfully detected a bad batch. That is not permission
to publish. Exceptions, missing fields or an empty source must stop publication,
not be converted to an approval. This single quantity rule is not whole-course
or all-business-rule quality acceptance.

## 3. Treat this expression and these branches as ONE inseparable pair

After CheckQuality's **on-success** dependency, use exactly:

```text
@equals(activity('CheckQuality').output.result.exitValue, 'PASS')
```

| Condition result | Branch contents | Meaning |
|---|---|---|
| True | `PublishGold` only after prerequisites | Exact explicit PASS received |
| False | `Fail`, code `QUALITY_BLOCK`, message `Quality gate blocked publication for batch` | Publication blocked |

**No mixed polarity:** do not use `@not(equals(...))` with these branches, and do
not put Fail on True with the positive expression above. A negated expression
with the opposite branches can describe equivalent logic only as a complete
alternative pair; it is **not** the variant taught by this delivered notebook.
Never combine half of each. Inspect every route into PublishGold: there must be
no separate copy, validation or on-completion bypass.

Check the actual Notebook activity output shape before relying on
`output.result.exitValue`; an error or missing/malformed output must not reach
PublishGold. Test branch/error handling only in an authorized lab. This document
has not executed that expression in Fabric and does not claim a connector or
service null/error behavior was verified.

## 4. Predict the negative fixture, then record actual observations separately

The unmodified two-row fixture has `OL6601` quantity `2` and `OL6602` quantity
`-2`. Do not repair the negative value or invent a successful run.

| Check | Expected under this contract | Observed in your lab |
|---|---|---|
| Required input | Correct batch file with two data rows, header excluded | Pending |
| Quality result | `POSITIVE_QUANTITY`, batch `LAB_BAD_066`, `BLOCKING`, `affected_count=1`, `sample_reference=order_line_id=OL6602`, `status=FAIL` | Pending |
| Notebook exit | `BLOCK` | Pending |
| Positive PASS condition | False → Fail with `QUALITY_BLOCK` | Pending |
| PublishGold | Does not run | Pending |
| Gold history | Latest version unchanged for each of `gold_daily_sales`, `gold_product_performance`, `gold_store_performance`, with no other writer | Pending |
| Control data | No completed-publication marker for this bad batch | Pending |

A prerequisite failure before a result is written is a prerequisite failure,
not a completed gate demonstration. Retain actual run ID, batch ID, activity
outcomes, quality row, and before/after history versions in resource 03. Do not
fill the observed column from this expected answer. If versions advanced,
inspect bypasses and other writers instead of assuming Fail protected gold.
If the row is absent, check the batch, bronze path and notebook lakehouse.

For the existing separate **65-minute practice**, use fresh approved batch IDs,
retain each attempt's evidence and test missing-evidence blocking as directed in
resource 03. No measured Fabric execution, table write, branch result, current
media alignment or runtime acceptance is supplied by this clarification.
