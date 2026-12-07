# Retail lab route: what connects and what stays separate

The course follows one **design** from landing to handover. The supplied
examples do not all use one shared dataset. Follow the lesson objectives in
order, but connect items only after checking the schema and batch contract.
Use an authorized, isolated workspace with an available Fabric capacity or
trial. Confirm permissions and possible charges before enabling a schedule,
trigger, connector or write activity. Offline checks need no Fabric credentials.

## Build and verify one consistent project

1. **Declare landing and grain.** Start with [lesson 5's retail files](modules/01/lessons/05-choose-the-lab-scope-and-sample-data/practice/README.md).
   Use B001 for the worked baseline, B002 for defect detection (reuse the B001
   references), and B003 for missing-file detection. Write your own manifest
   saying which files are per-batch and which references are shared, where each
   lands, and how to identify a repeat of the same frozen input. Lesson 54's
   three-file worksheet is an example, not B001's four-file manifest.
2. **Build the silver contract.** Join headers to lines by order ID and verify
   the declared order-line grain before adding product/store attributes. In B001
   the date lives on the header; price and quantity live on the line. Make
   typed dates and numeric amounts explicit, and retain source occurrence IDs
   through validation and enrichment. [Lesson 42](modules/07/lessons/42-validate-dataflow-outputs/practice/README.md)
   checks routing by physical occurrence, not by business line ID or total count.
   Declare separate rules for missing files, duplicate business keys, unknown
   references and invalid values. Passing one rule is not a quality pass.
3. **Match reporting to its input.** For the lesson 44 writer, map validated
   lines into its actual columns, including `order_status` and `net_amount`.
   The raw CSVs are not ready-made copies of this table. The
   [lesson 48 continuation](modules/08/lessons/48-milestone-4-publish-the-reporting-layer/practice/README.md)
   explains the schema variant and gives a B001 reference total of 45.50 for
   three included lines, assuming the worked inclusion policy. The
   [offline source-to-report exercise](modules/08/lessons/48-milestone-4-publish-the-reporting-layer/practice/source-to-report/README.md)
   makes that mapping runnable and checks full report grains, not just totals. Use the same
   status filter when checking all three gold grains. The full-table writer
   requires a complete intended snapshot; do not feed only the newest batch
   into a whole-table overwrite you expect to preserve history.
4. **Wire and observe operations.** Connect items only after the actual inputs,
   outputs and write scope agree. [Module 10's companion](modules/10/lessons/60-milestone-5-schedule-the-daily-load/practice/README.md)
   supplies a separate schedule/repeat exercise. In your capstone, keep the
   business date, frozen batch identity and run/attempt identity distinct. The
   [lesson 86 gate](modules/15/lessons/86-build-or-finalize-the-full-pipeline/practice/README.md)
   checks required evidence **before** reporting. The [lesson 71 view](modules/12/lessons/71-operational-dashboard/practice/README.md)
   uses the same evidence contract but describes readiness **after** a matching
   publication. The view does not block the writer. Record actual matching run
   IDs and results in lessons 87–88; do not substitute the offline answer key.
5. **Recover and hand over.** Compare the intended complete source snapshot
   and target at the chosen grain before declaring a rerun safe. [Lesson 78](modules/13/lessons/78-milestone-8-recover-a-failed-batch/practice/README.md)
   demonstrates why equal totals alone can miss substitutions. Keep original
   failure evidence, later run evidence, access decisions and known gaps.
   Disable disposable schedules and triggers when finished.

## Independent practice inputs

| Lessons | Use this dataset for | Boundary to preserve |
|---|---|---|
| [20](modules/04/lessons/20-upload-and-copy-into-the-landing-zone/inputs/README.md), [21](modules/04/lessons/21-source-metadata-and-batch-folders/inputs/README.md), [24](modules/04/lessons/24-milestone-2-land-the-retail-files/inputs/README.md) | Upload, lineage and inventory | Similar October dates and IDs do not make these the same files. Lesson 24 has flat batches of 2, 3 and 2 lines, not lesson 5's header/detail batches. |
| [27](modules/05/lessons/27-parameterize-paths-and-dates/inputs/README.md), [28](modules/05/lessons/28-copy-activity-settings/inputs/README.md), [30](modules/05/lessons/30-test-an-alternate-source-route/inputs/README.md), [32](modules/06/lessons/32-connect-to-the-landing-data/inputs/README.md) | Parameters, Copy, alternate ingestion route and preview | Use each lesson's input/path/type instructions. A successful preview or copied file is not a validated load. |
| [33](modules/06/lessons/33-power-query-transformations/practice/README.md), [34](modules/06/lessons/34-set-types-and-normalize-values/practice/README.md), [36](modules/06/lessons/36-milestone-3-create-the-validated-orders-flow/practice/README.md) | Shaping, locale conversion and validation respectively | The shaping footer, `two` quantity error and 3-valid/4-rejected split belong to different previews. The optional keyed lesson 36 fixture is the explicit bridge to lesson 42. |
| [37](modules/07/lessons/37-reference-tables-and-joins/practice/README.md), [38](modules/07/lessons/38-avoid-row-multiplication/practice/README.md), [39](modules/07/lessons/39-derived-business-columns/practice/README.md) | Left joins, grain, amounts and status rules | These are standalone inputs. P10 names differ between lessons 5 and 37. Lesson 39's 29.41 across all statuses is not a B001 total or the Completed-only 49.41 on that same fixture. |
| [62](modules/11/lessons/62-row-count-and-control-total-checks/README.md), [65](modules/11/lessons/65-quality-results-as-data/README.md), [66](modules/11/lessons/66-milestone-6-block-an-invalid-batch/README.md) | Integer-cents reconciliation, writing a check result, blocking a defective batch | Lesson 62’s `B001` is a different snapshot from lesson 5. Lesson 65 and 66 use dedicated tables and different schemas; neither directly feeds the attempt-specific checks in lessons 71 and 86. |
| [58](modules/10/lessons/58-late-and-backfilled-data/README.md) | Prior-date Delta merge and aggregate rebuild | The lesson writes disposable `lesson58_*` tables; the worked totals 115 and 30 are for its own snapshot, not lesson 24's October files. |
| [75](modules/13/lessons/75-quarantine-and-reject-paths/inputs/README.md) | Record and quarantine missing contributions | Do not fill missing files or mark the example manifest quarantined before a confirmed copy. |

An offline check is useful evidence of its stated logic only. A parser accepting
M is not a Power Query refresh; SQLite results are not a Fabric SQL endpoint or
Delta write test. Save actual workspace observations separately from fixtures and
expected outputs.
