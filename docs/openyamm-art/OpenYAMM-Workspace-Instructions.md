# OpenYAMM art workspace handoff

Based on the project snapshot in `OpenYAMM Mod1.zip` and `OpenYAMM mod2.zip`, including the workflow revisions dated 24 December 2026.

## Start here in this repository

- Read the relevant workflow linked below and the [art decisions and approved baselines](Art-Decisions.md).
- For a KX release change, start from the [installable mod layout](../../mods/kubla_xeen_characters/) and its character table. For other tasks, start from the [checked-in art references](../../source/art-references/) or the specific approved files supplied for the task.
- Supply the target build and asset mapping when integrating. The setup and inventory below also describe the original archive snapshot for jobs that need additional archive-only material.

## Set up a workspace from the original archives

1. Upload both ZIPs and this guide. Extract the two archives side by side into the same project folder. Preserve the internal paths and filename case. Skip `__MACOSX/`, AppleDouble `._*` files, and `.DS_Store`. Keep variant folders separate, even when their PNGs have the same basenames.
2. Put this in the workspace or project instructions field.

   > Read OpenYAMM-Workspace-Instructions.md first, then the relevant workflow document from Mod1. Use the extracted project files as the current art baseline. Follow my active request for the character or item, scope, and deliverable. Use example prompts and past fitting notes as references for the requested work. Respect approved checkpoints and report which file, bench, and in-game checks you actually ran.

   In a Codex repository, the existing `AGENTS.md` can point to this guide.
