CREATE TABLE tableau_waits AS
SELECT
  province,
  indicator,
  metric,
  CASE WHEN metric = '% meeting benchmark' THEN 'Percent' ELSE unit END AS unit,
  data_year,
  result
FROM wait_times_clean
WHERE reporting_level IN ('Provincial', 'National')
  AND province IN ('Manitoba', 'Saskatchewan', 'Alberta', 'Canada')
  AND indicator NOT IN (
    'Bladder Cancer Surgery',
    'Colorectal Cancer Surgery',
    'Prostate Cancer Surgery',
    'Hip Fracture Repair/Emergency and Inpatient'
  )
  AND result IS NOT NULL;
  SELECT COUNT(*) AS rows_total,
       COUNT(DISTINCT indicator) AS procedures,
       COUNT(DISTINCT province) AS jurisdictions
FROM tableau_waits;