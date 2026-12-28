# Paper, screen and band validation (#48)

Research and proposed tests for the vocabulary at 50c45a8. No change to ink classifications or stored ordinals.

## Paper and application

[Robin Harris, Simplifying the Machins, sections 16, 23 and 27](https://adminware.ca/machin/SimplifyingMachins101.pdf) distinguishes the paper coating from phosphor printed on the stamp. OFNP and OFPP both lack optical brighteners. Only the latter is phosphorised. PCP incorporates an activator during manufacture. Retain PCP for unspecified finish and PCP1 and PCP2 for dull and glossy observations. Correct the FCP display spelling to Fluorescent Coated Paper in a coordinated vocabulary update.

[Steve McGill, Britain’s Marvelous Machins](https://www.scribd.com/document/349733280/McGill-S-Britain-s-Marveluos-Machins) describes PCP and ACP giving the sorting response of two bands and examples of unbanded OFPP. Only indexed extracts were accessible, so these examples support typical usage, not universal exclusions.

Papers.mayHavePhBands currently excludes ACP, LOWOBA and OFPP. Compiler semantics additionally forces those three to NO-BANDS and requires screen information for eligible records under its other checks. This leaves PCP, PCP1 and PCP2 on the band-eligible path. Low brightener content alone does not establish phosphor application.

- Model paper, brightener level and application separately. Keep existing paper tokens as catalogue descriptions. Treat NFCP to OFNP as a compatibility mapping pending catalogue confirmation.
- Expect no separate bands on ordinary ACP, PCP family and OFPP. Permit a documented exception with a warning and retain the observation. Leave LOWOBA, PPP, POP and contractor labels unresolved without issue evidence. Allow band observations on OCP, FCP and OFNP without inferring their presence.
- Distinguish unrecorded application, confirmed absence of printed bands, printed all-over coverage and phosphor in the coating. An unbanded phosphorised paper still has a sorting response.

## Screen

Harris identifies 150 and 250. [GB Stamp Rolls, Machin](https://www.gbstamprolls.com/queen-elizabeth-ii/machin/) documents both screens for some rolls. Keep DPI-150 and DPI-250 as catalogue tokens. Keep DPI-150-250 for a source offering alternatives. Never assign a combined screen to an individual stamp or infer 150 from silence.

For printed bands allow unknown screen with a completeness warning. For coating alone mark the printed screen inapplicable. For printed all-over coverage preserve a documented screen, otherwise leave unknown pending process evidence. Do not derive screen from ink. Validate only after all fields are read so NO-BANDS cannot erase contradictory evidence.

## Band geometry and width

Harris describes single left, centre and right bars and printing across perforations. An 8 mm stripe straddling a perforation can give 4 mm on each side. A split 8 mm span can comprise two 3.5 mm strips separated by 1 mm. [Adminware’s listings](https://adminware.ca/machin/index.php?Details=22) distinguish 9 and 9.5 mm two-band entries.

Retain PHWIDTH as the reported nominal span. Preserve the original convention when unknown. Record measured visible strip widths and gaps separately. Never double a loose-stamp measurement automatically. Evidence here supports 4, 8, 9 and 9.5 mm examples. Keep 4.5, 7.5 and 13.5 mm readable pending issue-specific verification. Test fixtures alone cannot validate those combinations.

Keep PB1L, CB, PB1R and PB2 for position and count. Translate legacy compound PB2 tokens to independent split and inset attributes. Allow inset on a single side. Preserve short and notched geometry separately. Model displacement and missing bars against a known intended design, with affected side and evidence. A lone observed bar cannot establish a missing partner.

## Proposed compiler tests

| Input or observation | Expected outcome |
| --- | --- |
| PCP1 or PCP2 with no printed bands | Preserve finish and accept without screen |
| LOWOBA with explicit bands | Preserve data and flag for review |
| OFNP with PB2 and omitted screen | Unknown screen and completeness warning |
| NO-BANDS with numeric width or screen, either order | Conflict with original values preserved |
| ALL-OVER with numeric band width | Reject incompatible width |
| DPI-150-250 on a single stamp | Reject unresolved alternatives |
| Split 8 mm versus continuous 8 mm | Distinct designs with equal nominal span |
| Inset left bar versus displaced centre bar | Distinct position and modification |
| Legacy compound layouts | Round-trip without changing compact ordinals |

Before changing grammar, verify each unresolved width and LOWOBA against named printings, confirm screen applicability for printed all-over issues, and check compact capacity under #2. Update both grammar copies, enum mappings, semantic checks and round-trip tests together.
