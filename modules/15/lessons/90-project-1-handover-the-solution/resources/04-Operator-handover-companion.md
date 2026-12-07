# Lesson 90 — build and verify an operator-ready handover

This companion restores the detailed work behind a short handover overview.
Use it with the existing [templates](01-Handover-pack-templates.txt),
[operator acceptance checklist](02-Operator-acceptance-check.txt), and
[interface references](03-Fabric-interface-references.txt). These are instructions
and expected checks, not a record that a pipeline, learner or operator has passed.
No current video, audio, source cue or rendered screen correspondence is claimed.

## Start with a truthful submission route

A last green run is not a handover. Another operator must be able to locate the
right items, distinguish incomplete inputs from bad records and activity errors,
and identify a permitted next action without asking the builder.

Use approved existing Fabric items in the authorized workspace, or a **clearly
labeled approved evidence pack** while access is arranged. Say which parts are
runnable and which are records. A local fixture check, screenshot or materials ZIP
is not an executed Fabric solution. Do not buy capacity, start a trial, enable a
schedule or grant access just to make a form look complete. Obtain the relevant
authorization and review costs before any tenant work. Keep all records in
approved locations; never include credentials, tokens or connection secrets.

## 1. Inventory the delivered solution, not everything you considered building

In `README.md`, record each item's actual name, workspace, purpose, owner and
link: controlling pipeline, Dataflow Gen2, lakehouse, and separate reporting or
monitoring items where used. Distinguish similarly named items. Inspect the
pipeline route from landing through validation and the quality decision to gold.
If an item cannot be found or accessed, record the gap and owner; do not invent
a link or label it delivered. For evidence-only submissions, identify the capture
and its scope instead of pretending that an operator can run the original item.

## 2. Locate outputs and document what a row means

Identify raw landing under Files and its source/batch folder convention. Under
Tables, identify validated order lines, rejected records, quality results, run
control and the three gold outputs: daily sales, product performance and store
performance. Write actual locations, not guessed schema variants. Locate batch
identity and rejection reason in the reject output. Pair a table location with
a reproducible batch-scoped count or inspection, not just its name in a screenshot.

Complete `table-dictionary.csv` using the supplied header:

```csv
table,grain,key,reporting_date,source,measure_definition,rejection_treatment,last_published_batch
```

For each table state the actual grain/key, date meaning, source, measures,
inclusion/status policy and treatment of rejected lines or unknown references.
Keep refresh time/batch pending if unobserved. Daily-only is different from
store-and-day: do not describe one as the other. Use your actual names consistently.

For example, the [lesson 48 schema/grain companion](../../../../08/lessons/48-milestone-4-publish-the-reporting-layer/practice/README.md)
explains lesson 44's Completed-only writer. Its B001 **expected local fixture**
answer is 45.50 across three included lines and four units; daily/product/store
have 1/2/2 rows. Product distinct-order counts sum to 3, not the overall 2.
These are not measured totals for your submission. Same totals can hide offsetting
key-level errors; compare matched populations and full grains, not just totals.
Never overwrite a whole-table destination with only the newest batch when the
intended output must retain history.

## 3. Build an evidence index around real batches and separate attempts

Use `evidence-index.csv`:

```csv
batch_id,case,expected_inputs,observed_inputs,outcome,pipeline_run_id,quality_reference,gold_published,recovery_run_id
```

Required cases are **complete**, **incomplete**, and **failed_then_recovered**.
For each record expected and observed inputs separately, the actual outcome,
run identifier, quality evidence location and whether gold was published.
Keep original failure and later recovery as distinct references. Do not replace
a failed attempt with a successful one or treat a new run ID as a new source batch.

An incomplete batch lacks required delivery even if activities that ran are green.
A defective row can be present in an otherwise complete delivery. An activity
error is another outcome, not proof that missing-input checks were exercised.
If a required case has not been observed, mark it pending and do not claim full
acceptance. The supplied fixtures describe expected tests, not your actual runs.

From each index entry, find actual pipeline run/activity outcomes, start/end/time
zone, error where relevant, linked Dataflow Gen2 refresh, run-control record,
quality results and output counts for the **same batch and attempt**. Preserve
original evidence and use durable links/captures only where retention is allowed.
Lineage shows item relationships, not per-batch correctness. A green pipeline
status does not prove complete input or reconciled reporting.

## 4. Hand over intended AND observed access

Use `access-matrix.csv`:

```csv
principal,workspace_role,item_or_data_access,intended_access,observed_access,review_owner,action
```

Record actual groups/people and workspace roles, then separately item sharing and
data access for raw files, rejects, monitoring and gold. Explain who may run/edit,
investigate, consume reporting, and change permissions. Workspace membership does
not by itself establish every data-access route. A report reader does not
necessarily need raw lakehouse access. See the [lesson 80 access worksheet](../../../../14/lessons/80-item-and-data-permissions/README.md).

