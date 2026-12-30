# StampCat specification · Separating booklets from panes

Current implementation scope · Proposal for review
The compiler and application have not yet been changed.

## 1. The decision

### The philatelic structure

A booklet contains one or more panes. The pane carries the physical characteristics of its stamps. The booklet tells us which panes were issued together and in what order.

~~~text
Booklet (ordinary or prestige)
└── Ordered pane references
    └── Pane
        └── Stamp characteristics recorded on the pane itself, by position
~~~

A stamp’s position can determine its perforation edges. Even when all ten stamps in a booklet pane have the same face value, a corner stamp can differ from a stamp in the middle of a row. StampCat therefore records every position in a pane. We call each of these positions a **sub-source**.

The master catalogue answers a different question. Which physically distinguishable stamps can a collector find? Several positions, even in different sources, may yield the same variety. That variety has one **master stamp** record linked to all its possible sources.

### This pass

Move the existing booklet layout and stamp-processing semantics to PANE. Give BOOKLET one new field, **Panes**, containing an ordered list of references to those definitions. Keep publication information on the booklet. The same arrangement covers prestige booklets. Single-value and multi-value describe the pane.

Leave sheets, simple coils and multi-value coils unchanged. Their grammar, records, generation and navigation are outside this pass.

### How StampCat stores that structure

**Flatten the hierarchy for storage and preserve the relationships between records.** A booklet, a pane and a stamp position sit at different levels in the philatelic structure. In software, each is a record in its own right. The four record types used in this pass use the same field and collection machinery.

~~~text
EnumAccessibleRecord
    ├── SourceRecord
    ├── PaneRecord
    ├── SubSourceRecord
    └── StampRecord
~~~

This diagram shows the common record interface. The relationships in the first diagram are carried by the data in those records.

| Record | How it preserves the philatelic structure |
| --- | --- |
| SourceRecord | A booklet stores release information and its ordered PaneList. |
| PaneRecord | A pane ID identifies one layout. Each row and column locates a sub-source. |
| SubSourceRecord | Each position in the owning layout holds the complete characteristics of the stamp at that coordinate. |
| StampRecord | Each master variety links back to its sources. The catalogue retains the paths through the relevant booklets, panes and positions. |

The common interface lets the same grid, inspector and field-selection code work at every level. Following a reference or opening a layout reconstructs the collector’s view of the hierarchy.

### Example · A shared pane

Booklets A and B have different covers but contain the same pane design, P123. Booklet C contains P124. Prestige booklet D contains P123 twice, with P124 between them.

| Source | Ordered pane IDs stored on the source |
| --- | --- |
| A | P123 |
| B | P123 |
| C | P124 |
| D | P123, P124, P123 |

The pane catalogue needs just two records. P123 holds a 2 × 5 layout and P124 holds a 2 × 6 layout. Opening D shows three panes and 32 stamp positions. Its first and third panes both lead to the same stored P123 layout. Their order tells us which occurrence we are inspecting.

If a variety occurs only in P123, its master record lists A, B and D once each. Both occurrences in D remain traceable.

### What survives compilation

The link from booklet A to P123 is part of the catalogue. By contrast, DEFAULTS and VARIANT simply save typing in the DSL. The compiler completes each record at END-OF-ENTRY and discards the steps used to construct it. If P124 was created as a variant of P123, the two pane definitions are independent thereafter.

## 2. Current implementation and findings

The compiler currently maps BOOKLET to a booklet-pane source type. SourceRecord holds issue information, physical characteristics and a recursive SubSourceStore. A repeated PANEID can copy the earlier layout. This fixed abbreviated input, but it leaves several copies of one design and no explicit place for the order of several panes in one booklet.

### Confirmed conflict when a pane ID is reused

A temporary Xcode test compiled three ordinary BOOKLET entries with production validation enabled. All three specified PANEID Pane123. The first supplied the common stamp characteristics. The second supplied a different LAYOUT. The third supplied only the ID. Both runs succeeded without a compiler error.

| Input order | First booklet | Second booklet | Third booklet, layout omitted |
| --- | --- | --- | --- |
| 5 columns first | 2 × 5 | 2 × 6 | 2 × 5 |
| 6 columns first | 2 × 6 | 2 × 5 | 2 × 6 |

