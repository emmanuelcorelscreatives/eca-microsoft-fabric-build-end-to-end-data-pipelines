# Daily batch and repeat: practice setup and worked answer

Use Python 3 without external packages. Run `python3 check_repeat.py` in this
folder, or run the [script](check_repeat.py) by path from the repo root. It reads
the first two [lesson 24 CSVs](../../../../04/lessons/24-milestone-2-land-the-retail-files/inputs/README.md)
without modifying them, uses exact decimal amounts, and simulates decisions in
memory. The demonstration keys include the batch and original order/line IDs;
they are **not** a universal upsert key and do not model a correction across
batches. The `local-*` labels are not Fabric run IDs.

## Exercise: predict first, then compare

1. Read the two CSVs. List the source path, batch ID, business date, line count,
   and sum of quantity times unit price for each. Plan a repeat of the exact
   first input, not a third batch with a renamed ID or changed bytes.
2. For the serial runs, record the decision and the unchanged result expected
   after the repeat. Compare against the script and the worked table below.
3. Before rerunning the script, predict two other outcomes: both requests check
   for a completed row before either writes one; or the first writer succeeds
   but then fails before recording completion. What does an append-only retry
   do? What if it instead reapplies identical values to the exact same keys?

## Worked answer

| Synthetic attempt | Batch | Business date | Branch | Output consequence |
|---|---|---|---|---|
| 1 | `batch-001` | 2026-10-19 | New | 2 lines; 33.00 |
| 2 | `batch-002` | 2026-10-20 | New | 3 more lines; 47.00 for this date |
| 3 | `batch-001` | 2026-10-19 | Skip | No write; still 2 lines and 33.00 for October 19 |

The final snapshot has five keys across two completed batch IDs. In the overlap
model both checks choose New, and two appends of the first batch give four
October 19 lines totaling 66.00. The failure-before-marker scenario can also
produce 66.00 with append. Reapplying the identical frozen values by the same
keys keeps two lines totaling 33.00 **in this model**. That is not a proof that
any real Delta MERGE, concurrency policy, recovery route or file event is safe.

## Adapt to an authorized Fabric exercise

- [Lesson 55](../../55-on-demand-and-scheduled-runs/README.md) uses 06:00 Eastern
  Time as the cadence, 05:45 as expected arrival and 07:00 as the reporting
  deadline. These are distinct from the schedule's date range and any activity
  timeout. Choose your authorized lab dates and verify local/UTC display across
  daylight-saving changes; do not assume a fixed UTC offset all year. A retry
  keeps its input's business date even when the trigger runs another day.
- [Lesson 56](../../56-event-based-file-arrival/README.md): an arrival event
  can nominate a batch to inspect. It does not certify all required files have
  arrived or that the event will occur exactly once. Check the manifest and
  frozen input identity before claiming the batch. For an unattended schedule,
  document how a new eligible batch is selected; a fixed demo ID alone cannot
  choose the next batch.
- [Lesson 57](../../57-watermarks-and-processed-batches/README.md): the example
  illustrates skipping an already completed ID. Its read and later completion
  insert are separate actions; they do not claim the batch atomically. Use only
  preselected lab values in the lesson's string-built SQL; where inputs can
  vary, use supported bound parameters or a parameterized wrapper. Verify the
  Lookup's actual numeric count and branch shape, and do not write on an error
  or malformed result. The seed B-101/B-102 demonstration is separate from
  the two CSV batches above; keep its seed out of the milestone records.
- [Lesson 59](../../59-concurrency-and-overlap/README.md): test overlap with a
  non-writing Wait-based lab before trusting single-pipeline concurrency.
  A pipeline-level setting does not serialize independent pipelines, notebooks
  or operators sharing a destination. Establish one writer per conflicting
  scope or a verified atomic claim across writers. Even then, if the writer
  succeeded but completion logging failed, reconcile actual destination state
  before retrying. A missing completion row does not mean no output was written.
- If adapting the milestone to these CSVs, map each batch to its own authorized
  landing path and use a writer that preserves earlier validated dates. For a
  whole-table rebuild, supply the full intended snapshot, not just attempt 2's
  file. Inspect the two dates and unchanged October 19 keys/values after the
  repeat, not just a global total or overall run status. Record real results in
  the [daily batch run record](../resources/01-Daily-batch-run-record.txt).
  Disable temporary schedules/triggers after recording their exercise state.

No schedule, pipeline, Warehouse, Notebook, or Delta destination is created by
this script. A completed simulation and completed Fabric run are different
kinds of evidence.
