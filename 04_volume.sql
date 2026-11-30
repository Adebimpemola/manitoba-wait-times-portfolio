WITH v AS (
  SELECT
    indicator,
    province,
    MAX(CASE WHEN data_year = 2019 THEN result END) AS vol_2019,
    MAX(CASE WHEN data_year = 2024 THEN result END) AS vol_2024,
    MAX(CASE WHEN data_year = 2025 THEN result END) AS vol_2025
  FROM wait_times_clean
  WHERE reporting_level IN ('Provincial', 'National')
    AND province IN ('Manitoba', 'Saskatchewan', 'Alberta', 'Canada')
    AND metric = 'Volume'
    AND data_year IN (2019, 2024, 2025)
    AND indicator NOT IN (
      'Bladder Cancer Surgery',
      'Colorectal Cancer Surgery',
      'Prostate Cancer Surgery',
      'Hip Fracture Repair/Emergency and Inpatient'
    )
  GROUP BY indicator, province
)
SELECT
  indicator,
  province,
  vol_2019,
  vol_2024,
  vol_2025,
  ROUND(100.0 * (vol_2025 - vol_2019) / vol_2019, 1) AS pct_change_vs_2019,
  ROUND(100.0 * (vol_2025 - vol_2024) / vol_2024, 1) AS pct_change_yoy
FROM v
ORDER BY indicator,
  CASE province WHEN 'Manitoba' THEN 1 WHEN 'Saskatchewan' THEN 2 WHEN 'Alberta' THEN 3 ELSE 4 END;