The second booklet inherits value and colour while keeping its explicit layout. The first record remains unchanged. SourceRecordsCollection.paneAlreadyDefined returns the first matching record and SourceRecord.copyUnsetFields fills only an unset layout. Neither step checks that the two layouts agree. Consequently, the meaning of a later abbreviated reference depends on input order. This happens without VARIANT.

**Design rule.** The DSL gives PANE its own production. A BOOKLET body accepts only pane references. Both of the original layout declarations inside BOOKLET are syntax errors, including the first. Conflicts between two independent PANE definitions are a separate validation question.

### Why sub-sources use SourceRecord

The original implementation reused SourceRecord so a STAMP entry could use the same semantic actions as its parent. The author confirmed that intent. Because each SourceRecord owns a SubSourceStore, the same choice also allowed a position to contain another layout. The DSL does not require that recursion.

### What the grid displays

A temporary test defined a synthetic 2 × 5 pane with a barcode date specified only at row 2, column 5. A second booklet reused the pane. Both sets of ten rows showed face value and colour, and the final position in each carried the test date. All 20 rows also returned true from SourceRecord.isEmpty() because sourceType was unset. The diagnostic and 14 existing tests passed.

| How StampCat works today | Effect today | Proposed behaviour after refactoring |
| --- | --- | --- |
| Today the compiler copies only value and colour into ordinary positions. The current StampItemCreator fills in the remaining common fields during stamp generation. | The viewer sees incomplete rows. | The compiler completes every sub-source at END-OF-ENTRY. This removes the later copying step from StampItemCreator. |
| XYGrid offers Expand even on records with no children. | The user can open a view with no meaningful destination. | Offer Expand only for a record with a valid child collection, as specified in section 7. |
| SourceRecord.isEmpty() tests sourceType. | A populated child can be called empty. | Validate each position by its required fields. |
| XYGridCell’s Expand action changes view without capturing the clicked row. | A previously selected source can open. | Pass the clicked record key to the navigation action. |
| SubSourceRecordsView writes the child index into selectedSourceRecord. SourceInspector reads the main source store. | Selecting a child can show an unrelated source or lose the parent. | Keep separate selections and bind detail to the displayed collection. |

These are separate failure modes. A blank inspector, an unresolved position and an ordinary stamp with no overrides need different treatment.

## 3. Ownership and storage

### The new Panes field

Add one field to EnumAccessibleFieldID and expose it on SourceRecord for booklets. Follow the collection-field pattern of sourceList and stampsCreated, but preserve order and duplicates. The following Swift sketches show the relevant members only.

~~~swift
// In EnumAccessibleFieldID
case panes = "Panes"

// On SourceRecord
var panes = PaneList()

struct PaneList: Codable, Equatable {
    var ids: [PaneID] = []
}

struct PaneRecord: EnumAccessibleRecord {
    let paneID: PaneID
    let layout: StampLayout
}

struct StampLayout {
    let perimeter: PerfEdgesStyle
    let positions: [[SubSourceRecord]]
}

struct SubSourceRecord: EnumAccessibleRecord {
    let coordinate: Coordinate
    let characteristics: StampCharacteristics
}
~~~

For booklet D, the Panes column displays P123, P124, P123 in that order. Display text is derived from the typed list. Expanding the row follows its IDs. A compiled booklet requires at least one reference. A sheet or coil does not expose this field.

**Definition and occurrence.** The pane catalogue stores each case-preserved ID once. The same ID may occur several times in a booklet. Identify an occurrence by the booklet key and original list position, independent of display sorting. A reference cannot create or modify a definition.

**Position identity.** Use the owning pane key and coordinate. Use zero-based indexing internally and one-based values in input, views and diagnostics. Add the source key and, for booklet navigation, the original pane list position. Sorting never changes identity.

**Construction rule.** Only the compiler draft may contain optional cells. At END-OF-ENTRY, validate positive dimensions, rectangular shape, coordinate coverage and all required stamp characteristics. Construct the immutable grid only after every check succeeds. Restrict construction of SubSourceRecord and StampLayout to validated initialisers. Apply the same checks when decoding stored records. A missing or invalid cell fails the whole layout.