3. For each job, name the exact character ID or item ID and the approved folder or files to start from. Specify creation or adjustment, the affected frames, layers, or body types, the target OpenYAMM build when known, and whether you want art exports or game integration.
4. Add task-specific inputs if needed. The snapshot contains exported PNGs and workflow notes. Obtain `openyamm_paperdolls.zip` and the relevant starter manifest, masks, and templates from the bench when they are needed. Supply the target checkout or its exact mappings and source tables for integration. The two archives contain no mod manifest, starter pack, or full game tables. [OpenYAMM Paperdoll Bench](https://oyeditor.jasicek.net/paperdoll/)

## What is in the snapshot

| Archive | Contents |
| --- | --- |
| `OpenYAMM Mod1.zip` | All three workflow documents, `Original PC paperdoll and portrait restoration/`, and `Paperdoll Backgrounds/`. The restoration folder includes the seven-part `7pc05` example and six complete 56-frame portrait groups. |
| `OpenYAMM mod2.zip` | `KX Characters Mod/` with seven complete portrait groups, associated paperdolls, and separate `alt` doll folders. Also contains `MM8 PCs/` paperdoll components and the three armor sets under `Armors/`. |

Confirm the runtime ID from the game mapping before copying or renaming files. The [**KXpc03** benchmark](../../source/art-references/portraits/KXpc03-01.png) came from `KX Characters Mod/KCpc03/KXpc03-01.png`. In the restoration folder, `9pc63/` contains `9pc61` filenames and `9pc64/` contains `9pc60` filenames. Keep those folders separate until the intended mapping is confirmed. Some alternate KX dolls reuse the primary set's basenames.

## Make or adjust portraits

Read [OpenYAMM-portrait-generation-workflow.md](OpenYAMM-portrait-generation-workflow.md), revision 4.

1. For a new character, make **frame 01** first and get approval. The supplied character reference sets identity. **KXpc03-01** sets native-size framing. On the **118 × 158 px** canvas, check the anatomical midline near X 59–60, eyes near Y 68–72, and lips near Y 110–112. Compare the full facial landmark map in the workflow, including brows, cheeks and chin. Scale the actual face proportionally and let large hair or accessories crop naturally where appropriate.
2. Use the approved frame 01 as the identity master. Use matching numbered templates for expression, gaze and pose. Generate or edit in small batches. The project workflow suggests seven groups of eight, in 4 × 2 working sheets. Inspect actual cell boundaries and crop at source resolution. Measure any batch drift before correcting it. Preserve intentional turns and ducking.
3. For an adjustment, start from the approved PNGs and preserve frame 01 and unaffected frames unless the request includes them. Check that frame 12 keeps the neutral face scale under petrification, frame 17 follows the upward gaze template, and frames 35–36 lower the head at the same scale. Inspect individual frames at native size, on light and dark backgrounds, for identity drift, neighboring-cell fragments, visible matte, and accidental removal of foreground.
4. A full portrait set is **56 individual 118 × 158 RGBA PNGs**, numbered 01–56 with the assigned prefix and separator. The archived KX art uses names such as `KXpc03-01.png`. The released content mod uses names such as `kubla_xeen_characters_kxpc0301.png`. Verify actual transparency, visible foreground, dimensions, and every slot. Put those PNGs at the top level of the delivery ZIP. Keep sheets and previews separate. [PC portraits bench](https://oyeditor.jasicek.net/paperdoll/#portraits)

## Make or adjust paperdolls

Read [OpenYAMM-paperdoll-creation-and-restoration.md](OpenYAMM-paperdoll-creation-and-restoration.md).

1. Confirm the body's assigned type and supported slots. Start with the latest approved same-type template or the approved set being revised. Use **`Original PC paperdoll and portrait restoration/7pc05/`** as the T1 finish and worked export reference. The archive's `MM8 PCs/pc21` and `pc22` provide minotaur examples, and `pc23` and `pc24` provide troll examples. Use the portrait for character identity and the matched starter/bench layers for geometry.
2. Assemble on **350 × 756 physical pixels** at **2×** and **100% sprite scale**. Use top-left physical starter coordinates and export each native crop with its existing internal padding. Preserve reference mask occupancy, limb joins and grip gaps. The workflow allows small, recorded head silhouette exceptions for features such as hair, ears or horns. Check equipment clearance when using one.
3. Use the mapped filenames and parts. The project normally uses `bod`, `lho`, `lhd`, `lhu`, `rhd`, `rhu`, and `rhb` where supported. Assemble both right-hand states with the standard left arm and check alternate and mixed left/right poses with their matching masks. Check joins, clothing and laces behind movable arms, feet, and foreground grip fingers with a weapon. For a full restoration, show the four standard and alternate preview assemblies on the original background at the same scale.
4. After preview approval, export from the approved art and reassemble the saved PNGs at the recorded offsets. Check relevant equipment. For an adjustment, deliver the affected parts and any dependent corrections, with filenames, native sizes, physical top-left X/Y and a short validation summary. [Paperdoll Maker](https://oyeditor.jasicek.net/paperdoll/#paperdolls)

## Create or fit armor

Read [OpenYAMM-armor-creation-and-fitting-instructions.md](OpenYAMM-armor-creation-and-fitting-instructions.md), revision 1.1.

1. Resolve the item ID, source world, slot, exact `Pic File` stem, inventory dimensions and existing placement from the target build. For a new design, fit a provisional T0 in both poses and show the source and fitted previews for approval before adapting the approved design to other bodies. For a targeted fix, start from the approved item files and keep unaffected bodies and the icon.
2. Fit to each body's stance, torso, neck, shoulders and arm angles. Retain the approved material and design. Keep the face and feet clear, make collars and cuffs open correctly, and check the bent and lowered right arm individually. Use pose-specific sleeves where needed.
3. For standard body armor, export native cropped **2× RGBA** PNGs for **T0–T4**, using `v1`–`v5` for weapon and `v1a`–`v5a` for empty hand. Keep both filenames even if the same pixels fit both poses. Follow the build's rules for other slots and special bodies. Register each pose pair at its shared logical X/Y. **Armor equipment coordinates in the tested table are positive right and down**, so multiply by two for the physical position at 2×. Check the target character-body table separately for its Y convention.
4. In Equipment Fitting, select the armor slot, 2× scale, and **character background off**. Load the actual final PNGs at their recorded X/Y. Test both poses for each relevant type and check materially different alternate portraits. Inspect collar, cuffs, sides, hem and feet alongside the applicable length and coverage diagnostics. Record the exact tested portrait/pose coverage and any residual warnings.
5. For a full art pack, include the ten overlays, the separate native-size inventory PNG, and fit notes with dimensions, logical X/Y and the proposed placement row. Keep inventory footprint and item stats unless the request changes them. For integration, verify the target build's replacement or content-mod support, exact runtime paths, and safe row-patching method. Validate the package and report actual in-game results separately from bench results. [Equipment Fitting Bench](https://oyeditor.jasicek.net/paperdoll/#equipment)

### Armor baselines in Mod2

| Set | Start here |
| --- | --- |
| **10089 Beldonian Hard Leather** | `Armors/10089-Beldonian-Hard-Leather-final-PNGs/` and `Armors/fitting-notes.txt`. Approved blue-leather waist revision, 182 × 206 icon, logical placement row and documented 64 bench pose checks. |
| **10367 Quilted Armor** | `Armors/10367-quilted-armor-final/`, including `README.txt` and `complex_item_pictures-row.tsv`. 177 × 206 icon and documented representative and alternate portrait bench checks. |
| **10095** | `Armors/mm9_item_10095-final-pngs/`. 174 × 206 icon and all ten overlays. Resolve placement and fit history from the target build or approved records before integration. |

For 10089 and 10367, the notes specify the MM9 world `icons_x2` and `complex_item_pictures.txt` paths and the **Hip** profile for the approved revised hem. Use their supplied item rows for those exports after confirming the target build. The notes report bench checks and leave in-game verification pending. The archive has no equivalent placement or test notes for 10095.
