-- Read-only. Register four stable, same-batch temp views before running this query.
-- source_lines, valid_lines, rejected_lines, enriched_lines must each expose
-- source_line_key, a preserved identity for EACH physical input row occurrence.
WITH all_lines AS (
    SELECT source_line_key, 'source' AS stage FROM source_lines
    UNION ALL SELECT source_line_key, 'valid' FROM valid_lines
    UNION ALL SELECT source_line_key, 'rejected' FROM rejected_lines
    UNION ALL SELECT source_line_key, 'enriched' FROM enriched_lines
), counts AS (
    SELECT source_line_key,
           SUM(CASE WHEN stage = 'source' THEN 1 ELSE 0 END) AS src,
           SUM(CASE WHEN stage = 'valid' THEN 1 ELSE 0 END) AS val,
           SUM(CASE WHEN stage = 'rejected' THEN 1 ELSE 0 END) AS rej,
           SUM(CASE WHEN stage = 'enriched' THEN 1 ELSE 0 END) AS enr
    FROM all_lines GROUP BY source_line_key
)
SELECT source_line_key, src, val, rej, enr
FROM counts
WHERE source_line_key IS NULL OR TRIM(source_line_key) = ''
   OR src <> 1 OR val + rej <> src OR enr <> val;