There is no empty SubSourceRecord initialiser. The viewer reads the grid in row order, without substituting a default SourceRecord, skipping a cell or inventing a row. A non-optional array alone cannot guarantee that its elements contain valid stamps.

**Compiled positions.** Each position stores all applicable stamp values. Only compiler drafts may contain unfilled cells or sparse overrides. Discard assignment history after validation. Labels, advertisements and blank spaces would require explicit declarations if supported later.

**Single-value panes still require a layout.** A 2 × 5 pane with cut outer edges and torn internal edges has ten positions and six different edge combinations even if every stamp has the same face value.

## 4. Preserve the enum-accessible architecture

Keep `EnumAccessibleFieldID` as the common vocabulary. Keep `EnumAccessibleRecord`, `EnumAccessibleRecordsCollection`, `FieldsSelectionData`, `XYGridPresentableProtocol` and XYGrid as the shared presentation path. Define each field once and let each view choose its labels, selection and order. A new record kind should require a field mapping and collection, without a new table, inspector or parallel field enum.

### Share typed values as well as field IDs

Use StampCharacteristics for the physical values in each SubSourceRecord and StampRecord. Use the same Swift field types in compiler drafts. Only drafts track whether a field was supplied. Complete means all required values are present. Optional unknowns and explicit not-applicable values retain their domain meanings.

For example, .paper reads the stored paper on a sub-source or a stamp. A pane can summarise its positions. The booklet exposes .panes and never assumes the paper of the first pane applies throughout.

| Existing field or family | Authoritative owner | What other records expose |
| --- | --- | --- |
| recordKey, sourceType, sourceName, issueDate, withdrawalDate | Source for release information. Each independently identified record keeps its own key. | Positions show source context. Stamps derive possible releases from links. |
| panes, paneID, sourceLayout | A booklet owns its PaneList. Each pane owns its ID and layout. | Follow the ordered IDs to inspect the individual layouts. |
| country, faceValue, denomination, currency, colour | Layout common values and permitted position values | Resolve as a consistent group. Check denomination and currency against FaceValue. |
| printer, printingMethod, dop, paper, gum, perforation, ellipticalPerfType, size | Physical layout | Share with compiled positions and stamps. Permit local changes only where the grammar and field policy allow. |
| perfEdgesStyle | Layout perimeter and the existing position edge calculation | Show the resulting four edges on the position and stamp. |
| backPrint, barCodeDate, font, headType, portrait, regionalSymbolType, screenedValue, securityCode, valuePositionHorizontal, valuePositionVertical, valueShape | Physical characteristics | Preserve supported position overrides including explicit not-applicable. |
| phLayout, phInk, phScreen, phWidth, varnish | Common defaults plus supported local values | Validate the resolved combination per position, including prestige panes. |
| catalogueEntry, referencesEntry, notes, sourceFileName | The source, pane or observation to which evidence applies | Present with origin. Retain multiple references without overwriting one with another. |
| aliases, equivalentSourceList, sourceList, stampsCreated | Identity or derived relationships | Keep outside physical equality. |

Keep .panes distinct from .paneID. The former identifies a collection field on a booklet. The latter identifies a single pane. The Panes column must retain repeated IDs when displayed or saved.

### One field policy, shared by all consumers

Extend the existing enum through an exhaustive Swift switch or a checked table keyed by EnumAccessibleFieldID. For each field declare its supporting record kinds, typed accessor, permitted writers, inheritance rule, comparison role and display formatter. Use typed key paths or typed functions for physical values. Keep record-specific fields on their owners. Do not round-trip a date, colour or face value through descriptive text to compare or copy it.

| State | Behaviour |
| --- | --- |
| Unsupported for this record kind | Exclude from that schema. Return a typed unsupported result for direct queries. |
| Supported but omitted | Fill during compilation where a value is available. Reject any remaining required omission. |
| Explicit NONE or not-applicable | A real value that blocks inheritance. Validate it against related fields. |
| Explicit ordinary value | Apply if permitted, otherwise diagnose the field and location. |
| Invalid input | Keep the input and diagnostic in the draft. Never convert it to omission. |

