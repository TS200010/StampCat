# StampCat source schema

This is the logical input schema for physical-source research, derived from the compiled [DSL grammar](../Resources/StampsGrammer.txt), the [semantic analyser](../StampCat/StampSourceCompilerFIles/StampSourceCompilerSemantics.swift), the [source record](../StampCat/StampCatModel/Sources/SourceRecord.swift) and its [field types](../StampCat/StampCatModel/SourceAndStampFields/). It describes the field vocabulary and valid values at commit `e6e0257`. The older copies of the grammar are not authoritative.

The column names below select one canonical spelling from the DSL, rather than creating a separate column for every alias. Enumerated values are the canonical DSL spellings verified against the corresponding semantic mappings. Alternate accepted spellings in the grammar are mapped to the same value; they are not additional varieties. The schema is a first definition for review, not yet an implemented XLSX importer or validator.

## 1. Physical-source identity and metadata

A source row describes a physical production source. Use the following logical metadata alongside its DSL attributes.

| Column | Type / values | Meaning and implementation |
| --- | --- | --- |
| SourceID | Non-empty text | Immutable physical-source identifier; emitted as the identifier following the source-type keyword. The Open Machin ID format is specified below. |
| SourceType | Enumeration: `SHEET`, `BOOKLET`, `MULTIVALUEBOOKLET`, `PRESTIGEBOOKLET`, `COIL`, `MULTIVALUECOIL` | Selects the corresponding DSL entry. In current StampCat, the booklet kinds denote panes. |
| Provenance | Text | Open Machin evidence references. Initially `Ref-nn`; on later field additions or amendments, `<Ref-nn><Field>`. Not currently a DSL keyword or a stored SourceRecord field. |

The Open Machin source ID convention uses `S-` followed by six decimal digits (starting at `S-000001`). The DSL lexer recognises this form as an identifier, preserving all six digits. Allocation and uniqueness validation remain the responsibility of the research/import workflow.

The identifier must not be generated from a proprietary catalogue number. Within a single import, including across files, the first occurrence of an Open Machin ID is retained and later occurrences are rejected and logged. A new import starts with a fresh ID registry. Dot suffixes are reserved for legacy references.

The DSL also supports `DEFAULTS` (a compilation directive, not a physical source) and `VARIANT baseID TOCREATE newID` (copy an existing source and apply overrides). Booklet and coil type keyword aliases are accepted by the grammar. How to represent physical booklets with several panes, variants, and a deletion or withdrawal operation in the research workbook is a separate design decision; do not treat defaults or variants as distinct source types.

## 2. Source attributes

A blank attribute is unknown/unset: do not emit a DSL clause for it or insert an assumed value. An explicit not-relevant state is different from unknown and is valid only where listed. The DSL spelling is `NOT-RELAVENT` (also `NOTRELAVENT` in the corresponding grammar rules). `NONE`, `ABSENT`, `NO-BANDS` and `NOT-RELAVENT` are not interchangeable.

**Subsource** indicates that the same attribute can also be specified inside a DSL `STAMP` block, overriding the common source value.

