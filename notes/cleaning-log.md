# Cleaning Log - Sheet 2009-2010

Source: Online Retail II (UCI), sheet 2009-2010. Raw rows: 525,461.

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

## Summary

- Rows removed: 20,731 (3.9% of raw data).
- Rows left: 504,730.

## Findings

- Rows with missing Customer ID: 103,814 (20.6% of rows, 14.3% of total revenue), mostly from the UK. These rows are kept because guest or unregistered purchases are still real sales. They will be excluded only from customer-level analysis.
- Non-product StockCodes (POST, D, M, BANK CHARGES, etc.): not yet handled.