Declare a schema even for an empty collection. Use getSetAndUsedFieldIDs() to suggest initial visible columns only. Replace the generic assertion-based source setter with checked typed assignment. Test all enum cases, including the .empty field identifier. Adding a field must force a decision about inheritance, comparison and applicability.

### Share compiler actions without recursive records

Keep a single semantic action per characteristic. On entering a STAMP, save the parent target and direct typed assignments to the position draft. On END, attach the overrides at the specified coordinate and restore the parent target. For example, SemAddPhosphorInk parses one value and uses the same field policy for a pane default and a local override. The grammar and field policy determine which targets accept each field. A position cannot receive a child layout. Test shared parsing, unsupported assignments and restoration of the parent after errors.

### Fit the current Swift protocols

All four types in this pass conform to EnumAccessibleRecord. Put stable identity, field schema and typed field access in the shared contract. Keep compact coding and mutation as separate capabilities where applicable. No record needs a dummy compact code or an editable identity just to appear in a grid.

Use the same EnumAccessibleRecordsCollection, FieldsSelectionData, XYGrid and inspector machinery for all four types. Keep shared field handling independent of booklet navigation.

## 5. Let the grammar enforce ownership

**Move the existing booklet semantics to PANE.** Reuse the layout, physical-field and STAMP actions with a pane draft as their target. Replace the booklet’s physical-field processing with an action that appends each PANEID to SourceRecord.panes. Validate the list at END-OF-ENTRY.

The following proposed DSL uses PANEID for a reference. The examples omit unrelated required physical fields.

~~~text
PANE P123
    VALUE VI 3p
    COLOUR Olive
    LAYOUT ROWS 2 COLUMNS 5
END-OF-ENTRY

PANE P124
    VALUE VI 3p
    COLOUR Olive
    LAYOUT ROWS 2 COLUMNS 6
END-OF-ENTRY

BOOKLET original
    PANEID P123
END-OF-ENTRY

BOOKLET reissue
    PANEID P123
END-OF-ENTRY

BOOKLET modified
    PANEID P124
END-OF-ENTRY

PRESTIGEBOOKLET collection
    PANEID P123
    PANEID P124
    PANEID P123
END-OF-ENTRY
~~~

### Grammar boundary

Illustrative EBNF. The names of the productions and the spelling of the reference keyword are proposed. The restriction on booklet contents is the design decision.

~~~text
BookletEntry = ("BOOKLET" | "PRESTIGEBOOKLET") SourceID
               PaneRef { PaneRef } "END-OF-ENTRY" ;
PaneRef      = "PANEID" PaneID ;
PaneEntry      = "PANE" PaneID LayoutDefinition "END-OF-ENTRY" ;
~~~

Route ordinary and prestige booklets through BookletEntry. Accept one or more PANEID references in order, including repetitions. Reject inline LAYOUT, STAMP and physical fields. Only PaneEntry uses LayoutDefinition in this grammar fragment.

The booklet header supplies the source key. Release metadata belongs to the source model. With a reference-only body, any DSL entry of cover, dates or catalogue information needs a separately agreed location. Do not silently expand the booklet body to accept it.

### Reuse and derivation

A second booklet referring to P123 performs a lookup. No physical fields are copied into the booklet. An independent PANE P124 can be derived from P123. A possible pane shorthand is `VARIANT PANE P123 TOCREATE P124` followed by pane edits. This grammar extension is a proposal. Only an explicit pane definition or pane derivation may introduce a pane ID.

### DEFAULTS and VARIANT initialise compiler drafts

DEFAULTS supplies starting values for a new entry. VARIANT starts with a value copy of a previously compiled record and assigns a fresh key. Neither creates a lasting dependency. A later change to the base cannot change a compiled variant. Do not copy generated links.

For a variant that keeps its grid, copy all completed positions. A proposed precedence rule is that a new common assignment applies across the grid, followed by any local STAMP assignments in the new entry. For example, setting PAPER on a variant replaces the paper at every eligible position, regardless of how the original values were entered. Fields left alone retain their copied values. No original assignment history is needed.

