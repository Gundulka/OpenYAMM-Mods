# OpenYAMM — Armor creation, fitting and equipment workflow

**Revision 1.1 — 24 December 2026**

**Scope:** original equipment artwork for OpenYAMM, initially armor; includes both hand poses, body-specific fitting, inventory icons and mod packaging. This document supersedes the revision 1.0 equipment workflow and supplements the separate paperdoll project instructions.

**Revision focus:** lessons from Golden Chain Mail (877) and Scaled Leather (10090): snug chest and waist, complete sides and intended arm coverage, face clearance, true collar/cuff openings, pose-specific sleeves, clean texture registration, alternate-portrait fitting and reliable delivery.

## 1. Goal and working principles

Create high-quality, compatible equipment artwork for OpenYAMM. Start with the requested item name and in-game item ID. Use the original item and its source game's graphics as references for visual identity, materials, lighting, palette, silhouette and detail density. Produce original, newly rendered artwork that remains recognizably related to the reference through broad visual design cues, not a generic fantasy redesign or an exact copy of a third-party game asset. Preserve the latest approved project artwork whenever adapting to other body types.

Different equipment originates in different games. Do not impose one universal style, one material interpretation, or the same decorative motifs on every item. Improve readability, depth, shading and rendering resolution without gratuitous redesign. Do not add details unrelated to the design or confuse materials (for instance, a dark metal band is not necessarily a leather strap).

Use the current OpenYAMM reference assets and bench, not assumptions from earlier items. The armor may extend beyond the exact body silhouette where its construction requires bulk or thickness. It must still be correctly positioned, wearable and free of unintended skin exposure or clipping.

**Default fit standard:**
- Follow the actual chest, ribcage, abdomen and natural waist closely. Avoid floating, boxy or excessively loose armor; allow only realistic material thickness and bulk.
- Cover the front and both sides of the torso, shoulders and intended arm areas, including the armpits and the underside of bent forearms. No unintended skin or clothing gaps between torso and sleeve. Preserve deliberate openings only when consistent with the design or expressly requested.
- Where full arm coverage is requested, sleeves should reach the wrist or the beginning of existing bracers/gauntlets without overlapping hands or fingers. A sleeveless source is not an excuse to leave arms exposed when the user requests sleeves; note the deliberate design change.
- Never cover the face, chin, eyes, muzzle, or other head features. Preserve appropriate neck clearance and beard/hair visibility where feasible.
- Follow item-specific instructions over generic defaults. Do not copy one armor's fit, sleeve length, texture, or silhouette onto unrelated items.

## 2. Source inventory and game mapping

