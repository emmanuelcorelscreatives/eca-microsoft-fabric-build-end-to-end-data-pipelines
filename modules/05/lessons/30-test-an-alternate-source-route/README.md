# 30. Test an Alternate Source Route

[Course index](../../../../README.md)

## Learning objective

Run an alternate source simulation or supplied extract through the parameterized pattern and compare landing evidence.

## Materials

- [orders.csv](resources/01-orders.csv) — Four-record synthetic supplied extract for the alternate-source simulation. Save the content as orders.csv before uploading it.
- [alternate-source-landing-evidence.txt](resources/02-alternate-source-landing-evidence.txt) — Record observed landing evidence for the demonstration and the separate 55-minute practice.

## Direct-import inputs

- [Clean files and expected setup](inputs/README.md)

## Before reusing the lesson 27 activity: check both path bindings

The [lesson 27 worksheet](../27-parameterize-paths-and-dates/resources/02-Ingestion-parameter-worksheet.txt)
uses **base folders** (`sourceFolder`, `destinationFolder`) and adds labeled
`/run_date=` and `/batch_id=` segments on both sides. Lesson 30's supplied-extract
example uses a **complete source batch folder** and an alternate destination
base. Do not paste the lesson 30 values into lesson 27's expressions unchanged.

| Input or path relative to Files | Lesson 30 example |
|---|---|
| `sourceFolder` (use directly; no added date/batch suffix) | `source_extract/orders/2026-10-20/ALT-20261020-01` |
| Source filename | `orders.csv` |
| `destination` (base only) | `bronze/orders/alt_extract` |
| `runDate` / `batchId` | `2026-10-20` / `ALT-20261020-01` |
| Resolved destination folder | `bronze/orders/alt_extract/2026-10-20/ALT-20261020-01` |

Confirm the actual parameter names and bindings before running. For the exact
lesson 30 pattern, the source folder reads `@pipeline().parameters.sourceFolder`
and the destination folder uses
`@concat(pipeline().parameters.destination,'/',pipeline().parameters.runDate,'/',pipeline().parameters.batchId)`.
If the existing activity uses `destinationFolder`, a different naming pattern,
or already appends date/batch to the source, explicitly reconcile **both**
bindings and the expected paths in your authorized lab before using it. Do not
rename a working/shared pipeline or run against an unresolved path. With Files
selected as the root, don't add a second `Files` prefix. A predicted path and
the extract's four data rows are expectations, not Copy activity observations.

## Check your understanding

The same ingestion pattern can accommodate another source or batch date.

## Next lesson

Next, start turning landed records into consistent data.