An explicit replacement LAYOUT discards the copied grid. Require enough common values and position definitions to complete the replacement using applicable defaults and new input. Never infer a common value from the first cell of a mixed pane.

A booklet variant can reuse or replace the ordered references only. Give it a dedicated reference-only production if supported. Remove the generic VARIANT route into ItemsDataOpts for booklets. A source variant must never provide a way around the grammar boundary. Physical DEFAULTS apply when defining a layout and never flow through a booklet reference.

### Every layout position must be accounted for at compilation

Today the compiler fills ordinary positions and checks coordinate bounds. A second STAMP at the same coordinate can replace the first. Missing multi-value stamps can survive compilation and trigger value and colour errors only during stamp generation.

**Proposed rule.** At END-OF-ENTRY for PANE, including a pane variant, validate every position before accepting the definition. At the end of a booklet check its references.

1. Require positive dimensions. As each STAMP is read, check its one-based coordinates against the declared grid. Track the first declaration at each coordinate. Reject any second declaration in the same entry, even if identical, and report both locations before anything can be overwritten.
2. For a single-value layout, populate every unspecified position from the common characteristics. Apply each permitted local override once. An inherited position needs no STAMP clause.
3. For a new multi-value grid, require a STAMP with face value and colour at every coordinate. A variant retaining its grid starts with complete copied positions. A replacement grid must account for every position afresh.
4. Walk the grid in row order. Validate the effective characteristics at every position, including inherited positions. Report every missing coordinate using the layout ID and one-based row and column. Counting STAMP clauses alone cannot detect a duplicate masking a gap.
5. Keep an incomplete definition out of the catalogue and stamp generator. The compiler reports missing definitions before StampItemCreator runs.

For example, a 2 × 2 multi-value pane with three valid entries and the bottom-right position omitted should produce one actionable diagnostic for the missing stamp.

~~~text
PANE P123, LAYOUT ROWS 2 COLUMNS 2
Missing STAMP at ROW 2 COLUMN 2.
~~~

### A single validation path for imports and edits

1. Index independent definitions by typed key. Resolve each reference against an accepted definition of the required type. Reject unknown IDs without creating placeholders. A rejected draft cannot become a base.
2. Capture explicit assignments with source key, file, line and coordinate before defaults or semantic actions can overwrite them. Reject contradictory repeated values. Preserve equivalent aliases. An assignment such as NO-BANDS must not erase an explicit numeric width in either input order.
3. Initialise the draft from DEFAULTS or the VARIANT base and apply new assignments. Reject duplicate PANE definitions, even identical ones, with both locations. Repeated PANEID references are valid.
4. Run the layout completeness checks above before registering a definition. Require definition before reference. Never register a recovery grid.
5. During that check compute each position’s edges and apply local assignments. Store the complete typed result and discard the draft. Preserve explicit absence.
6. Stage sources, panes, occurrences, stamps and links together. Collect deterministic errors. Publish only after the whole batch succeeds. A failed merge leaves the previous catalogue and reverse links intact. A deliberate correction to a shared pane needs a separate operation listing every affected source before rebuilding them.

### Three different diagnostics

~~~text
Syntax error in BOOKLET modified, line 18
Found LAYOUT. Expected PANEID or END-OF-ENTRY.
Define the layout in a separate PANE entry.

Unknown pane in BOOKLET modified, line 18
PANEID P124 has no accepted definition.

Duplicate PANE P123 in new.txt line 18, first defined in base.txt line 6
Pane IDs must be unique.
Use a different pane ID for a different design.
~~~

## 6. Proposed responsibilities after compilation

**Every sub-source is complete before StampItemCreator runs.** Opening a pane immediately after compilation must show the same physical characteristics as opening it after stamp generation.

| Component | Responsibility in the proposed design |
| --- | --- |
| Compiler | Complete and validate the pane’s positions, including calculated edges. Store validated pane references on the booklet. |
| StampItemCreator | Follow the booklet’s PaneList and traverse each pane’s stored positions, generate applicable varieties, match or create master stamps and maintain links in both directions. |
| Grid and inspector | Read the compiled sub-sources directly, even when the master catalogue has yet to be generated. |

