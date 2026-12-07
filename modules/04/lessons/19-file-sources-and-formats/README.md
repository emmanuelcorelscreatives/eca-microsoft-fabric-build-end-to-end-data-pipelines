# 19. File Sources and Formats

[Course index](../../../../README.md)

## Learning objective

Compare CSV, JSON, Parquet, and Excel inputs and identify parsing and schema concerns.

## Materials

- [Retail input inspection samples](resources/01-Retail-input-inspection-samples.txt) — Provides reproducible synthetic records and an input-inspection template.

## Excel file extensions

For the Excel source example, read **`.xlsx`** and **`.xls`** as two separate
extensions. `.xlsx.xls` is not the format name to select or append. Check the
actual file type rather than renaming a file to make it appear compatible.
The handout's `Orders` worksheet is an illustration, not an attached workbook:
its header starts at `A3` (row 3). Keep identifiers such as `00124` and `07` as
text when inspecting them. This note does not verify a connector or import.

## Check your understanding

File format and parsing choices affect what the landing process can trust.

## Next lesson

Next, place a sample file in the landing zone.
