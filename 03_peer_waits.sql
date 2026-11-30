WITH w AS (
  SELECT
    indicator,
    unit,
    data_year,
    MAX(CASE WHEN province = 'Manitoba'     AND metric = '50th percentile' THEN result END) AS mb_median,
    MAX(CASE WHEN province = 'Saskatchewan' AND metric = '50th percentile' THEN result END) AS sk_median,
    MAX(CASE WHEN province = 'Alberta'      AND metric = '50th percentile' THEN result END) AS ab_median,
    MAX(CASE WHEN province = 'Canada'       AND metric = '50th percentile' THEN result END) AS ca_median,
    MAX(CASE WHEN province = 'Manitoba'     AND metric = '90th percentile' THEN result END) AS mb_p90,
    MAX(CASE WHEN province = 'Saskatchewan' AND metric = '90th percentile' THEN result END) AS sk_p90,
    MAX(CASE WHEN province = 'Alberta'      AND metric = '90th percentile' THEN result END) AS ab_p90,
    MAX(CASE WHEN province = 'Canada'       AND metric = '90th percentile' THEN result END) AS ca_p90
  FROM wait_times_clean
  WHERE reporting_level IN ('Provincial', 'National')
    AND province IN ('Manitoba', 'Saskatchewan', 'Alberta', 'Canada')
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
SELECT * FROM w
ORDER BY unit, indicator, data_year;