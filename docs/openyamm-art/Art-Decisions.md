# OpenYAMM art decisions

Use the target asset and the latest explicit approval as the basis for revisions. Record new approvals here with the asset ID, exact path or commit, changes approved, and checks performed.

| Asset | Baseline and decisions |
| --- | --- |
| KX – Xeen Characters | [Release 1.0.9](../../mods/kubla_xeen_characters/mod.yml), API 1.1, character IDs 22741–22747. The [character table](../../mods/kubla_xeen_characters/tables/character_data.yml) and [released art](../../mods/kubla_xeen_characters/assets/icons_x2) define the runtime mapping. The archived KX art differs from the release. Use the released files for mod fixes unless a specific archived variant is requested and its mapping is confirmed. |
| KXpc03 portrait framing | [Archived neutral frame](../../source/art-references/portraits/KXpc03-01.png) is the benchmark from the portrait workflow revision 4. Use it for native-size facial registration. Each portrait retains its own approved identity. |
| 7pc05 paperdoll | [Approved T1 example](../../source/art-references/paperdolls/7pc05/) uses the corrected foot and sandal and repaired trouser lacing. Use the workflow's frame dimensions and positions for this example. |
| 10089 Beldonian Hard Leather | [Approved blue-leather waist revision](../../source/art-references/armor/10089-Beldonian-Hard-Leather-final-PNGs/). The [fitting notes](../../source/art-references/armor/fitting-notes.txt) record 64 bench pose checks, Hip length profile, both pose files for each type, and the proposed world-local placement row. In-game verification is pending. |
| 10367 Quilted Armor | [Final T1-corrected artwork and placement](../../source/art-references/armor/10367-quilted-armor-final/). Its notes record the Hip profile and representative and alternate portrait checks in both poses. In-game verification is pending. |
| 10095 armor | The source archive has a final PNG folder with an icon and ten overlays. Placement and test notes are unavailable. Confirm the intended baseline and placement before importing it. |

The art references live under `source/` for future authoring tasks. Release packages are built from the corresponding installable mod folder under `mods/`.