Move common-field copying, edge calculation and local overrides from the booklet generation path into pane compilation. Limit this change to booklet processing. Other source paths keep their existing behaviour.

### What the compiler stores

Suppose a pane specifies 3p, Olive, FCP and PVA. The common barcode date is 15 June 2023. Only the final position specifies 16 June. At END-OF-ENTRY the compiler stores ten complete records. Two are shown below.

| Position | Value | Colour | Paper | Gum | Barcode date |
| --- | --- | --- | --- | --- | --- |
| Row 1, column 1 | 3p | Olive | FCP | PVA | 15 June 2023 |
| Row 2, column 5 | 3p | Olive | FCP | PVA | 16 June 2023 |


The grid, inspector and stamp creator read the same stored fields. None needs to look up a default, follow a variant link or reconstruct a position. Repeated physical values cost storage, but each named pane is stored only once, however many booklets reference it.

### Generation and provenance

For each booklet follow its PaneList in order. Visit each position in each referenced pane, generate applicable varieties and match or create master stamps by physical comparison.

Retain the booklet key, original list position, pane ID and coordinate for each path to a master stamp. Derive unique stampsCreated and sourceList entries from those paths. Removing one occurrence removes a source link only when its final path disappears.

A physically different cut edge or barcode date can create a different master. Another cover, source type or date of issue alone cannot. Compact-code strings remain a separate representation. Choose bit allocations and enum ordinals to suit the final field definitions.

## 7. Navigation and inspection

**Expand follows the ownership hierarchy.** Even a single-pane booklet opens its pane list first. The user can inspect the pane before opening its stamps.

| Selected record | Expand | Destination |
| --- | --- | --- |
| Booklet, including prestige | Yes | Ordered pane occurrences |
| Pane | Yes | Complete sub-sources in layout order |
| Sub-source | No | None |
| Master stamp | No | None |

The active collection supplies the destination for the clicked record’s stable key. XYGrid offers Expand only when that destination exists and has children. Recheck the key when the action runs. If the record has disappeared, stay in the current view. A prior selection must never determine which record opens.

- **Sub-Source Records** starts with row, column, face value and colour. Show source, pane ID, applicable occurrence and dimensions in the heading. The inspector reads the selected row from the active collection. Keep source selection independent of mouse and keyboard child selection.
- **Back** returns to the immediate parent, preserving the selected key, scroll position, field selection and sort where possible. Revalidate keys when collections change. If a parent disappears show an explanation and return safely to the nearest valid list. Never index a collection at count.

## 8. Implementation and verification

Build one model and one catalogue format. Use small, hand-checked DSL examples to define the expected results.

| Stage | Deliverable | Exit check |
| --- | --- | --- |
| 1. Separate booklet and pane | Add .panes and PaneList to the source model. Introduce PaneRecord and SubSourceRecord. | A and B reference P123. D retains both occurrences of P123. |
| 2. Share field rules | Define typed field policies, enum-accessible schemas and compiler assignment rules. | Equivalent input produces identical complete sub-sources. |
| 3. Compile and validate | Build the catalogue directly from definitions, references and variants. Validate each batch before publication. | A duplicate definition fails. A variant with a fresh ID can change the layout. |
| 4. Generate stamps | Read compiled positions directly to generate master varieties and provenance paths. | Master counts and links agree with the worked examples. |
| 5. Present and inspect | Bind grids and inspectors to compiled rows. Implement Expand, independent selection and Back. | The selected position agrees with the generated stamp. Sorting and navigation preserve the correct parent. |

### Acceptance scenarios