| Column | Valid canonical DSL cell values / syntax | Subsource |
| --- | --- | --- |
| BACKPRINT | `LETTER-D`, `STAR-10`, `STAR-5`, `NOT-RELAVENT` | No |
| BARCODEDATE | Date (see §3), `NOT-RELAVENT` | Yes |
| COLOUR | One supported colour token (see §4) | Required in STAMP declaration |
| COUNTRY | `GB`, `SCOTLAND`, `WALES`, `NI`, `IOM` | No |
| CURRENCY | `LSD`, `DECIMAL` | Inherited |
| DOP | `UP`, `DOWN`, `LEFT`, `RIGHT`, `UP-DOWN`, `LEFT-RIGHT`, `NOT-RELAVENT` | No |
| ELLIPTICALPERFTYPE | `RUGBYBALL`, `SAUSAGE`, `NOT-RELAVENT` | No |
| FONT | `MATTHEWS`, `GARAMOND` | Yes |
| GUM | `SA`, `GA`, `PVA`, `PVAD` | No |
| HEADTYPE | `TYPE-A1`, `TYPE-A2`, `TYPE-A3`, `TYPE-B1`, `TYPE-B2`, `TYPE-B3`, `TYPE-C`, `TYPE-D` | Yes |
| ISSUEDATE | Date (see §3) | No |
| LAYOUT | `ROWS n COLUMNS n`, positive integers; omit for sheets (implicit 1×1) | No |
| NAME | Text | No |
| NOTES | Text | No |
| PANEID | Text; existing identifier of a pane | No |
| PAPER | `ACP`, `CONTRACTORS`, `FCP`, `LOWOBA`, `OCP`, `OFNP`, `OFNP-CREAM`, `OFPP`, `PCP`, `PCP1`, `PCP2`, `POP`, `PPP` | No |
| PERF | `P15x14`, `P14x14`, `P13x13`, `P15x14E`, `P14x14E` | No |
| PERFEDGES | `ALLCUT` or `LEFT x RIGHT x TOP x BOTTOM x` where each x is `TORN`, `CUT` or `IMPERF` | No |
| PHLAYOUT | `PB1L`, `PB1R`, `CB`, `PB2`, `PB2-SPLIT`, `PB2-INSETLR`, `PB2-SPLIT-INSETLR`, `ALL-OVER`, `NO-BANDS` | Yes |
| PHSCREEN | `DPI-150`, `DPI-250`, `DPI-150-250`, `NOT-RELAVENT` | Yes |
| PHINK | `BLUE-GREEN`, `BLUE`, `VIOLET`, `VIOLET-FAINT`, `VIOLET-Y`, `VIOLET-YG`, `VIOLET-GY`, `VIOLET2-Y`, `VIOLET-B`, `VIOLET2-B`, `VIOLET2-B-BRIGHT`, `GREEN-YELLOW`, `NONE`, `NOT-RELAVENT` | Yes |
| PHWIDTH | `4mm`, `4.5mm`, `7.5mm`, `8mm`, `9mm`, `9.5mm`, `13.5mm`, `ALL-OVER`, `NOT-RELAVENT` | Yes |
| PORTRAIT | `PRE-EME`, `EME` | Yes |
| PRINTER | `BRADBURY`, `CARTOR`, `DELARUE`, `ENSCHEDE`, `HARRISON`, `QUESTA`, `WADDINGTON`, `WALSALL` | No |
| PRINTINGMETHOD | `PHOTOGRAVURE`, `LITHOGRAPHY`, `ENGRAVED`, `EMBOSSED`, `LETTERPRESS`, `EME` | No |
| REGIONALSYMBOLTYPE | `TYPE-1`, `TYPE-2`, `NOT-RELAVENT` | No |
| SCREENED-VALUE | `SCREENED`, `NOT-SCREENED`, `NOT-RELAVENT` | No |
| SECURITYCODES | `PRESENT`, `ABSENT`, `NOT-RELAVENT` | No |
| SIZE | `SZ20x24`, `SZ24x20`, `SZ24x24`, `SZ29x24`, `SZ29x34`, `SZ29x40`, `SZ38x30`, `SZ30x35`, `SZ59x65` | No |
| VALUE | Value with its denomination type (see §5) | Required in STAMP declaration |
| VALUEPOSITION | Two tokens: vertical `HIGH`, `MIDDLE`, `LOW`; horizontal `LEFT`, `MIDDLE`, `RIGHT` | Yes |
| VALUESHAPE | `THICK`, `THIN`, `NORMAL`, `LARGE`, `NOT-RELAVENT` | Yes |
| VARNISH | `NONE`, `ALL-OVER`, `UNDERPB-2MM`, `UNDERPB-4MM`, `NOT-RELAVENT` | Yes |
| WITHDRAWALDATE | Date (see §3) | No |

There is no independent denomination-type column in the DSL: the first token in `VALUE` establishes VI, NVI or SI. Nor are internal record UUIDs, generated stamps, equivalent-source lists, or source filenames research attributes.

### Important semantic aliases and limitations

