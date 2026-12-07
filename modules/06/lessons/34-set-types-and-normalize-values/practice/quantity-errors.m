let
    Source = normalized_orders,
    QuantityErrors = Table.SelectRowsWithErrors(Source, {"Quantity"})
in
    QuantityErrors
