let
    Source = Table.Combine({retail_2009, retail_2010}),
    #"Merged Queries" = Table.NestedJoin(Source, {"Country"}, tbl_region, {"Country"}, "tbl_region", JoinKind.LeftOuter),
    #"Expanded tbl_region" = Table.ExpandTableColumn(#"Merged Queries", "tbl_region", {"Region"}, {"Region"}),
    #"Trimmed Text" = Table.TransformColumns(#"Expanded tbl_region",{{"Description", Text.Trim, type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Trimmed Text"," ","-",Replacer.ReplaceText,{"Description"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Replaced Value","---","-",Replacer.ReplaceText,{"Description"}),
    #"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1","--","-",Replacer.ReplaceText,{"Description"}),
    #"Replaced Value3" = Table.ReplaceValue(#"Replaced Value2","-"," ",Replacer.ReplaceText,{"Description"}),
    #"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3","DOG BOWL, CHASING BALL DESIGN","",Replacer.ReplaceText,{"Description"}),
    #"Replaced Value5" = Table.ReplaceValue(#"Replaced Value4"," ,",",",Replacer.ReplaceText,{"Description"}),
    #"Filtered Rows" = Table.SelectRows(#"Replaced Value5", each not Text.Contains([StockCode], "Bank") and not Text.Contains([StockCode], "POST") and not Text.Contains([StockCode], "M") and not Text.Contains([StockCode], "D") and not Text.Contains([StockCode], "C2") and not Text.Contains([StockCode], "ADJUST") and not Text.Contains([StockCode], "AMAZONFEE") and not Text.Contains([StockCode], "CRUK")),
    #"Replaced Value6" = Table.ReplaceValue(#"Filtered Rows","*"," ",Replacer.ReplaceText,{"Description"}),
    #"Trimmed Text1" = Table.TransformColumns(#"Replaced Value6",{{"Description", Text.Trim, type text}})
in
    #"Trimmed Text1"