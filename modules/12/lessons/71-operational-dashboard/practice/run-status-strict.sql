-- Lesson 71: fail-closed dashboard status. Read-only; does not enforce the writer gate.
WITH latest_run AS (
    SELECT batch_id, run_id, started_at_utc, run_status, failure_reason,
           ROW_NUMBER() OVER (
               PARTITION BY batch_id ORDER BY started_at_utc DESC, run_id DESC
           ) AS rn
    FROM dbo.pipeline_runs
),
expected AS (
    SELECT batch_id, check_id, COUNT(*) AS declarations
    FROM dbo.required_quality_checks GROUP BY batch_id, check_id
),
required_summary AS (
    SELECT batch_id, COUNT(*) AS required_count,
           SUM(CASE WHEN check_id IS NULL OR declarations <> 1 THEN 1 ELSE 0 END) AS invalid_contract
    FROM expected GROUP BY batch_id
),
observed AS (
    SELECT batch_id, run_id, check_id, COUNT(*) AS observations,
           SUM(CASE WHEN status = 'Passed' THEN 1 ELSE 0 END) AS passed,
           SUM(CASE WHEN status = 'Failed' THEN 1 ELSE 0 END) AS failed
    FROM dbo.quality_results GROUP BY batch_id, run_id, check_id
),
scored AS (
    SELECT r.batch_id, r.run_id,
           SUM(CASE WHEN o.failed > 0 THEN 1 ELSE 0 END) AS failed_checks,
           SUM(CASE WHEN e.check_id IS NOT NULL AND o.observations = 1
                         AND o.passed = 1 THEN 1 ELSE 0 END) AS confirmed_passes,
           SUM(CASE WHEN e.check_id IS NULL OR o.observations <> 1
                         OR o.passed + o.failed <> 1 THEN 1 ELSE 0 END) AS invalid_observations
    FROM latest_run AS r
    JOIN observed AS o ON o.batch_id = r.batch_id AND o.run_id = r.run_id
    LEFT JOIN expected AS e ON e.batch_id = o.batch_id AND e.check_id = o.check_id
    WHERE r.rn = 1
    GROUP BY r.batch_id, r.run_id
),
published AS (
    SELECT batch_id, run_id, MAX(published_at_utc) AS published_at_utc
    FROM dbo.publications GROUP BY batch_id, run_id
)
SELECT e.batch_id, r.run_id,
       CASE
           WHEN r.run_id IS NULL AND e.expected_by_utc < SYSUTCDATETIME() THEN 'Missing'
           WHEN r.run_id IS NULL THEN 'Pending'
           WHEN r.run_status = 'Failed' THEN 'Failed'
           WHEN COALESCE(q.failed_checks, 0) > 0 THEN 'Quality blocked'
           WHEN r.run_status = 'Succeeded' AND p.published_at_utc IS NOT NULL
                AND k.required_count > 0 AND k.invalid_contract = 0
                AND q.invalid_observations = 0 AND q.confirmed_passes = k.required_count
                THEN 'Ready'
           WHEN r.run_status = 'Succeeded' THEN 'Incomplete'
           ELSE 'In progress'
       END AS status,
       CASE
           WHEN p.published_at_utc IS NULL AND e.expected_by_utc < SYSUTCDATETIME() THEN 'Stale'
           WHEN p.published_at_utc IS NULL THEN 'Pending'
           WHEN p.published_at_utc > e.expected_by_utc THEN 'Late'
           ELSE 'On time'
       END AS publication_freshness,
       k.required_count, COALESCE(q.confirmed_passes, 0) AS confirmed_passes,
       CASE
           WHEN r.run_status = 'Failed' THEN COALESCE(r.failure_reason, 'Run failed; inspect run details')
           WHEN COALESCE(q.failed_checks, 0) > 0 THEN 'Recorded quality check failed'
           WHEN r.run_status = 'Succeeded' AND (k.required_count IS NULL OR k.invalid_contract > 0)
                THEN 'No valid required-check contract'
           WHEN r.run_status = 'Succeeded' AND COALESCE(q.invalid_observations, 0) > 0
                THEN 'Unexpected, duplicate, or invalid quality evidence'
           WHEN r.run_status = 'Succeeded' AND COALESCE(q.confirmed_passes, 0) <> k.required_count
                THEN 'Required quality evidence incomplete'
           WHEN r.run_status = 'Succeeded' AND p.published_at_utc IS NULL THEN 'No publication for this run'
           ELSE NULL
       END AS diagnostic,
       e.expected_by_utc, p.published_at_utc
FROM dbo.expected_batches AS e
LEFT JOIN latest_run AS r ON r.batch_id = e.batch_id AND r.rn = 1
LEFT JOIN required_summary AS k ON k.batch_id = e.batch_id
LEFT JOIN scored AS q ON q.batch_id = r.batch_id AND q.run_id = r.run_id
LEFT JOIN published AS p ON p.batch_id = r.batch_id AND p.run_id = r.run_id;
