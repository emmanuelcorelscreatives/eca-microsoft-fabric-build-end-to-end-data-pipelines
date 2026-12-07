# Copyable product/store lookup exercise

In a separate practice Dataflow Gen2, create blank queries named
`ValidatedOrderLines`, `Products`, `Stores`, `Enriched` and `Unmatched`. Paste the
matching `.m` file into each query's Advanced Editor:

- [ValidatedOrderLines](ValidatedOrderLines.m)
- [Products](Products.m)
- [Stores](Stores.m)
- [Enriched](Enriched.m)
- [Unmatched](Unmatched.m)

The first three snippets preserve the original saved rows. `Unmatched` returns a
record containing two tables; click its ProductMisses and StoreMisses values to
inspect them. It is an inspection query, not a tabular Lakehouse destination.
Do not attach output destinations merely to preview this exercise.

Expected enrichment has four rows: L1001→Travel Mug/Downtown;
L1002→Notebook/Airport; L1003→null/Downtown; L1004→Travel Mug/null.
The anti-join results contain L1003 for the missing product and L1004 for the
missing store. These rows stay in the left-outer enrichment: do not interpret a
null name as a known reference or silently drop the row.

This fixture uses P10=Travel Mug/S1=Downtown, not lesson5's P10=Notebook/S01=Maple
Street. Do not join the fixtures without an explicit mapping. Expected unique
product/store keys matter: inserting another P10 reference multiplies the two
P10 order lines, giving six enriched rows instead of four. Investigate conflicting
reference keys; DISTINCT/removing duplicates is not a principled conflict rule.

The exact fixture rows and expected joins were checked in SQLite; Microsoft M
parser6.1.0 accepted all snippets. Neither is Power Query runtime evidence.
Record your own previews before relying on the expected result, then continue
to the next lesson's [order-versus-line grain exercise](../../38-avoid-row-multiplication/practice/README.md).
