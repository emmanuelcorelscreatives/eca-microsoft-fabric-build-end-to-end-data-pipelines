let
    ProductJoin = Table.NestedJoin(ValidatedOrderLines, {"ProductID"}, Products,
        {"ProductID"}, "Product", JoinKind.LeftOuter),
    ProductName = Table.ExpandTableColumn(ProductJoin, "Product", {"ProductName"}),
    StoreJoin = Table.NestedJoin(ProductName, {"StoreID"}, Stores,
        {"StoreID"}, "Store", JoinKind.LeftOuter),
    StoreName = Table.ExpandTableColumn(StoreJoin, "Store", {"StoreName"})
in
    StoreName
