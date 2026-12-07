let
    Source = #table(
        type table [order_id=text,line_id=text,product_id=text,store_id=text,order_date=text,quantity=text],
        {
            {"O100","1","P10","S1","2026-10-20","2"},
            {"O100","2","P20","S1","2026-10-20","1"},
            {"O101","1","P10","S2","2026-10-20","3"},
            {"O102","1","P30","S2","not-a-date","2"},
            {"O103","1","P20","S1","2026-10-20","banana"},
            {"O104","1","P30","S1","2026-10-20","-1"},
            {"","1","P10","S1","2026-10-20","1"}
        }
    ),
    Trimmed = Table.TransformColumns(Source,
        List.Transform(Table.ColumnNames(Source), (name) => {name, Text.Trim, type text})),
    Assessed = Table.AddColumn(Trimmed,"rejection_reason", each
        if [order_id] = null or [order_id] = "" then "missing order_id"
        else if [line_id] = null or [line_id] = "" then "missing line_id"
        else if [product_id] = null or [product_id] = "" then "missing product_id"
        else if [store_id] = null or [store_id] = "" then "missing store_id"
        else if (try Date.FromText([order_date], [Format="yyyy-MM-dd", Culture="en-US"]) otherwise null) = null then "invalid order_date"
        else if (try Number.FromText([quantity], "en-US") otherwise null) = null then "invalid quantity"
        else if Number.FromText([quantity], "en-US") <= 0 then "quantity must be positive"
        else null, type nullable text)
in
    Assessed
