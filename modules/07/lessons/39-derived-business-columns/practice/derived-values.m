let
    Source = #table(
        type table [OrderID=text, LineID=Int64.Type, OrderDate=date,
            Quantity=number, UnitPrice=number, DiscountRate=number,
            IsCancelled=logical, IsReturned=logical],
        {
            {"A1001",1,#date(2026,10,20),2,19.95,0.10,false,false},
            {"A1002",1,#date(2026,10,20),1,12.00,0,true,false},
            {"A1003",1,#date(2026,10,20),1,25.00,0.20,false,true},
            {"A1004",1,#date(2026,10,21),3,4.50,0,false,false}
        }
    ),
    LineAmount = Table.AddColumn(Source, "LineAmount",
        each Number.RoundAwayFromZero([Quantity] * [UnitPrice], 2), type number),
    OrderStatus = Table.AddColumn(LineAmount, "OrderStatus",
        each if [IsCancelled] = true then "Cancelled"
             else if [IsReturned] = true then "Returned" else "Completed", type text),
    NetAmount = Table.AddColumn(OrderStatus, "NetAmount",
        each if [OrderStatus] = "Cancelled" then 0
             else if [OrderStatus] = "Returned"
                  then -Number.RoundAwayFromZero([LineAmount] * (1 - [DiscountRate]), 2)
             else Number.RoundAwayFromZero([LineAmount] * (1 - [DiscountRate]), 2), type number),
    ReportingDate = Table.AddColumn(NetAmount, "ReportingDate", each Date.From([OrderDate]), type date)
in
    ReportingDate
