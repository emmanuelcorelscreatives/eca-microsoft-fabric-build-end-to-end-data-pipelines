# Derived sales values: exact worked inputs and output expectations

In a separate Dataflow Gen2 item in your authorized practice workspace, create
one blank query and paste the full [Power Query M example](derived-values.m)
into Advanced Editor. It contains the four saved rows, typed inputs and all four
computed columns. No external connector or output destination is needed for the
preview. Compare numbers, types and dates—not trailing-zero display padding.
This sample assumes validation has already ruled out invalid quantities, rates,
and contradictory flags; it is not itself a data-quality gate.

| Order | Line amount | Status | Net amount | Reporting date |
|---|---:|---|---:|---|
| A1001 | 39.90 | Completed | 35.91 | 2026-10-20 |
| A1002 | 12.00 | Cancelled | 0.00 | 2026-10-20 |
| A1003 | 25.00 | Returned | -20.00 | 2026-10-20 |
| A1004 | 13.50 | Completed | 13.50 | 2026-10-21 |

## Match rounding and business rules before reusing the outputs

`Number.RoundAwayFromZero` rounds any discarded nonzero fraction away from
zero: 1.231 → 1.24 and −1.231 → −1.24 at two decimals. It is not nearest-cent
rounding with ties away from zero (which would return ±1.23 for those inputs).
This example preserves the saved rule: round line amount first, discount that
rounded amount, round again, then apply the return sign. Do not silently adopt
that as your real accounting policy. Validate types and boundary values in your
actual M runtime, especially where binary floating-point representation matters.

With all four statuses included, the synthetic net amount is **29.41**. If
applying lesson 44's *Completed-only* population, it is **49.41**. The 20.00
difference is the excluded return. That reporting population is a separate
business rule; a field named net sales does not imply returns were included.
Document the status population and return-date treatment in the dictionary and
use the same filters in silver-to-gold reconciliation. These four rows are not
the B001 order lines or a measured gold result.

Microsoft's M parser accepted the supplied query and rejected a syntax mutation.
The worked values and five rounding cases were checked independently with exact
Decimal arithmetic using [Microsoft's rounding definition](https://learn.microsoft.com/en-us/powerquery-m/number-roundawayfromzero).
Neither check executes Power Query or verifies a Fabric refresh. Record your
actual preview before treating these expectations as observed outcomes.
