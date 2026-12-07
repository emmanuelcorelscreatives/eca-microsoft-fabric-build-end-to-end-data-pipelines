# Shape the saved retail sample

Paste [shape-orders.m](shape-orders.m) into Advanced Editor of a blank query in
your authorized practice Dataflow Gen2. This self-contained example uses the
three original order records and one footer (with blank fields). It needs no
external connector or destination to preview. Select each applied step to see
where content, column names, or row count first change.

Only `KeepOrders` should reduce row count, from four to three. The text
operations split into **columns** at the first `|`, replace only an exact
`Chkout` tag, and combine `tag_a` then `tag_b` with a single space. The merge
replaces the two original tag columns; retain an unmodified input and do not
reuse this step if downstream fields still need the separate tags. Reordering
sets column layout, not sort order.

| order_id | product_code | product_name | entry_label | record_type | fulfillment | quantity |
|---|---|---|---|---|---|---:|
| R-101 | P10 | Canvas Tote | Web Checkout | ORDER | HOME | 2 |
| R-102 | P11 | Ceramic Mug | Store Register | ORDER | PICKUP | 1 |
| R-103 | P12 | Notebook | Web Checkout | ORDER | HOME | 3 |

Try a separate copy with `P10|Canvas Tote|Special`; the right side should
retain `Canvas Tote|Special`. An exact-value rule leaves `ChkoutExtra` unchanged.
The fixture assumes valid packed order fields. If a real row lacks a delimiter,
inspect or route it under your own validation rule rather than treating this
transformation as proof of completeness. This illustrative fixture is not the
input for lesson 34's independent locale example or a live retail pipeline run.

The expected rows and the two text-boundary cases were checked independently
from the original inputs. Microsoft's parser accepted the supplied M and
rejected a missing-`in` syntax mutation. Neither check executes Power Query;
record the actual preview and any errors in your authorized lab.
