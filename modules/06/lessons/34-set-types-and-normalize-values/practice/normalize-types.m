let
    Source = #table(
        type table [OrderID=text,OrderDate=text,Quantity=text,UnitPrice=text,Category=text,StoreCode=text],
        {
            {"A101","22/10/2026","2","12,50"," apparel "," s01 "},
            {"A102","23/10/2026","3","8,00","APPAREL","S02"},
            {"A103","24/10/2026","two","10,00"," Home "," S01 "},
            {"A104","25/10/2026","1","4,75","home","S03"},
            {"A105","26/10/2026","4","6,20"," app ","S02"}
        }
    ),
    Normalized = Table.TransformColumns(Source, {
        {"Category", each Text.Upper(Text.Trim(_)), type text},
        {"StoreCode", each Text.Upper(Text.Trim(_)), type text}
    }),
    CategoryMap = Table.ReplaceValue(Normalized, "APP", "APPAREL", Replacer.ReplaceValue, {"Category"}),
    Dates = Table.TransformColumnTypes(CategoryMap, {{"OrderDate", type date}}, "en-GB"),
    Prices = Table.TransformColumnTypes(Dates, {{"UnitPrice", type number}}, "fr-FR"),
    Quantities = Table.TransformColumnTypes(Prices, {{"Quantity", Int64.Type}}, "en-US")
in
    Quantities
