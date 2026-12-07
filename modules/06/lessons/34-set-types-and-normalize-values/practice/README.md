# Locale conversion with an intentional error preserved

In a separate authorized practice Dataflow Gen2 create a blank query named
`normalized_orders`. Paste [normalize-types.m](normalize-types.m) in Advanced
Editor. The snippet embeds the exact five source records as text and explicitly
converts dates with en-GB, decimal-comma prices with fr-FR, and quantities to
whole numbers. No cloud connection or Lakehouse destination is required to
inspect this small preview.

Expected values: dates22–26October2026; prices12.50,8.00,10.00,4.75,6.20;
categoriesAPPAREL,APPAREL,HOME,HOME,APPAREL; storesS01,S02,S01,S03,S02.
Quantity values are2,3,**Error**,1,4. The A103 value `two` must remain an actual
conversion error. Do not use try/otherwise0, replace-errors, or remove-errors
to make the preview look clean. Keep original text evidence as the source step.

Create another blank query named `quantity_errors` with
[quantity-errors.m](quantity-errors.m). It references normalized_orders and
selects rows with quantity errors; expect one row, A103. Click the actual Error
cell to inspect your runtime's message. Do not invent error wording from these
instructions. A deliberately error-bearing query is not ready for publication
to trusted silver data; route or resolve it according to the later validation
lesson while preserving the original observation.

`Replacer.ReplaceValue` maps the whole normalized APP category to APPAREL.
A substring replacement of APP would corrupt already-correct APPAREL values.
The clean semicolon CSV is linked in the lesson's Inputs section; when using it
instead of the embedded source, retain raw text until the explicit conversions.
An unrelated locale can misinterpret or fail the date/price. Keep identifiers
as Text even when a particular fixture does not show leading zeros.

All five reference rows and the deliberate bad quantity were checked offline
with Python; Microsoft M parser6.1.0 accepted both snippets and rejected two
syntax mutations. These checks are not M evaluation or an observed Fabric
conversion/refresh. Verify the actual preview and record its result in your own
authorized workspace before marking that part of the exercise complete.
