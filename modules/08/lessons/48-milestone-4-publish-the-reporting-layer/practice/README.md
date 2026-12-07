# Continue the actual lesson44 gold schema

The original lessons show two naming variants. They are not automatically
interchangeable:

| Item | Lesson44 writer | Lesson48 original worksheet/query |
|---|---|---|
| Silver source | `dbo.validated_order_lines` | `dbo.silver_order_lines` |
| Source amount | `net_amount` | `net_amount` |
| Gold amount | `net_sales` | `net_sales_amount` |
| Included population | `order_status = 'Completed'` | must explicitly match your writer |

If continuing from lesson44 unchanged, use the read-only
[matching comparison query](compare-lesson44-schema.sql). It uses `net_sales`
and compares all three gold tables to **included** validated silver lines.
The original lesson48 queries are an alternate-schema example, not a script you
can execute unchanged against lesson44 outputs. If your project uses that naming
variant, substitute names and the **same** inclusion predicate everywhere and
record the mapping in your dictionary. Do not create duplicate tables just to
make both variants appear present. This companion query is compatible syntax
for the intended endpoint but has not been run in Fabric.

The lesson44 writer uses CREATE OR REPLACE for entire tables. Do not point it at
shared/production gold data or treat it as an incremental batch upsert; input
scope must include everything you intend to retain. Use your own authorized lab
and retain previous evidence before any write. Read-only endpoint comparison is
not a command to rebuild.

## Exact worked expectations and limits

From the clean B001 payloads, the three included lines have quantities2,1,1 and
amounts25.00,8.00,12.50. Expected baseline shapes:

| Result | Rows | Net sales | Units |
|---|---:|---:|---:|
| Included silver | 3 | 45.50 | 4 |
| Daily | 1 | 45.50 | 4 |
| Product | 2 | 45.50 | 4 |
| Store | 2 | 45.50 | 4 |

Row counts differ because the grains differ; do not require equal row counts.
Orders is COUNT DISTINCT at each grain: daily has2orders, but summing the two
product rows gives3order occurrences because O1001 contains two products.
Do not add product-level distinct-order counts to infer total distinct orders.
Units and amounts are additive only with matched populations/units and no
unexplained duplication.

An actual offline SQLite check evaluated the original writer's aggregation
SELECTs and this comparison on the synthetic baseline plus a Cancelled line
worth100. The golds stayed45.50; unfiltered silver became145.50, reproducing the
population-mismatch risk. A changed gold amount also produced a mismatch. This
is query-semantics evidence, **not** Spark SQL/Delta write acceptance, Fabric
refresh, endpoint availability or live publication evidence. No actual gold
results or refresh dates are supplied; fill the original milestone record only
from your own authorized observations.

In the dictionary identify actual table, grain/key, successful UTC build date,
source, exact status/inclusion rule and exceptions. Uploading that CSV under
Files does not create a reporting table. Retain unknown refresh dates as pending
rather than inserting a demonstration date to satisfy the form.

## Run the source-to-report reference locally

The [runnable source-to-report exercise](source-to-report/README.md) now reads
the actual lesson 5 inputs, makes the header/detail mapping explicit, checks
physical occurrence routing and evaluates the lesson 44 aggregation SELECTs.
Its deterministic tests distinguish B001 reporting, B002 quality blocking and
B003 missing files. The [read-only grain comparison](compare-report-grains.sql)
adds full row-signature/multiplicity checks: offsetting product errors can pass
the earlier grand-total comparison. This remains local SQLite/reference evidence,
not a new Fabric run, refresh or publication receipt.