Before creating artwork, inspect:
- The supplied original item inventory icon, existing equipment sprites and approved project references.
- openyamm_paperdolls.zip: manifest, bench layers, assembled dolls, masks, zones and fitted equipment examples.
- [Current Paper Doll Maker](https://oyeditor.jasicek.net/paperdoll/#paperdolls)
- [Current Equipment Fitting Bench](https://oyeditor.jasicek.net/paperdoll/#equipment)
- The applicable OpenYAMM game tables and asset paths for the intended build:
  - [OpenYAMM repository](https://github.com/pjasicek/openyamm)
  - `docs/modding/PCS_AND_PAPERDOLLS.md`
  - `docs/modding/TABLES.md`
  - `docs/NAMED_MODS.md`
  - `packaging/MODDING.md`

Resolve the item's exact numeric ID, source world, slot, Pic File stem in items.txt, inventory icon path and dimensions, existing worn-art variants, and placement row in complex_item_pictures.txt. Check complex_item_picture_offsets.txt for portrait-specific exceptions and item_visuals.txt for inventory and draw-size settings. Use applicable world-local tables if the item is not in the shared engine tables. Verify exact filenames, paths, scales, casing, and supported formats against the intended build. Do not assume the numeric item ID is its filename. Do not assume the first field of the complex-picture table is the item ID.

Record the original positioning values and reference dimensions before changing anything. Use the actual bench body variants, not generic humanoid silhouettes. If the necessary references or mappings are unavailable, identify the missing information rather than inventing it.

## 3. Stage A — First artwork and approval

Start with T0 (human male) unless the user specifies another body. Make a separate transparent armor sprite without a character, floor, background, labels, frame or watermark.

### Art direction
- Study the source item's defining features and color relationships, including the shape, proportions and placement of major plates, trim, rivets, bands and other distinctive details.
- Preserve the original material appearance and lighting direction. Use appropriate, readable highlights and shadow gradients, metal thickness, reflections and curvature.
- Maintain perspective and placement relative to the paperdoll's stance. Do not independently mirror the image to construct asymmetrical details.
- For chain mail, render individually readable, interlocking metal links at a scale appropriate to the source rather than excessively fine, uniform noise. Retain the source's variation in highlights, link size and shadow where applicable.
- For rigid metal bands, plate and cuff surfaces, retain realistic volume and curved highlights. Do not render metal as leather or invent buckles, embossed symbols or color changes without a design reason.
- Keep the abdomen, waist, chest, shoulder and hem proportions appropriate to the item. Fit the chest and natural waist without squeezing or distorting the anatomy; the hem should follow the body in perspective rather than float, flare or become flat across the hips.
- For scale armor, preserve distinct overlapping plates and their directional sheen, thickness, irregular highlights and material texture. Maintain clear row alignment, scale size and any approved seams, trim and rivets. Do not stretch scales into streaks, invent extra decorations or flatten the torso into an unstructured sheet.
- Match the original game's rendering aesthetic as closely as possible in the new artwork: detailed, readable fantasy sprite art, not photorealistic product photography or cartoon art.

### Fit and anatomy
- Collars must wrap naturally around the neck. They may extend above the shoulder line but must not cover the chin, face, muzzle or head features. The collar must be a true opening: on a worn sprite remove the back/inner collar surface if it would otherwise paint over the neck, beard or head. Retain the visible front lip and side curvature. Do not confuse the standalone inventory icon, which may legitimately show the empty garment interior, with the worn sprite.
- Shape shoulders and armholes to hug the appropriate body while allowing armor thickness. Do not flatten a shoulder or force a sleeve to follow the wrong arm angle.
- Cuffs and sleeve ends must encircle the arm, so that the arm emerges through the opening rather than from behind or below a flat plate. Paint believable rim thickness, curvature and occlusion shadows; avoid a false dark seam across the center of the arm.
- Treat cuff openings differently for worn and standalone art. On a worn sprite, the inner opening must reveal the actual arm where appropriate; do not overlay a large dark ellipse over the wrist, fist or forearm. Inspect the direction of the cuff against the arm axis in both poses. Do not allow the wrist to emerge from the armor's side or below an unwrapped cuff.
- Use shorter sleeves only when consistent with the design and requested coverage. When longer sleeves are required, render genuinely different bent and extended sleeve geometries for the two right-hand poses instead of sacrificing coverage to share a sprite. In the bench the character's right arm appears on screen left. The weapon pose has a bent forearm and gripping fist; the empty pose has an angled lowered forearm and open hand. Keep the screen-right sleeve and torso consistent between poses.
- Control silhouette and coverage by observing the actual body. Do not enforce a paperdoll skin mask blindly: armor is a separate outer layer, not a skin replacement.
- Keep feet and other unrelated body areas clear unless the equipment slot requires coverage.

### Generation and registration

Use high-resolution image generation with the approved artwork and actual body/pose guides as references; use deterministic registration, resizing and transparency processing for accurate placement. Do not rely solely on generation for exact offsets or clean transparency.

For complex sleeve or racial geometry, generate separate, consistent pose/body artwork first, then register it with small local adjustments. Avoid extreme global nonrigid warping of a T0 sprite: stretched scale links, curled cuffs, wavy hems and warped shoulder edges are failures, not acceptable shortcuts. If a geometric correction distorts the construction or texture, regenerate the affected region or variant using the same design reference and re-register it. Keep the torso and nonmoving sleeve visually consistent in both poses. Where a local correction is enough, preserve all unaffected art.

When generating a multi-item sheet, use one distinct garment per panel, wide transparent gutters, no labels and no bodies. Inspect each crop individually for contamination from adjacent sprites, clean transparent edges and full silhouettes. Do not assume the sheet's auto-trim bounds are safe; verify the visible bounds and alpha.

Test the provisional T0 art on the live Equipment Fitting Bench with the character background OFF. Test both 'Holding a weapon' and 'Empty' right-hand positions, and at least the relevant representative portrait. Correct errors before showing the user another preview.

Show a side-by-side comparison of the source and new artwork at a comparable scale, plus both fitted poses. Use clear labels. Show neutral or transparent backgrounds so the silhouette and gaps are easy to see. Ask for approval before adapting the art to the other body types. On revision, alter only the requested or defective areas; do not unnecessarily change the approved design.

## 4. Stage B — Adapt to every supported body and pose

After the first design is approved, use that specific approved image as the common design reference. Do not generate each body as an independent armor design.

For an armor, prepare the following ten transparent PNGs wherever the build supports those variants:
| Body type | Bench variant | Holding a weapon | Empty |
| --- | --- | --- | --- |
| T0 human male | v1 | `<stem>v1.png` | `<stem>v1a.png` |
| T1 human female | v2 | `<stem>v2.png` | `<stem>v2a.png` |
| T2 minotaur | v3 | `<stem>v3.png` | `<stem>v3a.png` |
| T3 troll | v4 | `<stem>v4.png` | `<stem>v4a.png` |
| T4 dwarf | v5 | `<stem>v5.png` | `<stem>v5a.png` |

T5 dragon does not wear standard armor in the tested build. Confirm slot eligibility and suffix rules for the current build. Do not apply armor suffix/count rules blindly to helmets, belts, boots, cloaks, weapons, gauntlets or other slots. Some items have fewer or no worn-art variants.

Adapt neckline, shoulder width, armhole shape, chest volume, sleeve position, waist, length and hem to each body. Keep materials, detailing, lighting, relative decoration and overall appearance consistent with the approved art. Do not use a simple uniform resize of T0.

| Type | Body-specific fitting priorities |
| --- | --- |
| T0 human male | Snug chest and waist; complete side and armpit coverage; sleeves end at wrists or existing bracers as appropriate. Establish the approved visual standard. |
| T1 human female | Follow the actual narrower frame, chest, waist and hips; natural chest shaping only where anatomically appropriate, not a breast-shaped plate on male/racial variants. Fit both bent and lowered arms; do not leave bare strips at the elbow/forearm or distort cuffs. Keep the hem snug at the waist/hips and consistent between poses. |
| T2 minotaur | Fit the thick neck below the muzzle; broad shoulders and chest taper toward the waist. Check both MM8 pc21 and pc22: different heads/necklines and forearm silhouettes. Pay special attention to the exposed outer upper-arm edge and the side beneath the bent arm. |
| T3 troll | Use broad shoulders, thick neck and large forearms; keep the neckline clear of chin and face. Check both MM8 pc23 and pc24; inspect the underside of the bent forearm for gaps and the shoulder contour for abrupt corners. |
| T4 dwarf | Fit stocky proportions and shorter torso/arms; keep collar below the face and account for beard, without making the same armor excessively low-cut on female portraits. Check male and female dwarf examples. Shape the shoulders to their actual slope. |

Use separate geometry for weapon and empty-hand poses where needed. Identical pixel content for the two files is acceptable only if both poses visibly fit and the game still requires both filenames. Do not leave a file missing because its art happens to be identical.

Keep already approved body types byte-identical where possible when repairing a subset.

## 5. Technical registration and positioning

The tested paperdoll canvas is 175 x 378 logical pixels / 350 x 756 physical pixels at 2x. Export native cropped equipment frames at the correct scale, with transparent RGBA backgrounds. Do not export the composite doll or full-canvas armor layers in place of native frames unless the engine specifically requires them.

Record each sprite's physical dimensions, transparency/padding and logical table X/Y. Match the bench and game's equipment-coordinate convention: X and Y in logical pixels; positive position values in the tested equipment table place armor to the right and down. Physical placement at 2x is (2X, 2Y). This is not the same as the sign convention used for character body Y in character_data.txt. Always verify the actual table and bench conventions; do not guess.

Aim to load the armor directly at its intended position without manual movement or scaling. Start from the item's game coordinates and/or appropriate bench starting positions. If the bench starts at a generic reference item's position, distinguish that from the actual item row. Register the art and, where useful, use transparent internal padding so that it loads correctly at the intended X/Y. Avoid excessive padding, crop errors, clipping or geometry distortion. If the art cannot fit with the starting values, correct and record the necessary new X/Y and make the game table agree. Never claim that a manually dragged preview alone validates the exported item.

Both right-hand variants of one body use the same equipment-table X/Y unless the current engine explicitly supports a different scheme. Register their artwork accordingly.

Check every registered image by reinserting it at its declared position and scale. Confirm no unintended double scaling, cropped parts, stray pixels, opaque or colored backgrounds, jagged boundaries or foreground contamination. Preserve clean antialiasing and full transparency outside the art. Retain needed padding in final exports; do not auto-trim after fitting without updating positions.

## 6. Stage C — Equipment Fitting Bench validation

Use the actual online Equipment Fitting Bench before presenting the final set, not just locally constructed previews.

1. Select the correct equipment slot and 2x art scale (or the verified target scale).
2. Turn OFF the character background for all fit tests. Prefer the checkerboard or a plain neutral background, not scenery that hides clipping or exposed skin.
3. Upload the exported, correctly named PNGs as a set. Confirm that the bench recognizes each suffix and displays the actual uploaded file, not its built-in reference or a stale previous portrait. After changing body, portrait, pose or coordinates, allow the rendered art to update; verify the selected portrait/pose, actual filename, pixel dimensions and X/Y in the bench before inspecting the image. Never judge a screenshot of the previous body.
4. Set or verify the intended X/Y; ensure registration is correct without unnecessary manual movement. Test both right-hand positions on every supported body.
5. Cycle through available portraits for each body type, including alternate heads/races/neck shapes. The same body type shares an equipment file and default position; check for portrait-specific exceptions. Inspect both poses for each available relevant portrait. At minimum test a representative of every type plus materially differing variants (for example MM8 pc01 and MM9 PC01; MM8 pc02 and MM9 PC02; both minotaurs and both trolls; male and female dwarfs). The minimum is not equivalent to testing every portrait: report the exact tested subset and any remaining coverage honestly.
6. Visually inspect neck opening, face/chin clearance, shoulder and armhole coverage, side torso coverage, cuff wrapping and shadows, wrist/hand emergence, armor thickness, hem and feet clearance. Look for misplaced sleeves, unnatural gaps, clipped fingers, floating armor, flat cuffs, incorrect shadows and visual discontinuities. Inspect at normal and enlarged size.
7. Check the bench's diagnostics for the item/slot (inside doll area, feet visible, permitted length, reference overlap, etc.). Select the coverage profile that actually matches the intended armor and its sleeves; do not relax the profile merely to conceal a length defect. Treat diagnostics as supporting checks only: a passing score does not establish a visually correct fit. Overlap and height warnings compared to the Full Plate reference can be legitimate for a shorter or differently shaped armor; confirm scale and geometry and report such warnings rather than calling every check a pass.
8. Correct failures and reload/retest the actual revised files, including both poses and dependent portrait variants. Keep approved other body types unchanged.
9. Keep a test matrix: body, portrait, pose, filename, scale, X/Y, background OFF, diagnostics, visual result and any unresolved issues. Distinguish real bench testing, local previews, static checks and actual in-game testing. Never claim unperformed tests.

### Acceptance and delivery

- [ ] Every required body and pose has a separate correctly named, nonempty PNG.
- [ ] No facial obstruction or clipping; collar opening follows the neck.
- [ ] Chest, abdomen, sides, shoulder seams and intended arm areas are covered; waist and hem are snug and coherent.
- [ ] Both arm poses fit; hands emerge naturally from cuffs, without dark overlays, clipped fingers or exposed strips.
- [ ] Approved scale pattern, material, lighting and decorations survive all transformations; no warped texture, sleeve or hem.
- [ ] Position, art scale, alpha, crop and dimensions verified on the actual exported PNGs; background OFF.
- [ ] Bench test matrix records actual portrait/pose coverage, diagnostics and any residual mismatch.
- [ ] Inventory icon, final contact sheet and package validated.

Present a final comparative contact sheet showing T0–T4 in two rows (weapon/empty) at consistent scale against a neutral background, together with a separate native inventory icon. The contact sheet can be a local composite of the exact final exported sprites at their verified positions; distinguish it from a live bench screenshot. If a residual issue is unresolved, disclose it and treat the affected files as provisional, not as a successful fit.

Unless mod packaging has already been authorized, provide an artwork ZIP containing all ten worn PNGs, inventory PNG, and a short fit-notes file with logical X/Y per body, dimensions, proposed item-table row, tested portrait/pose coverage and outstanding issues. Keep that archive distinct from an installable mod ZIP. Show only affected bodies for targeted corrections when appropriate.

## 7. Stage D — Inventory item icon

An armor is incomplete without its inventory item icon. Generate the inventory icon after the design is approved, using the approved worn armor as the primary design reference and the original icon as a reference for scale, general viewing angle and readability.

- Show the armor as a standalone object, not on a character. A front or slight three-quarter angle is appropriate when consistent with the item and its original inventory presentation.
- Preserve the same defining design, materials, colors, plate/trim placement, texture, decoration and lighting as the worn variants. Both openings and sleeves should look physically plausible. Let the lower armor hang naturally.
- No character, limbs, weapons, mannequin, stand, props, floor, cast shadow outside the silhouette, background, UI decoration or text.
- Work at higher resolution if useful, then fit proportionally into the exact native inventory icon frame for the target build. Use transparent padding if necessary rather than stretching the armor.
- Export a transparent RGBA PNG with the exact Pic File stem and extension expected by the game. For example, 7item075.png, not item877.png.
- Verify native dimensions, alpha, silhouette, padding, readability at in-game size, and inventory footprint/draw settings. Do not change inventory footprint or item statistics unless requested. If appropriate, compare the original icon and new icon side by side for approval.
- The standalone icon may show the interior of collar and cuffs as an empty garment, unlike worn PNGs where the actual neck and arms must show through. Verify the icon has no cut-off sleeve, hem, foreground fragments or opaque background. Include it both separately and inside the final artwork/mod archive.

## 8. Stage E — Mod packaging and game test

Once the set and icon are approved (or the user authorizes packaging), produce an installable OpenYAMM ZIP. The default is a named replacement mod for existing equipment, not a new item, unless the user asks for an additional item. Confirm the current engine supports the selected mod format and files. In the trial, format 1 was chosen because it mounts replacement engine assets; format 2 content mods add private names and cannot simply override existing icon files. Verify this against the current build, as modding support evolves.

For a shared engine item in the tested format 1 layout:

```text
<mod_id>/
  mod.yml
  engine/
    icons_x2/
      <stem>.png                    inventory icon
      <stem>v1.png ... <stem>v5a.png worn art
    data_tables/
      complex_item_pictures.txt     corrected table, if full replacement is necessary
```

Example manifest (verify current schema):

```yaml
format: 1
id: kubla_<item_slug>
name: "<Item name> — Remastered"
version: "1.0.0"
author: Kubla
description: "Replacement equipment and inventory art for item <ID>."
```

- Use the exact runtime paths, stems, extensions and case from the current source or pack. Some items are world-local or use cooked assets; do not assume icons_x2 or PNG if the runtime uses another format.
- Only change the requested item's art and required coordinates. Do not alter stats, IDs, item names, other items or unrelated tables. Check per-portrait offsets before changing them.
- Prefer a supported narrowly scoped table patch keyed unambiguously by the actual item ID. Check the table's parser and schema. In the tested format 1 composer the first column is the key; complex_item_pictures.txt uses repeated display row numbers across equipment sections, so a first-column row override can be ambiguous. If no safe partial patch exists, use a copy of the exact current game table with just the intended row's X/Y fields changed. Preserve every other row, section, field, slot setting, header and line structure. Locate using item ID, name and slot, not just the first field. Warn that a whole-table override may conflict with further game updates or other equipment mods. When building a combined equipment mod, merge all approved coordinate changes into its one current table rather than shipping independent conflicting table copies.
- Maintain current inventory sizing and placement unless correction is required and approved. Do not replace base game archives directly.
- Package a single root mod.yml at ZIP top level or inside one mod folder, as supported by the installer. Use a stable unique mod ID and increment the version for subsequent changes (e.g. 1.0.1 for an icon addition). Do not include an enabled.yml that would overwrite the user's existing mod selections. Exclude source images, drafts, bench screenshots, masks and unrelated files from the installable ZIP.
- Verify YAML/schema, file names, archive paths, exact asset count, PNG decode/alpha/dimensions, placement values, expected root and ZIP integrity. Diff all existing sprites and the table against the prior approved version; ensure only intended assets and rows changed. Record the base game version or commit/table source.
- Run the game's mod validation or headless tests where available. Do not promise in-game validity based only on archive validation.
- Deliver the mod ZIP, exact in-game item ID, and short install instructions: install from the Mods screen, enable, restart; follow the current build's method. Give the user a rollback path if needed.
- In-game testing: check that the mod is enabled (Mods screen/log), acquire/equip the item with its verified ID, inspect the inventory icon/footprint, all relevant bodies and portraits, weapon/empty poses, equipment layering and transitions. Test together with relevant existing mods. Record findings; if the game itself is unavailable, state that in-game testing is pending.

## 9. Worked example — Golden Chain Mail (877)

This is the approved first trial, not a generic geometry preset for other items.
Game item ID 877; Pic File stem 7item075; slot Armor. Existing table row first field 29. Inventory icon 7item075.png, 206 x 318 px. Tested shared engine path: engine/icons_x2/.

| Body | Approved 2x worn image dimensions | Logical X/Y |
| --- | --- | --- |
| T0 | 254 × 326 | 35,82 |
| T1 | 152 × 262 | 59,99 |
| T2 | 228 × 356 | 37,103 |
| T3 | 244 × 338 | 35,95 |
| T4 | 192 × 292 | 48,111 |

The approved T2/T3 revisions opened the neckline and adjusted shoulders and padding to load at the bench defaults. Both poses were checked on MM8 pc21/pc22 and pc23/pc24 with the background disabled. Other approved fits were kept unchanged. The two pose files per type could share art for this shorter sleeve design. The standalone icon showed both sleeves and the same gold links, silver abdominal plate and dark riveted metal trim. Runtime filenames use 7item075, not item877. Final trial mod: kubla_golden_chain_mail-1.0.1.zip. Archive and benchmark validation were completed; in-game verification was pending at the time of writing.

## 10. Worked example — Scaled Leather (10090)

Item 10090, MM9, Pic File stem `mm9_item_10090`, Armor slot. The reference was sleeveless; fitted extended sleeves were deliberately added at the user's request. The approved T0 used layered warm orange-brown leather scales, diagonal seams, a narrow rounded neckline and a fitted waist. T1–T4 were adapted without altering the approved T0.

The first heavy geometric warp caused unwanted texture distortion. The better process was to generate body- and pose-specific garments based on the approved T0, then apply controlled local registration and remove the interior collar where needed. Fitting revealed gaps at a minotaur's side and outer arm and the underside of the troll's bent forearm; corrections were reloaded and tested. These are inspection priorities for future armors, not generic coordinates or a required style.

| Body | Export dimensions (2x, both poses) | Logical X/Y | Representative portraits checked across both poses |
| --- | --- | --- | --- |
| T0 | 266 × 224 | 31,73 | MM8 pc01; MM9 PC01 (prior T0 trial) |
| T1 | 244 × 210 | 26,97 | MM8 pc02; MM9 PC02 |
| T2 | 266 × 216 | 22,120 | MM8 pc21; MM8 pc22 |
| T3 | 306 × 218 | 14,98 | MM8 pc23; MM8 pc24 |
| T4 | 258 × 194 | 29,116 | MM7 Dwarf M 1; MM7 Dwarf F 1 |

Inventory icon: 149 × 206 px, `mm9_item_10090.png`. Art delivered as ten worn PNGs plus icon and fit notes. Hip-length bench profile was used to accommodate the extended sleeves; the inside-area, feet-clearance and selected-length checks passed for the new variants. Full Plate reference height/overlap warnings occurred. Some minor underlying clothing edges and shared-fit discrepancies may remain on alternate portraits. Full-roster validation, packaging as an installable mod and in-game testing were not completed in this trial. Do not represent this example as a fully verified in-game fit.

## 11. Reusable chat prompts

### Short project-instructions pointer (optional; paste into the project instructions field)

For all OpenYAMM equipment tasks, read OpenYAMM-armor-creation-and-fitting-instructions.md in the project sources. Resolve the real item ID, Pic File stem, native dimensions and table placement. Develop one design first, get approval, then adapt it to every supported body and pose. Test the actual exported PNGs in Equipment Fitting Bench with the character background OFF. Generate the matching inventory icon and package the approved assets and corrected offsets into a validated OpenYAMM mod ZIP. Follow the full workflow and report actual test coverage, unresolved issues and any game-version compatibility concerns.

### A. Full armor task (normally only the item ID and name need changing)

- Item name: [name]
- In-game item ID: [number]
- Slot: [infer or specify]
- Source references: [use project sources and current game references]
- Additional requirements: [optional]

Follow OpenYAMM-armor-creation-and-fitting-instructions.md. Verify the item's original asset references, exact game filename stem, native dimensions, equipment slot and placement row. Create the first T0 fit (unless specified otherwise) as new, higher-detail artwork that takes its design, materials and lighting cues from the source item and its particular game's visual style. Avoid generic redesign. Ensure the collar wraps the neck without covering the face, shoulders, sides, armpits and intended arm areas are fully covered, chest and waist are snug without excess looseness, and curved cuffs wrap the arms naturally. Fit longer sleeves independently for each pose when required. Realistic material thickness is allowed; do not conceal skin or hand gaps through arbitrary scaling. Test both right-hand poses in the Equipment Fitting Bench with the character background OFF and validate the exported positioning before showing the comparison. Show the original and new art side by side and both fitted poses. Wait for approval before adapting to the remaining types.

### B. Adapt approved design

Use the latest approved [item name, ID, sprite/version] without redesigning it. Produce all supported body/pose variants, including anatomically distinct adaptations for women, minotaurs, trolls and dwarfs. Keep the two pose variants visually consistent apart from the moving sleeve, and preserve the already-approved original fit. Regenerate pose/body-specific art if warping would distort textures, seams, collar or cuffs. Use transparent native PNGs, exact game filenames and verified logical offsets; fit at the intended positions without requiring manual adjustment. Test every relevant body/portrait/pose using the actual Equipment Fitting Bench with the background OFF, checking visual geometry as well as diagnostics. Show both poses for each body and report exact tested portraits, diagnostics and any limitations. Preserve already approved fits. Generate a matching transparent inventory icon in the game's original native frame and exact filename; show it for approval. Return the artwork ZIP with ten sprites, icon and fit notes, and package as a mod only once approved or authorized.

### C. Targeted correction

- Item: [name, ID]
- Affected body/pose or icon: [specify]
- Issue: [describe]

Keep the approved design and unaffected files unchanged. Correct only the indicated issue. Test all affected poses and relevant portraits in the actual bench with the background OFF. Verify the final files, X/Y and scale. Show the affected before/after comparison. State any necessary changes to coordinates and preserve other bodies.

### D. Package approved equipment

Package approved [name, ID/version] as an installable OpenYAMM replacement mod ZIP. Include every supported worn sprite and the matching inventory icon under the exact runtime names and paths, plus a valid manifest and only necessary coordinate-table changes for the intended build. Use a compatible current mod format; preserve other items and existing mod selections. Validate the archive, PNGs, manifest, offsets and unchanged prior art. Increment the version if updating an existing mod. Provide the ZIP, item ID, short installation steps and any conflicts or untested in-game behavior. Do not claim in-game testing unless actually performed.
