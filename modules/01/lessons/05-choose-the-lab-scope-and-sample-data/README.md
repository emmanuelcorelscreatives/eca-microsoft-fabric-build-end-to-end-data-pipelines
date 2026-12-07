# 5. Choose the Lab Scope and Sample Data

[Course index](../../../../README.md)

## Learning objective

Select an authorized workspace and capacity or trial route and identify the synthetic files and defects used in the lab.

## Materials

- [lab_scope.txt](resources/01-lab_scope.txt) — Record an authorized route and identify the supplied batches without claiming access or a run that has not occurred.
- [B001/orders.csv](resources/02-B001-orders.csv) — Synthetic clean order headers; save the supplied text with the shown .csv filename.
- [B001/order_lines.csv](resources/03-B001-order_lines.csv) — Synthetic clean lines: two for O1001 and one for O1002.
- [B001/products.csv](resources/04-B001-products.csv) — Synthetic product reference list used to recognize B002's unknown product.
- [B001/stores.csv](resources/05-B001-stores.csv) — Synthetic store reference list for the example order headers.
- [B002/orders.csv](resources/06-B002-orders.csv) — Synthetic defective-batch headers, including one invalid calendar date.
- [B002/order_lines.csv](resources/07-B002-order_lines.csv) — Synthetic defective-batch lines containing an unknown product, a negative quantity, and a repeated line ID.
- [B003/orders.csv](resources/08-B003-orders.csv) — Synthetic incomplete-batch header. B003 intentionally has no order_lines.csv resource or file.

## Import-ready inputs

- [Clean batch files and reproducible offline checks](practice/README.md)

## Check your understanding

You have a safe lab route and data designed to exercise both success and failure.

## Next lesson

Next, record the items and responsibilities your project will need.
