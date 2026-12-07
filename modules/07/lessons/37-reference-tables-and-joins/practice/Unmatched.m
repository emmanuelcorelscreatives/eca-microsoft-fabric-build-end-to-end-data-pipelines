let
    ProductMisses = Table.NestedJoin(ValidatedOrderLines, {"ProductID"}, Products,
        {"ProductID"}, "Product", JoinKind.LeftAnti),
    StoreMisses = Table.NestedJoin(ValidatedOrderLines, {"StoreID"}, Stores,
        {"StoreID"}, "Store", JoinKind.LeftAnti)
in
    [ProductMisses = Table.RemoveColumns(ProductMisses, {"Product"}),
     StoreMisses = Table.RemoveColumns(StoreMisses, {"Store"})]
