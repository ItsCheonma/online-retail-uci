let
    Source = Excel.Workbook(File.Contents("path\to\file"), null, true),
    #"Year 2009-2010_Sheet" = Source{[Item="Year 2009-2010",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(#"Year 2009-2010_Sheet", [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Invoice", type text}, {"StockCode", type text}, {"Description", type text}, {"Quantity", Int64.Type}, {"InvoiceDate", type datetime}, {"Price", type number}, {"Customer ID", type text}, {"Country", type text}}),
    #"Drop Cancellations" = Table.SelectRows(#"Changed Type", each not Text.StartsWith([Invoice], "C")),
    #"Drop 0 & minus Quantity" = Table.SelectRows(#"Drop Cancellations", each [Quantity] > 0),
    #"Drop 0 & minus Price" = Table.SelectRows(#"Drop 0 & minus Quantity", each [Price] > 0),
    #"Removed Exact Duplicates" = Table.Distinct(#"Drop 0 & minus Price"),
    #"Inserted Revenue Column" = Table.AddColumn(#"Removed Exact Duplicates", "Multiplication", each [Price] * [Quantity], type number),
    #"Renamed Columns to Revenue" = Table.RenameColumns(#"Inserted Revenue Column",{{"Multiplication", "Revenue"}}),
    #"Drop Date from 1 Dec 2010" = Table.SelectRows(#"Renamed Columns to Revenue", each [InvoiceDate] < #datetime(2010, 12, 1, 0, 0, 0))
in
    #"Drop Date from 1 Dec 2010"