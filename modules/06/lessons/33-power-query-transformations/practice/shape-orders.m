let
    Source = #table(
        type table [record_type=text,order_ref=text,product_detail=text,
                    tag_a=text,tag_b=text,fulfillment=text,quantity=nullable number],
        {
            {"ORDER","R-101","P10|Canvas Tote","Web","Chkout","HOME",2},
            {"ORDER","R-102","P11|Ceramic Mug","Store","Register","PICKUP",1},
            {"ORDER","R-103","P12|Notebook","Web","Chkout","HOME",3},
            {"FOOTER","","","","","",null}
        }
    ),
    KeepOrders = Table.SelectRows(Source, each [record_type] = "ORDER"),
    RenameOrder = Table.RenameColumns(KeepOrders, {{"order_ref", "order_id"}}),
    ProductCode = Table.AddColumn(RenameOrder, "product_code",
        each Text.BeforeDelimiter([product_detail], "|"), type text),
    ProductName = Table.AddColumn(ProductCode, "product_name",
        each Text.AfterDelimiter([product_detail], "|"), type text),
    RemovePacked = Table.RemoveColumns(ProductName, {"product_detail"}),
    CorrectTag = Table.ReplaceValue(RemovePacked, "Chkout", "Checkout", Replacer.ReplaceValue, {"tag_b"}),
    EntryLabel = Table.CombineColumns(CorrectTag, {"tag_a", "tag_b"},
        Combiner.CombineTextByDelimiter(" ", QuoteStyle.None), "entry_label"),
    Reorder = Table.ReorderColumns(EntryLabel,
        {"order_id", "product_code", "product_name", "entry_label", "record_type", "fulfillment", "quantity"})
in
    Reorder
