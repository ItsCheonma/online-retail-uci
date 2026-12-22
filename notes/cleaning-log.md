# Cleaning Log

Source: Online Retail II (UCI), sheet 2009-2010. Raw rows: 525,461.

## Sheet 2009-2010

| Step | Action | Rows removed | Rows left | Reason |
|------|--------|--------------|-----------|--------|
| 1 | Promoted Headers | 0 | 525,461 | Use first row as column names |
| 2 | Changed Type | 0 | 525,461 | Correct data types (Invoice, StockCode, Description, Customer ID and Country as text; InvoiceDate as datetime; Price as number) |
| 3 | Remove invoices starting with "C" | 10,206 | 515,255 | Cancellations, not sales |
| 4 | Remove Quantity <= 0 | 2,121 | 513,134 | Stock adjustments / returns, not sales |
| 5 | Remove Price <= 0 | 1,569 | 511,565 | Zero-price rows, not real sales |
| 6 | Remove exact duplicate rows | 6,835 | 504,730 | Duplicate records (all columns identical) |
| 7 | Add Revenue column (Quantity x Price) | 0 | 504,730 | Needed for revenue analysis |
| 8 | Rename columns | 0 | 504,730 | Consistent, readable column names |
| 9 | Keep InvoiceDate before 2010-12-01 | 21,696 | 483,034 | Avoid overlap with sheet 2010-2011 |

- Rows removed: 42,427 (8.1% of raw data).
- Rows left: 483,034.

## Sheet 2010-2011

Same cleaning steps as sheet 2009-2010 (steps 1-8).

- Raw rows: 541,910.
- Rows removed: 17,031. Rows left: 524,879.

## Append and Merge

- Appended both sheets: 483,034 + 524,879 = 1,007,913 rows.
- Added Region column using a self-made Country lookup table (tbl_region), Left Outer join.
- Row count after merge: 1,007,913 (unchanged). No blank Region.
- Loaded as connection only and added to the Data Model.

## Findings

- Rows with missing Customer ID (sheet 2009-2010): 96,302 (19.9% of rows, 13.7% of total revenue), mostly from the UK. These rows are kept because guest or unregistered purchases are still real sales. They will be excluded only from customer-level analysis.
- Non-product StockCodes (POST, D, M, BANK CHARGES, etc.): not yet handled.