# Manitoba Wait Times: Priority Procedures, 2019 vs 2025
**Question:** How has Manitoba's access to priority procedures changed since before the pandemic, and where do patients wait longest compared with Saskatchewan, Alberta and Canada?

**Live dashboard:** https://public.tableau.com/app/profile/adebimpe.kayode/viz/ManitobaWaitTimesScorecard/ManitobaWaitTimesScorecard 

**Tools:** SQL (SQLite), Tableau Public, Excel

![Dashboard](Dashboard.png)

## Data
Canadian Institute for Health Information (CIHI), Wait Times for Priority Procedures in Canada, data tables 2008 to 2025: https://www.cihi.ca/en/access-data-and-reports/data-tables

Analysis and views are mine, not CIHI's. The raw data is not included here; download it from CIHI.

## Key findings
- In 2025, Manitoba's median wait was longer than Canada's for 9 of 10 procedures. Hip fracture repair (measured in hours) was the exception.
- Largest gaps in median wait: CT 60 vs 15 days, MRI 151 vs 59, knee replacement 286 vs 146.
- Share of patients treated within benchmark: knee replacement fell from 46% to 31%, hip replacement from 55% to 47%, and cataract surgery rose from 33% to 55%.
- Manitoba's knee and hip replacement volumes grew 62% and 40% since 2019 (Canada: 29% and 30%), while waits got longer. The data cannot show why.
- Manitoba's reported CT and MRI volumes fall sharply (MRI in 2022, CT in 2023). CIHI's tables do not explain why, so I did not compare these volumes across provinces.

## Method
1. Prepared the CIHI table in Excel and imported it into SQLite. Found and fixed truncated volume values caused by thousands separators, and verified the fix against the source (see docs/data_cleaning_log.txt).
2. Cleaned and analyzed the data with SQL (the numbered .sql files): waits, tail gap (90th percentile minus median), peer comparison, volume change and benchmark.
3. Built a five-chart Tableau Public dashboard.
4. Built an Excel scorecard with SUMIFS formulas and conditional formatting (.xlsx file).
Every chart and scorecard value was checked against the SQL output.

## Decisions and limits
- Used April to September periods only (2019 baseline, 2025 latest); FY and Q3Q4 rows excluded.
- Peers (Saskatchewan, Alberta) chosen before reviewing results. Canada is CIHI's national figure and includes Manitoba.
- Benchmark results cover 5 procedures; changes are in percentage points.
- Hip fracture waits are in hours, all others in days.
- Bladder, colorectal and prostate cancer surgery excluded because Manitoba data is missing for one of the two years.
- About 17 to 22% of source values are n/a. These are treated as missing, never zero.
- Provinces may report differently, so differences are not proof of differences in care.

## Files
- 01_clean.sql to 07_tableau_export.sql: numbered scripts, run in order
- data_cleaning_log.txt: cleaning steps and decisions
- manitoba_wait_times_scorecard.xlsx: Excel scorecard
- Dashboard.png: screenshot of the full dashboard
