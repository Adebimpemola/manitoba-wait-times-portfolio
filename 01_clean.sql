-- CREATE TABLE wait_times_clean AS
SELECT
  TRIM(reporting_level) AS reporting_level,
  TRIM(province) AS province,
  NULLIF(TRIM(region), 'n/a') AS region,
  TRIM(indicator) AS indicator,
  TRIM(metric) AS metric,
  CAST(data_year AS INTEGER) AS data_year,
  TRIM(unit) AS unit,
  CAST(NULLIF(REPLACE(TRIM(indicator_result), '"', ''), 'n/a') AS REAL) AS result
FROM wait_times_raw
WHERE data_year GLOB '[0-9][0-9][0-9][0-9]';