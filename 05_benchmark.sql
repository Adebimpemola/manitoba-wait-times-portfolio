WITH b AS (
  SELECT
    indicator,
    province,
    MAX(CASE WHEN data_year = 2019 THEN result END) AS pct_2019,
    MAX(CASE WHEN data_year = 2025 THEN result END) AS pct_2025
  FROM wait_times_clean
  WHERE reporting_level IN ('Provincial', 'National')
    AND province IN ('Manitoba', 'Saskatchewan', 'Alberta', 'Canada')
    AND metric = '% meeting benchmark'
    AND data_year IN (2019, 2025)
    AND indicator IN (
      'Cataract Surgery',
      'Hip Fracture Repair',
      'Hip Replacement',
      'Knee Replacement',
      'Radiation Therapy'
    )
  GROUP BY indicator, province
)
SELECT
  indicator,
  province,
  pct_2019,
  pct_2025,
  ROUND(pct_2025 - pct_2019, 1) AS change_in_points
FROM b
ORDER BY indicator,
  CASE province WHEN 'Manitoba' THEN 1 WHEN 'Saskatchewan' THEN 2 WHEN 'Alberta' THEN 3 ELSE 4 END;