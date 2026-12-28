# Shared pane validation proposal (#53, #84, #59)

One set PANEID identifies one physical design across sources and imports. A different design requires a different ID. This proposal adds rejection to the current inheritance behaviour. It does not change the runtime yet.

## Resolution and comparison

1. Maintain a temporary index keyed by the existing parsed pane ID, preserving case. Skip unset IDs and DEFAULTS. Seed from accepted catalogue records, checking every member of each group before choosing a representative. Report inconsistent stored groups and block their use. Include the old record when replacing a source key.
2. Preserve explicit field values and their locations as semantic actions run. Keep DEFAULTS separate from explicit values because _startNewItem currently copies defaults. Reject contradictory repeated assignments before layout or paper actions can reset them. Treat explicit NONE and not-applicable as values.
3. For a new ID require a valid definition using normal defaults. Retain the current definition-before-reference rule. Never register a recovery grid. For later records resolve each physical field in order of explicit value, canonical pane, then defaults. Keep source metadata independent. Inherit the entire grid only when omitted. An explicit grid describes the whole pane, so never copy individual missing cells from the original.
4. Compare supplied values before destructive normalisation, then compare the validated effective designs before adding a record. Use SourceRecord.philatelicSignature and its recursive SubSourceStore projection as the starting point. Additionally remove the enclosing source type and its issue and withdrawal dates from the pane comparison, subject to confirmation that these describe the release. Retain barcode date, country, value and currency, design, printing, paper, gum, perforations, all four edges, phosphor, varnish, security and all remaining physical fields. Preserve child roles. Ignore source keys, provenance, references, notes and generated links. Use typed equality, independent of display strings or compact codes.
5. Compare dimensions first, then each coordinate in row order, including empty versus occupied and nested layouts. Resolve occupied cells against their own parent before comparison so a redundant explicit value equals the inherited value. Report differing typed fields with one-based paths. A signature mismatch without a mapped field must still reject. Add a field inventory test so new fields require an explicit policy.
6. Use the same validator at compiler finalisation and catalogue merge. Stage the batch, collect deterministic errors and refuse publication on conflict. Leave both the index and live catalogue unchanged. Never use a rejected definition for later inheritance.

Example diagnostic

    PANEID SharedPane in later conflicts with original
    LAYOUT ROW 2 COLUMN 5 BARCODEDATE expected 2023-06-16, received 2023-06-17

Include both file and line locations when known. For different dimensions report both row and column counts without indexing incompatible cells.

## Acceptance tests

- Accept the two inheritance groups in TestSourceLayouts, identical explicit definitions, equivalent aliases and changed provenance. Keep unrelated unnamed records independent.
- Reject different paper, edge, face value, barcode date, screen, or equal-area grids of different shape. Reject moved, added or removed cells and nested overrides. Check both definition orders and multiple differences.
- Test changed defaults versus explicit conflicts, repeated assignments and both orders of NO-BANDS with numeric width. Assert diagnostics survive recovery and identify both keys.
- Repeat across files and same-key replacement. After a failed batch verify the original catalogue and reverse links are unchanged and a later valid import succeeds.
