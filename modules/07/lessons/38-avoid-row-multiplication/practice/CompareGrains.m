let
    HeaderCounts = Table.Group(Orders, {"OrderID"}, {{"KeyCount", each Table.RowCount(_), Int64.Type}}),
    DetailCounts = Table.Group(OrderLines, {"OrderID", "LineID"}, {{"KeyCount", each Table.RowCount(_), Int64.Type}}),
    Expanded = Table.ExpandTableColumn(
        Table.NestedJoin(Orders, {"OrderID"}, OrderLines, {"OrderID"}, "Details", JoinKind.LeftOuter),
        "Details", {"LineID"}),
    Aggregated = Table.Group(OrderLines, {"OrderID"}, {{"LineCount", each Table.RowCount(_), Int64.Type}}),
    AtOrderGrain = Table.ExpandTableColumn(
        Table.NestedJoin(Orders, {"OrderID"}, Aggregated, {"OrderID"}, "Details", JoinKind.LeftOuter),
        "Details", {"LineCount"})
in
    [HeaderKeyCounts = HeaderCounts, DetailKeyCounts = DetailCounts,
     ExpandedDetails = Expanded, OrderGrain = AtOrderGrain]