1. Reject LAYOUT, PAPER, VALUE, COLOUR, STAMP and inline PANE in every booklet body at parse time, even before the first reference or when the supplied characteristic agrees with the pane. Reject an empty booklet. Test aliases and variant routes.
2. Define P123 once. A and B each reference it. Verify that the same definition is used by both and that an unknown ID fails resolution. Reject two PANE definitions of P123 in either input order. Report both declaration locations even for identical designs.
3. Derive P124 from P123 with a different layout and reference it from C. Verify that P123 remains unchanged. Repeating P123 within one booklet creates two occurrences of the same design.
4. Compile equivalent layouts using explicit input, DEFAULTS and VARIANT. Compare their physical fields after discarding compiler drafts and reopening the catalogue. Verify that changing the base leaves the variant unchanged.
5. Check all ten positions in section 6 before stamp generation. Verify both dates, paper, gum, value, colour and calculated edges. Confirm the inspector works before generation. Compare the compiled physical fields before and after generation and verify that they remain unchanged and agree with the generated stamps.
6. Reject missing multi-value entries and contradictory repeated assignments. Exercise both orders of conflicting phosphor fields. Test invalid, empty and 1 × 1 layouts and both import orders of conflicting complete definitions.
7. D retains three ordered occurrences and 32 positions through save and reload. Removing one occurrence preserves the remaining provenance. Removing the last applicable occurrence removes just that source link.
8. Test every field’s supported kinds, unset handling, typed assignment, display and comparison policy. An empty collection still supplies its schema. Unsupported writes produce diagnostics.
9. Compile a 2 × 2 multi-value pane with three positions and assert the missing ROW 2 COLUMN 2 diagnostic before generation. Repeat with four declarations where one coordinate occurs twice. Require both the duplicate and the gap diagnostics. Verify no catalogue or stamp changes.
10. Test single-value and multi-value panes. Reject duplicate and out-of-range coordinates. Accept complete grids. Check all ten single-value pane positions and their six edge combinations for the example in section 3.
11. Confirm a variant may edit one copied position once. Reject a second edit in that entry and an incomplete replacement multi-value layout.
12. Check same-key replacement, cross-file conflicts and rejected import batches. Verify rollback, then a successful retry. Compare sorted and unsorted UI selection. Test Back after a source disappears.
13. Verify Booklet → Pane → Sub-sources and Back at each level. Test repeated pane IDs, sorting, and expanding an unselected row. Sub-sources and master stamps have no Expand action.
14. Reject empty, ragged, missing-cell and invalid-stamp layouts during construction and decoding. Verify that a valid 2 × 5 grid displays exactly ten stored sub-sources in order without any default records.
15. Exercise all four record types through a generic EnumAccessibleRecord test. Check that .panes displays and round-trips the ordered list, including duplicate IDs.
16. Run the existing sheet and coil regression tests without changing their expected behaviour.

## 9. Decisions requested before implementation

| Decision | Recommendation |
| --- | --- |
| What does Source Records list? | Keep booklets in the source list. Show their panes through Expand and the pane catalogue. |
| What should a sub-source row show? | The complete stored stamp characteristics at that coordinate. |
| Where do issue and withdrawal dates belong? | On the issue source. Keep the printed barcode date physical. Preserve separate pane evidence where available. |
| How should a multi-pane booklet be entered? | Repeat PANEID in order. Decide the reference keyword and where to enter release metadata separately. |
| How should established designs be corrected? | Reject conflicting reuse. Provide a deliberate shared correction with an impact preview. |

### Future work outside this pass

The longer-term design adds CoilStripRecord as the fifth EnumAccessibleRecord type. It will share the pane layout implementation while retaining a distinct Swift type. Defer all coil changes, including the DSL, until that work is separately scheduled.

### Repository references

- [#53](https://github.com/TS200010/StampCat/issues/53) covers layout ownership and inheritance. [#59](https://github.com/TS200010/StampCat/issues/59) covers conflicting updates. [#84](https://github.com/TS200010/StampCat/issues/84) establishes identity and comparison distinctions.
- [#58](https://github.com/TS200010/StampCat/issues/58) and [#66](https://github.com/TS200010/StampCat/issues/66) cover shared field operations and schemas. [#55](https://github.com/TS200010/StampCat/issues/55) tracks layout compact coding separately.
- [#83](https://github.com/TS200010/StampCat/issues/83) covers master varieties and reverse links. [#63](https://github.com/TS200010/StampCat/issues/63) covers provenance and prestige phosphor. Preserve the override behaviour in [#1](https://github.com/TS200010/StampCat/issues/1).
- [#87](https://github.com/TS200010/StampCat/issues/87), [#28](https://github.com/TS200010/StampCat/issues/28) and [#19](https://github.com/TS200010/StampCat/issues/19) cover return navigation, bounds and selection identity.
