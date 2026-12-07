let
    Source = orders_assessed,
    Valid = Table.SelectRows(Source, each [rejection_reason] = null),
    Typed = Table.TransformColumns(Valid, {
        {"order_date", each Date.FromText(_, [Format="yyyy-MM-dd", Culture="en-US"]), type date},
        {"quantity", each Number.FromText(_, "en-US"), type number}
    })
in
    Typed
