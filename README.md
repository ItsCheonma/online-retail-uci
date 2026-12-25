# Online Retail II - Excel Analysis

Sales analysis of the Online Retail II dataset (December 2009 to December 2011) using Excel, Power Query, Power Pivot and DAX.

![Monthly KPI report](images/kpi-report.png)

## Key findings
- Gross revenue was 19.5M across 39,518 invoices, with an average order value of 493.73.
- The United Kingdom contributed about 86% of gross revenue.
- Monthly revenue peaked in November in both 2010 and 2011.
- November 2011 was the highest month (1.45M, 2,752 invoices).

## Tools
- Power Query: cleaning, appending and merging
- Power Pivot: data model (`retail_all` to `tbl_region`) and DAX measures
- PivotTables and slicers: monthly KPI report

## Progress
- [x] Cleaned and combined two yearly sheets (1,007,913 rows)
- [x] Added Region mapping
- [x] PivotTable analysis
- [x] Data Model and measures
- [x] Refreshable monthly KPI report
- [ ] Findings memo
- [ ] Net revenue (including cancellations)

## Notes and limitations
- Revenue is gross: cancelled invoices (prefix `C`) and rows with negative quantity or price were removed. Original sales that were later cancelled are still included.
- Data for December 2011 is partial.
- The Excel workbook is not included because of its size.

## Files
- `cleaning-log.md`: cleaning steps and row counts
- `powerquery/`: Power Query (M) code
- `dax/measures.dax`: DAX measures
- `images/`: report screenshot

## How to reproduce
1. Download the Online Retail II dataset from the UCI Machine Learning Repository.
2. Create the queries in Power Query using the code in `powerquery/`, and update the source file path.
3. Load `retail_all` and `tbl_region` to the Data Model and relate them on `Country`.
4. Add the measures from `dax/measures.dax`.