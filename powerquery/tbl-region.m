let
    Source = Excel.CurrentWorkbook(){[Name="tbl_region"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Country", type text}, {"Region", type text}})
in
    #"Changed Type"