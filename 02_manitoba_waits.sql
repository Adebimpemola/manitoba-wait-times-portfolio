WITH mb AS (
  SELECT
    indicator,
    unit,
    data_year,
    MAX(CASE WHEN metric = '50th percentile' THEN result END) AS median_wait,
    MAX(CASE WHEN metric = '90th percentile' THEN result END) AS p90_wait
  FROM wait_times_clean
  WHERE province = 'Manitoba'
    AND reporting_level = 'Provincial'
    AND data_year IN (2019, 2025)
    AND metric IN ('50th percentile', '90th percentile')
    AND indicator NOT IN (
      'Bladder Cancer Surgery',
      'Colorectal Cancer Surgery',
      'Prostate Cancer Surgery',
      'Hip Fracture Repair/Emergency and Inpatient'
    )
  GROUP BY indicator, unit, data_year
)
SELECT
  indicator,
  unit,
  data_year,
  median_wait,
  p90_wait,
  ROUND(p90_wait - median_wait, 1) AS tail_gap,
  ROUND(p90_wait / median_wait, 2) AS tail_ratio
FROM mb
ORDER BY unit, indicator, data_year;