SELECT
  data_year,
  MAX(CASE WHEN indicator = 'CT Scan'  AND metric = 'Volume'          THEN result END) AS ct_volume,
  MAX(CASE WHEN indicator = 'CT Scan'  AND metric = '50th percentile' THEN result END) AS ct_median_days,
  MAX(CASE WHEN indicator = 'MRI Scan' AND metric = 'Volume'          THEN result END) AS mri_volume,
  MAX(CASE WHEN indicator = 'MRI Scan' AND metric = '50th percentile' THEN result END) AS mri_median_days
FROM wait_times_clean
WHERE province = 'Manitoba'
  AND reporting_level = 'Provincial'
  AND indicator IN ('CT Scan', 'MRI Scan')
  AND metric IN ('Volume', '50th percentile')
GROUP BY data_year
ORDER BY data_year;