let
    Source = orders_assessed,
    Rejected = Table.SelectRows(Source, each [rejection_reason] <> null)
in
    Rejected
