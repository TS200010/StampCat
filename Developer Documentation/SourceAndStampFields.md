# Source and stamp fields

This document records the agreed field semantics and outstanding research for the StampCat source and stamp inventory. It currently covers barcode date; the remaining inventory is to be documented as the review proceeds.

## Barcode date

The barcode date is the date read from a stamp's barcode, not the official issue date. Every barcoded stamp has a barcode date, but different stamps in a source (including a booklet pane) may have different dates.

| State | Meaning |
| --- | --- |
| Date | The date read from the barcode. |
| `NotRelavent` | The stamp has no barcode. |
| `Unset` | The barcode date has not been established. |

### DSL and inheritance

At source or subsource level, use `BARCODEDATE` or `BARCODE-DATE` followed by a date in the existing date grammar or by `NOTRELAVENT` / `NOT-RELAVENT`. For example:

```text
BARCODEDATE 2023-6-15
BARCODEDATE NOT-RELAVENT
```

The date in the first example is illustrative, not evidence of a particular issue.

A common barcode date can be given on the source record. Each stamp inherits this value unless an explicitly set subsource value overrides it. An unset subsource must not overwrite an established source date. A non-barcoded stamp is explicitly marked `NotRelavent`; an unknown value must not be treated as not relevant.

### Outstanding research

- Establish the relationship between barcode date and official issue date, particularly for sheets.
- Determine whether barcode dates vary within a single sheet, booklet pane or coil, and whether different printings of the same source have different barcode dates.
- Determine when the encoded date is useful for distinguishing stamp varieties in screening.
- Do not infer barcode dates from issue dates or invent dates to fill missing evidence.

### Date storage and validation

Issue, withdrawal and barcode dates share the [catalogue date rules](SourceSchema.md#3-dates). Each date uses 5 bits for the day, 4 for the month and 11 for the year. The date word holds the issue date in bits 0–19, withdrawal date in bits 20–39 and barcode date in bits 40–59. Bits 60–63 are free. Zero represents an unset date, and the all-ones code is reserved for a barcode date marked as not relevant. A zero day preserves month-only precision. A zero month and day preserve year-only precision. Invalid calendar dates decode as unset.

The year field stores a one-based catalogue index. 1840 is 1 and 2199 is 360. Month and day are stored directly for every year. Regenerate compact codes from the source records when upgrading from the previous absolute-year format.
