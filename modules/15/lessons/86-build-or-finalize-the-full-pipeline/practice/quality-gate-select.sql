-- Read-only pre-publication Lookup. Bind or safely supply these exact run parameters.
-- DECLARE syntax is for the T-SQL endpoint, not a Spark notebook cell.
DECLARE @batch_id varchar(200) = 'REPLACE_WITH_ACTUAL_BATCH';
DECLARE @run_id varchar(200) = 'REPLACE_WITH_ACTUAL_RUN';
WITH required AS (
    SELECT check_id, COUNT(*) AS declarations
    FROM dbo.required_quality_checks WHERE batch_id = @batch_id
    GROUP BY check_id
),
observed AS (
    SELECT check_id, COUNT(*) AS observations,
           SUM(CASE WHEN status = 'Passed' THEN 1 ELSE 0 END) AS passed,
           SUM(CASE WHEN status = 'Failed' THEN 1 ELSE 0 END) AS failed
    FROM dbo.quality_results
    WHERE batch_id = @batch_id AND run_id = @run_id
    GROUP BY check_id
),
contract AS (
    SELECT COUNT(*) AS required_count,
           COALESCE(SUM(CASE WHEN check_id IS NULL OR declarations <> 1 THEN 1 ELSE 0 END),0) AS invalid_contract
    FROM required
),
evidence AS (
    SELECT COUNT(*) AS observed_checks,
           COALESCE(SUM(CASE WHEN r.check_id IS NOT NULL AND o.observations = 1
                             AND o.passed = 1 THEN 1 ELSE 0 END),0) AS confirmed_passes,
           COALESCE(SUM(CASE WHEN r.check_id IS NULL OR o.observations <> 1
                             OR o.passed + o.failed <> 1 OR o.failed > 0 THEN 1 ELSE 0 END),0) AS invalid_evidence
    FROM observed AS o
    LEFT JOIN required AS r ON r.check_id = o.check_id
)
SELECT @batch_id AS checked_batch_id, @run_id AS checked_run_id,
       CASE WHEN NULLIF(TRIM(@batch_id), '') IS NOT NULL
                 AND NULLIF(TRIM(@run_id), '') IS NOT NULL
                 AND k.required_count > 0 AND k.invalid_contract = 0
                 AND e.observed_checks = k.required_count
                 AND e.confirmed_passes = k.required_count
                 AND e.invalid_evidence = 0
            THEN 1 ELSE 0 END AS gate_pass,
       k.required_count, e.observed_checks, e.confirmed_passes,
       k.invalid_contract, e.invalid_evidence
FROM contract AS k CROSS JOIN evidence AS e;