- `SIZE SZ21x24` and `SIZE Sz21x24` are aliases for `SIZE SZ20x24`; they map to the existing `20x24mm` model value.
- `GUM PVAL` and `GUM PVAC` are accepted but map to the same `PVA` model value. `PAPER NFCP` maps to `OFNP`. These are existing implementation mappings, not a direction to discard differing evidence.
- `PRINTMETHOD` and `PRINTING-METHOD` are keyword aliases; `GRAVURE` and `LITHO` map to `PHOTOGRAVURE` and `LITHOGRAPHY` respectively.
- `PHWIDTH 0mm` maps to not relevant. Other numeric widths may be tokenised but are rejected by the semantic mapping unless enumerated above.
- `PHINK` and `VARNISH` accept a broader mixed-case token syntactically, but the actual Swift enumeration is the validity constraint. Record the canonical PHINK vocabulary in research workbooks. The DSL also accepts documented catalogue aliases: B1/PH-B1, B2/PH-B2, B3/PH-B3/SA, PH-A/NPI, AY/PH-C, AY2, AY3, A2Y, AB, A2B and JET. Standalone A and C are not supported DSL aliases (lexer issue #3). SA is interpreted according to its field: self-adhesive in GUM, violet ink in PHINK. VIOLET2-B covers standard A2B (dull or unspecified brightness); VIOLET2-B-BRIGHT requires an explicitly recorded bright variety. No separate dull designation.
- A stock-list notation of one phosphor band without its position cannot be classified as `PB1L`, `PB1R`, or `CB` without additional evidence. Record the evidenced fact without guessing the layout.
- The `HEADTYPE` and other existing classifier terms are StampCat input capabilities. Their inclusion here is not a grant of rights to import proprietary catalogue designations into Open Machin.

## 3. Dates

Store dates as text to preserve their precision in Excel. Issue, withdrawal and barcode dates accept years from 1840 through 2199 inclusive. Use four digits for years before 1967 or after 2066.

| Precision | Examples |
|---|---|
| Year | 1840, 1967, 2048, 2199 |
| Month | Nov-80, Feb-2100 |
| Day | 1980-10-22, 1967-6-5, 29-Feb-00, 29-Feb-2048 |

A year alone satisfies the research issue date requirement. StampCat leaves unknown months and days unspecified. In named-month dates, 67–99 map to 1967–1999 and 00–66 map to 2000–2066. For example, `Dec-66` means December 2066, while `Jan-67` means January 1967.

Full dates must be valid Gregorian dates. For example, 2000 was a leap year and 2100 will not be. A blank optional field remains unset. A malformed date rejects the affected record. A malformed CSV default stops the import because it can affect every record.

The barcode date is not the official issue date; see [Source and stamp fields](SourceAndStampFields.md).

## 4. Colour tokens

The grammar accepts a mixed-case identifier, but the semantic implementation resolves only the supported tokens in [Colours.swift](../StampCat/StampCatModel/SourceAndStampFields/Colours/Colours.swift). Use the following canonical strings without spaces:

```
Black, BlackAndCream, Blue, BlueAndDeepBlue, BlueBlack, BrightVermillion,
Crimson, DarkGreen, DeepFlame, DeepGreyGreen, DeepSepia, Drab, Emerald,
Flame, LakeBrown, LightTurquoiseBlue, Olive, OrangeAndBlack, OrangeBrown,
PaleViolet, PeatBrown, Purple, RaspberryRed, SapphireBlue, Sepia,
Turquoise, Vermillion, Violet
```

The multi-stamp-pane colour is constructed internally, not a research colour token. Unrecognised colours must not be silently substituted. Extend the supported vocabulary where new, evidenced values require it.

## 5. Face values

The `VALUE` cell contains the denomination prefix and value as a single expression. Set `CURRENCY` before a value-indicated (VI) clause.

| Type | Canonical cell syntax |
| --- | --- |
| Decimal value indicated | `VI 12p`, `VI 1/2p`, `VI 1 1/2p`, `VI £1.05` |
| Pre-decimal value indicated | `VI 6d`, `VI 1/2d`, `VI 1/-`, `VI 1/9`, `VI £1` |
| Non-value indicator | `NVI FIRST`, `NVI SECOND`, `NVI FIRST-LARGE`, `NVI SECOND-LARGE` |
| Service indicator | `SI EUROPE`, `SI EUROPE-20G`, `SI EUROPE-40G`, `SI POSTCARD`, `SI WORLDWIDE-20G`, `SI WORLDWIDE-40G`, `SI SPECIALDELIVERY-100G`, `SI SPECIALDELIVERY-500G` |

The examples illustrate syntax, not claims about particular stamp issues. NVI and SI are internally decimal. The money parser and compact coding impose their own representation limits; do not use Excel numeric values that lose currency, halfpenny or service-indicator information.

## 6. Position-specific stamp attributes

The DSL is hierarchical. A simple flat, one-row-per-source workbook cannot alone represent all valid records. The logical subsource records contain the parent SourceID, one-based Row and Column, VALUE and COLOUR, and any applicable position-specific overrides marked in §2. The position must be inside the parent layout and unique within that layout.

For example, the source-to-DSL mapping for one explicitly defined position is:

```text
LAYOUT ROWS 1 COLUMNS 2
STAMP ROW 1 COLUMN 1 VI 3p Olive
    BARCODEDATE 2023-6-15
END
```

This is an illustrative fragment; other source details and closing directives are omitted. Common attributes are inherited from the physical source and an explicitly set position attribute overrides the common value. An unknown position attribute must not replace a known common attribute.

StampCat automatically establishes a 1×1 logical layout for sheets when the layout is omitted. Open Machin sheet workbooks should omit the LAYOUT column: this is an internal representation of stamp characteristics, not the researched physical sheet arrangement or quantity. The DSL still accepts an explicit 1×1 layout for sheets, but rejects other dimensions. The layout for booklets and coils must be explicitly defined for compilation. The layout of the XLSX subsource table, handling of multiple panes in a physical booklet and mapping to DSL blocks remain to be agreed before implementation.

## 7. Optional catalogue and reference layer

The following existing DSL fields are text-valued. They are part of the full StampCat grammar but excluded from the core independently compiled Open Machin data unless appropriately authorised:

- Catalogue fields: `MBPCCAT`, `MBPCPANECAT`, `SGSHEETCAT`, `SGBOOKCAT`, `DGCAT`.
- Reference fields: `MBPCREF`, `SGSHEETREF`, `SGBOOKREF`, `DGREF`, `GJBREF`, `MYREF`.

The compiler collects catalogue and reference strings; these fields are distinct from research provenance and do not establish physical-source identity.

## 8. Research completeness versus compilation completeness

CSV research imports require a nonempty ID in the column named by *SOURCEID, a VALUE, an ISSUEDATE and a COLOUR. Other research fields may be incomplete. When CURRENCY is absent, the importer uses the amount notation to parse VI values and leaves the currency field unset.

The current DSL semantic checks require a number of attributes for a complete source (including value/colour, country, currency, printer, printing method, gum, size, perforation and a layout; phosphor information is conditional on the paper). A valid research workbook may not yet contain all of them.

The semantic analyser also applies certain defaults and relationships during compilation, including DOP not relevant for lithographic printing and restrictions on phosphor fields for particular papers. Those inferred values must not be silently inserted as independently evidenced facts in research workbooks.

Do not treat a partial research row as a fully validated compiled source. Required-field checks for final compilation and the permitted research gaps are separate concerns.

## 9. Preprocessor directives

The [current importer](../StampCat/StampCatModel/Sources/SourceRecordsColl.swift) reads directives at the top of a CSV file before converting the data rows to DSL. The examples use spreadsheet cells so the layout is visible. XLSX support is still under discussion.

### 9.1 Minimum layout

Start in cell A1. Enter each directive exactly as shown, with the asterisk first and no leading spaces. Put its argument in column B on the same row. `*HEADERS` takes the **next non-comment row** as the column headings.

| Row | A | B | C | D |
| --- | --- | --- | --- | --- |
| 1 | `*CONTENTS` | SHEET | | |
| 2 | `*SOURCEID` | ID | | |
| 3 | `*HEADERS` | | | |
| 4 | ID | VALUE | COLOUR | ISSUEDATE |
| 5 | S-000001 | VI 3d | Violet | 1967-08-08 |

Here `SHEET` applies to every record. Omit the `SourceType` column. Keep the `ID` column because it supplies the identifier for each record. The name in B2 selects the column, while A5 contains the actual identifier.

### 9.2 Directive syntax

| Column A | Required | Column B or following rows | Effect |
| --- | --- | --- | --- |
| `*CONTENTS` | Yes | Source type in B, e.g. `SHEET` | Starts each DSL record with this type. |
| `*SOURCEID` | Yes | Column name in B, e.g. `ID` | Uses the first matching column as the source identifier. |
| `*DEFAULTS` | No | Following rows contain field in A and default value in B | Writes a DSL defaults block. |
| `*SYNONYMS` | No | Following rows contain alias in A and replacement in B | Replaces matching headings and ordinary data values. |
| `*PANEID` | No | Column name in B | Also emits the original non-empty cell as `PANEID` when processing that field. The original field is retained. |
| `*POSTOFFICEID` | No | Code in B, e.g. `C`, `S` or `T` | The importer accepts the directive and reads the code without applying it to records. The meanings are under investigation in [#98](https://github.com/TS200010/StampCat/issues/98). |
| `*HEADERS` | Yes | Column headings on the next non-comment row | Defines the columns used to interpret data rows. |

Use the order shown in the example below. The importer also accepts `*SOURCEID` before `*CONTENTS`. Keep directive rows together. Outside a block or the heading row, the first non-comment row without a leading `*` ends directive processing, even if it is blank.

### 9.3 Defaults and synonyms

Each block needs at least one entry. Fill only A and B on each entry row. Both values are required. Blank rows within the block and empty trailing cells are allowed. The next directive ends the block.

| Row | A | B | C | D |
| --- | --- | --- | --- | --- |
| 1 | `*CONTENTS` | SHEET | | |
| 2 | `*SOURCEID` | ID | | |
| 3 | `*DEFAULTS` | | | |
| 4 | COUNTRY | GB | | |
| 5 | `*SYNONYMS` | | | |
| 6 | Shade | COLOUR | | |
| 7 | V | Violet | | |
| 8 | `*HEADERS` | | | |
| 9 | ID | VALUE | Shade | ISSUEDATE |
| 10 | S-000001 | VI 3d | V | 1967-08-08 |

This sets the default country to `GB`. The heading `Shade` becomes `COLOUR` and the cell `V` becomes `Violet`. Define heading aliases before `*HEADERS`. Matching is case-sensitive and applies across columns. The importer trims headings before lookup and uppercases the result. It looks up ordinary data values exactly as entered. Use the resolved heading in `*SOURCEID` and `*PANEID`.

### 9.4 Comments

Only a `#` at the very start of a row marks the whole row as a comment. Place it in the first character position of column A. Comment rows can appear anywhere, including within directive blocks and between `*HEADERS` and the headings. Error messages retain the original row numbers.

There are no trailing comments. A value such as `Ref #42` is preserved in full, and later cells are still processed.

A heading such as `#unused` in a later column skips only that column. The synonym `ShortName,#` also skips the column headed `ShortName`.

### 9.5 Validation and data rows

- Unknown directives, missing or empty required settings, a missing nominated source ID column, malformed blocks and unsupported field headings stop the import.
- A dedicated ID column may have an arbitrary name. If a recognised field outside column A supplies the ID, the importer also emits that field. Empty headings are ignored as fields.
- Blank data rows and rows beginning with `TODO` in column A are skipped. Empty cells emit no field. A missing, invalid or duplicate ID rejects the individual record.
- An invalid date in a defaults block stops the import. An invalid date in a data row rejects that record.
- The current CSV reader splits rows at CRLF and cells at commas. Quoting does not protect embedded commas.

### 9.6 Outstanding XLSX decisions

The placement of source and subsource rows, required column order, independent provenance ingestion and incremental updates remain open. Review this schema when the DSL or semantic mappings change.