Compare intended to observed access using the intended recipient's authorized
route where possible. Record what was tested, by whom and when. Builder/admin
access is not proof of recipient access. Mark unresolved differences with an
owner/action and retain as pending; do not broaden permissions to hide a failed
check. Keep the matrix and README secret-free.

## 5. Turn README into an operational map

Record actual input locations, expected filename/batch pattern, exact parameter
names and meanings with safe valid examples, destinations and gate path. List
schedule state, time zone, frequency, start/end behavior and change owner—or
plainly say **on demand** if no schedule is active. Examples are not configured
values. Do not mix lesson 27/30/51 parameter names or path conventions.

Link `table-dictionary.csv`, `evidence-index.csv`, `access-matrix.csv` and
`runbook.md`. State manual source delivery, known schema assumptions, late-arrival
window, service window, escalation route and owners. Identify workspace and
capacity/trial ownership, usage/cost review responsibility, evidence retention
and approved teardown/stop-schedule owner. Teardown needs authorization: never
delete a shared workspace or data just because the course has ended.

## 6. Write a decision-oriented runbook, not “try again”

Start with batch identity and expected versus observed inputs. Give exact routes
to pipeline history, activity input/output, matching Dataflow refresh, run-control
status and quality evidence. State actual thresholds, quality status values and
what each means for publication. Identify the selected contract; do not merge
lesson 66's single-rule table with lessons 71/86's attempt-specific contract.

| Observed condition | Required decision and evidence |
|---|---|
| Missing required input | Keep batch untrusted; locate arrived evidence and missing-file decision; resolve or formally account for missing input before release. Quarantine copy success is not publication approval. |
| Defective data | Locate original row, preserved rejection reason and quality owner; assess the documented threshold. Do not silently repair the source or fill unknown results. |
| Failed activity | Preserve run ID/error and inspect all destinations possibly written before failure; do not infer that a failed run wrote nothing. |
| Proposed recovery | Obtain required approval; identify earliest safe rerun boundary and write semantics. Confirm input coverage and no competing write. If prior effects are uncertain, stop and reconcile, not blind replay. |
| Post-recovery | Preserve a new attempt reference, verify quality and expected batch coverage, trusted totals/grains and absence of duplicate trusted rows before closure. |

Use the [lesson 78 recovery companion](../../../../13/lessons/78-milestone-8-recover-a-failed-batch/practice/README.md)
for its explicitly scoped full-snapshot example. Whole-table overwrite needs the
complete intended snapshot. Append without proven duplicate prevention is not
safe to repeat. Count/amount agreement alone can hide substitutions; key-level
comparison and coverage checks are separate. No local SQL/reference result is
proof of a live write, safe concurrency or recipient permission.

## 7. Separate 120-minute capstone practice

This is **additional independent practice**, not playback time and not proof
that the work has already occurred. Suggested allocation totals 120 minutes:

| Minutes | Work | Check before moving on |
|---:|---|---|
| 20 | Inventory actual items and data locations | Correct names, owners, links and runnable/evidence-only route; unresolved items assigned |
| 20 | Complete dictionary and matched output checks | Actual grain/inclusion/unknown policy; observed and expected totals separated |
| 25 | Assemble the three-case evidence index | Matching batch/run/quality/output evidence; failure and recovery distinct, gaps pending |
| 15 | Review access matrix | Intended versus observed recipient route; no secrets or fabricated permission pass |
| 20 | Finish README and runbook | Parameters, real schedule/on-demand, thresholds, safe recovery, costs, retention and escalation |
| 20 | Receiving-operator walk-through and correction | Follow one batch end-to-end; repair missing links/owners/criteria and repeat |

If access, a runtime case or an approval is missing, use the time to document the
gap with evidence and an owner. Never activate resources or invent runs to meet
the time budget. Do not delete original failure records or previous submissions.

## 8. Conditional acceptance and submission

A receiving operator should use **only the pack** to locate the correct pipeline,
choose a batch from the index, retrieve its run/activity/quality/output evidence,
distinguish complete, blocked, incomplete or recovered state, and explain the
permitted next action and escalation route. Check that counts, links, thresholds,
owners and observed permissions support that conclusion; repair gaps and repeat.

Submit the approved Fabric items or labeled approved evidence route together with:

- `README.md`
- `table-dictionary.csv`
- `evidence-index.csv`
- `access-matrix.csv`
- `runbook.md`

Use the original operator checklist for the final review. **Accept only when its
criteria have actually been demonstrated**; record reviewer, date, scope and
remaining gaps. If observations or authorization remain pending, label the
submission incomplete/evidence-only as applicable, not an operator-ready runtime
solution. File presence or a course outro cannot establish acceptance. This
companion supplies no measured runtime, current media alignment or completed
handover claim. There is no following lesson; improve and operate only within
your authorized process.
