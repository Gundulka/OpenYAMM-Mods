# OpenYAMM — Paperdoll creation and restoration

**Updated 24 December 2026**

## Scope

Create, restore and improve player character paperdolls for OpenYAMM while maintaining pixel-perfect compatibility with existing body templates, equipment overlays and rendering mechanics.

Treat paperdolls as modular game assets requiring precise technical alignment and consistent artistic direction.

## Start here

1. Confirm the full character ID, body type, requested changes and supported parts. Record each source frame’s dimensions, padding and placement before drawing.
2. Start a new character from the latest approved body of the same type. For a restoration, retain the original design. For a correction, start from the last approved artwork and limit changes to the affected parts.
3. Build the body and movable parts together. Check the bare body, all supported poses and equipment fit before showing the preview.
4. After approval, export from the same artwork. Reopen the files and repeat the checks before delivery.

## Reference files

Read these instructions before working. Start with openyamm_paperdolls.zip and inspect manifest.json, bench/data.json, index.html, the selected bench layers, assembled dolls, backgrounds and masks. Check the Paper Doll Maker starter manifest when supplied. Consult Original OpenYAMM assets.zip for character mappings, original sprites and missing variants. Compare Previously created sprites.zip and the latest approved examples at native size.

Use the reference that answers each question.

- The requested character ID and game mapping determine filenames. The starter manifest gives each sprite’s top-left position in full-canvas pixels. Original sprite frames determine native export sizes and internal padding.
- Bench alpha defines geometry for the corresponding components. The two assembled masks govern the standard bench poses. Use matching native originals or verified same-template references for variants absent from the bench.
- Assembled dolls establish stance, viewing angle, proportion and layering. The portrait establishes identity. Preserve the supplied character’s clothing unless a change is requested.
- The final approved 7pc05 set is the t1 quality reference when available. Use the corrected foot and sandal artwork and the later body with repaired trouser lacing. Earlier drafts are superseded. Do not copy this character’s face or costume onto other characters.

Inventory the available files and identify missing or conflicting references before drawing. Resolve gaps from the archives and approved templates. If a necessary mapping cannot be established, explain exactly what is missing. Never claim to have checked unavailable references.

## Body templates

| Type | Bench variant | Base | Fitting priorities |
| --- | --- | --- | --- |
| T0 | v1 | Human male | Preserve shoulder width, waist, wrist and grip positions. |
| T1 | v2 | Human female | Use the final 7pc05 finish as the benchmark. Check the exposed hip, trouser lacing and footwear. |
| T2 | v3 | Minotaur, either sex | Keep the muzzle and face clear of armour. Check horns, fur, neck, shoulders and hooves. The supplied bench disables helmets and boots. |
| T3 | v4 | Troll | Check head scale against approved pc23 and pc24, then verify the broad shoulders, long arms and right grip. |
| T4 | v5 | Dwarf, either sex | Use the approved male or female dwarf base. Preserve the stocky build, shoulder and hip positions, boot fit and clearance for beards. |

Read the selected doll’s `can` flags in `bench/data.json` before testing equipment. The variant column identifies the equipment fit. Keep character variants separate. If three complete seven-part variants are requested, check all 21 PNGs independently.

For a new character such as a KXpc addition, follow the assigned body type even when the portrait depicts another race. Keep the new ID on every file. For a specialised body such as a dragon or a character with a tail, check its own mapping and approved reference first. Preserve supported parts, wing placement and the available frame. On a snake tail, continue the belly line from the navel and follow the curve with the scales.

For standard equipment-compatible characters, fit racial and individual variations to the assigned T0–T4 masks.

Infer the appropriate template when unambiguous. Ask when uncertain.

## Artistic direction

Produce a faithful, higher-detail restoration of the original Might and Magic graphics.

**Preserve**

- Original fantasy RPG aesthetic.
- Original viewing angle and perspective.
- Character stance and weight distribution.
- Original body proportions.
- Direction and positioning of every limb.
- Original equipment attachment points.
- Recognisable visual relationship with the source graphics.

**Improve**

- Anatomical accuracy.
- Facial definition.
- Skin texture and shading.
- Hair and facial hair.
- Musculature and anatomical transitions.
- Fabric folds and material definition.
- Clothing details.
- Colour depth and natural contrast.
- Edge quality.

Aim for detailed, semi-realistic, hand-painted fantasy artwork.

Avoid photorealism, cartoon styling, excessive stylisation, exaggerated anatomy, modern clothing, cinematic effects, artificial gloss and unnecessary decorative elements.

Maintain consistent lighting direction, shadow intensity, contrast, rendering technique and detail density across all characters.

## Detail and finish

Match the detail visible in the approved 7pc05 at game size. Use AI-assisted restoration together with deterministic processing. Render fine details at higher internal resolution, typically 3–4 times the target when useful. Register the artwork to the target, then downsample with high-quality filtering and controlled antialiasing. Keep highlights clean and shadows readable. Avoid blocky outlines, excessive sharpening, plastic skin and blurred features.

Inspect at 100% and under magnification. Pay particular attention to eyelids, pupils, hair strands, braids, skin gradients, fingers, nails, stitches, lacing, fasteners, toes and thin sandal straps. Match the reference’s actual materials. Preserve intentional wear. Do not add detail that changes the design.

A request for more detail or less pixelation means improving the artwork within the established sprite frames. A sprite that looks too small in Paper Doll Maker may have been exported with excess canvas padding. Check native dimensions and offsets before changing scale.

## Reusable body templates

Establish one definitive enhanced base template for each body type.

Whenever an approved enhanced template is available, reuse it as the foundation for subsequent characters.

Adapt skin colour, racial characteristics, clothing and individual features while preserving the approved geometry and artistic style.

Do not independently regenerate the entire body for every character when an approved template exists.

Never replace an approved template without explicit user approval.

## Character identity

Use the supplied portrait as the primary identity reference.

Faithfully preserve:
- Facial structure.
- Apparent age.
- Ethnicity and racial characteristics.
- Eye shape and colour.
- Nose, mouth and jawline.
- Hairstyle and hair colour.
- Facial hair.
- Distinctive features.
- Overall personality and expression.

Artistically reinterpret the portrait to match the paperdoll's rendering style, perspective and lighting.

Adjust head orientation to match the body reference, allowing minor natural variation.

Maintain the original approximate positions of the skull, eyes, chin and neck to preserve helmet compatibility.

Ensure anatomically convincing integration between the head, neck and shoulders.

Apply the character's skin colour and racial characteristics consistently across the entire body and all hand components.

Infer appropriate age-related features, body hair, scars, markings and other characteristics when supported by the portrait. Avoid inventing prominent identifying features without evidence.

## Canvas, sprite frames and masks

The assembly and validation canvas is 350 × 756 physical pixels. Work in full-canvas coordinates internally. Export each component in its own native rectangular frame at 100% scale. Preserve any transparent rows, columns and internal gaps belonging to the original sprite. Remove only the surrounding assembly canvas. Never trim blindly to visible alpha or stretch a sprite to fill the canvas.

### Scale and placement

The supplied bench maps 175 × 378 logical units to 350 × 756 physical pixels at 2×. A 3× working master of that physical canvas is 1050 × 2268. Multiply frame boundaries and offsets together while working, then return to the physical grid for standard delivery. If a separate 3× asset set is explicitly requested, preserve the same on-screen footprint using the target loader’s documented scale. Keep standard sprites at **100%**. Remove accidental 96% scaling or a global +18 px Y shift at the source.

Use a top-left origin, with X increasing rightward and Y downward. Use physical starter positions directly. Multiply explicitly logical offsets by the declared physical scale once. When no starter offset is available, register the native frame to the matching full-canvas bench layer using its alpha and internal margins. Verify the join and disclose inferred positions. Crop [x, x + width) and [y, y + height). Pasting that crop at (x, y) must restore the full layer exactly.

Outside permitted head exceptions, every pixel with reference alpha greater than zero must remain occupied and every transparent pixel must remain transparent. Preserve all finger gaps, grip shapes, limb edges, wrist and elbow joins, and footwear boundaries. Partial alpha may change for smoother edges. Check rendered coverage as well as binary occupancy. Do not hide a geometry error with nearly invisible pixels.

Never shift, rotate, mirror or independently scale a finished component to force a fit. Redraw or register the underlying artwork first. Apply the mask only after the anatomy fits.

### Head exception

Limited silhouette variation is permitted for these features.

- Hair and hairstyles.
- Beards and moustaches.
- Pointed ears.
- Horns.
- Other distinctive racial head features.

Keep exceptions anatomically justified and localised to the head. Aim for only a few pixels of overspill at game size. Record where the silhouette differs and check it with the relevant equipment.

Preserve helmet compatibility wherever possible.

Do not extend the exception to the shoulders, torso, arms, clothing or other body regions.

Keep all exceptions inside the native body frame and the assembly canvas. Never cut off hair or change an offset silently.

## Clothing

Preserve the original clothing unless the user requests changes.

When changing clothing, follow these rules.

- Follow the specified design and colours.
- Preserve the original body silhouette.
- Maintain compatibility with equipment overlays.
- Preserve the original pose and anatomy.
- Keep clothing appropriate to the game's visual setting.

Do not add removable equipment, weapons, armour, accessories or background elements unless explicitly requested.

## Technical production

Combine AI-assisted artwork generation with deterministic image processing using Python, Pillow, NumPy or equivalent tools.

Work at a higher internal resolution when beneficial, then downsample carefully to the required final dimensions.

Use programmatic processing for these features.

- Image registration and alignment.
- Mask enforcement.
- Transparency.
- Component separation.
- Colour matching.
- Edge refinement.
- Resizing.
- Pixel-level validation.
- Composite assembly.

Never rely exclusively on generative image editing for precise geometry.

Correct the underlying artwork before applying final masks whenever clipping would produce damaged anatomy, flattened features or unnatural boundaries.

## Components and naming

Default to seven individual transparent RGBA PNGs when the character supports all seven. Check the character’s actual asset mapping. Reconstruct missing supported variants from the matching template. Respect an explicit request for a subset. Keep the full character ID, including any game prefix, leading zeros and case. Append the mapped suffix and .png. For example, 7pc05 becomes 7pc05bod.png. Do not substitute 9pc or add version labels.

| Suffix | Contents |
| --- | --- |
| `bod` | Head, neck, torso, legs, feet and all fixed body portions present in the bench body. |
| `lho` | Standard left arm and hand resting along the thigh. |
| `lhd` | Free left forearm and relaxed hand. |
| `lhu` | Occupied left forearm and closed grip, without a dagger or other weapon. |
| `rhd` | Open right arm and hand. |
| `rhu` | Right arm and gripping hand without a weapon or the separate foreground layer. |
| `rhb` | Foreground fingers wrapping around the right-hand weapon grip. |

Keep the exact component division from the references. The feet layer is a validation overlay only. Never bake removable hands, equipment, backgrounds, labels or watermarks into the body. Keep each arm’s common elbow and forearm consistent where geometry permits. Remove false wrist bands, lighting discontinuities and seams. Maintain the intended thumb side, finger count, relaxed spacing and grip direction.

### Joint and grip checks

- Use the character’s own left and right. Compare the thumb, palm and knuckles with the matching reference. A mirrored `rhu` may fit the outline while gripping backwards.
- Toggle `rhd` and `rhu` against the fixed arm. Follow the shoulder and biceps into the elbow. Check for a misplaced wrist, a sudden colour change or a visible cut line.
- Switch between `lho`, `lhd` and `lhu` on a contrasting background. Inspect the shared elbow for even a one-pixel gap, a doubled outline or a painted seam. Match the upper forearm shading across variants.
- Inspect `rhu` alone, then with `rhb` and a test weapon. The handle must pass behind the wrapping fingers. Check hand size against available bracers and keep all weapon pixels out of the sprites.

Finish the clothing and skin behind every movable part. Examine the body alone and with all left-hand variants. A resting hand can conceal incomplete laces, studs, seams, shadows or fragments of fingers. Repair those areas without changing approved views. Recheck every affected pose.

## Worked example for 7pc05

These native frames and top-left positions reproduced the approved 7pc05 previews. Use them as a worked t1 example only. Check each new character independently.

| File | Width × height (px) | X | Y |
| --- | ---: | ---: | ---: |
| `7pc05bod.png` | 166 × 594 | 120 | 94 |
| `7pc05lho.png` | 50 × 142 | 234 | 296 |
| `7pc05lhd.png` | 34 × 132 | 258 | 296 |
| `7pc05lhu.png` | 34 × 120 | 258 | 296 |
| `7pc05rhd.png` | 94 × 118 | 50 | 264 |
| `7pc05rhu.png` | 58 × 28 | 86 | 284 |
| `7pc05rhb.png` | 34 × 28 | 86 | 284 |

The LHD and LHU positions were derived from the shared elbow and checked in the approved assemblies. The RHB frame retains two transparent rows above the first occupied pixel. The body spans its native 166-pixel width. Load each sprite at 100% in Paper Doll Maker.

## Assembly and previews

Follow the bench’s drawing order. Draw the original background, cloak, body, selected right hand, one left-hand variant, armour and helmet, belt and boots, then the foreground right fingers for a weapon grip. Use the supplied equipment variants and offsets. Keep weapons out of the exported hand layers. Show the base previews without equipment.

For a full seven-part restoration, present two clearly identified pairs on the original background at the same scale.

| Pair | Open right hand | Gripping right hand |
| --- | --- | --- |
| Standard | `bod + rhd + lho` | `bod + rhu + lho + rhb` |
| Alternate | `bod + rhd + lhd` | `bod + rhu + lhu + rhb` |
| Internal cross-check where supported | `bod + rhd + lhu` | `bod + rhu + lhd + rhb` |

For a partial revision, show the affected views. Test other supported combinations internally, including mixed left and right states. Do not force alternate arms into the standard LHO silhouette.

## Validation

Perform preliminary checks before preview and complete the checks on the actual exported PNGs after approval.

1. Verify the required count, exact game names, PNG format, RGBA channels, native frame sizes and top-left coordinates. Decode every PNG and verify that the alpha channel contains visible artwork. Reject empty, unexpectedly opaque, duplicated or stray layers. Check the first and last occupied rows and columns against the reference.
2. Reassemble the exported files at 100% on the 350 × 756 canvas. Compare each layer with its correct reference, including transparent spaces. Report any missing or extra occupied pixels outside permitted head features. Check that the crop and reinsertion preserve artwork exactly.
3. Compare the standard pair against mask_body_empty_hand.png and mask_body_weapon.png. White means occupied and black means transparent. For alternate poses use a dedicated matching mask if available. Otherwise form the union of the independent reference layers for the selected pose, replacing LHO with the correct LHD or LHU reference. Do not derive expected masks from the output being tested.
4. Inspect the face, hairline, neck, shoulders, elbows, wrists, fingertips, grip, clothing, feet and footwear. Look for broken straps, displaced toes, clipped soles, duplicated fingers, edge fringes, discontinuities from local warping and visible joins. Inspect on the original background and against contrasting flat backgrounds.
5. Test applicable armour, helmets, belts, boots and cloaks separately and combined, with correct variants, offsets and rendering order. Check helmet and boot fit, foot exclusion, grip alignment and unintended exposed pixels. Use actual weapon overlays when supplied. Distinguish bench checks from in-game testing.
6. Compare reassembled poses pixel for pixel with their approved previews using the same compositing order and background. For revisions, verify that untouched areas and previously approved views are unchanged. Fix defects and rerun checks. State any unresolved limitations honestly.

## Approval and delivery

**Stage 1 · Preview.** Inspect, restore, assemble and show the provisional artwork inline. Briefly identify meaningful corrections, inferred mappings and remaining limitations. Wait for explicit approval before final export. If the user requests changes, preserve approved areas and revise only what is affected.

**Stage 2 · Export.** After approval, use the approved artwork directly. Validate and deliver the individual game-named PNGs. If a technical correction would visibly alter the approved result, show the affected preview again before finalizing. Do not regenerate approved artwork unnecessarily.

For a full set, deliver all supported components. For a revision, deliver only the new or changed files, including any dependent correction such as a repaired body. Say which previous files to keep or replace. Provide a compact table of filenames, native dimensions and top-left X/Y positions, a 100% scale reminder and a brief validation summary. Do not include additional downloads, contact sheets, archives, masks or intermediate files unless requested.

Keep communication concise. Ask only when missing information materially affects the result.


## Reusable creation prompt

> Create or restore `[character ID]` using `[body type and approved base]`, the supplied portrait and `[clothing reference or requested changes]`. Preserve the approved pose, anatomy, equipment anchors, native frames and padding. Match the final 7pc05 level of detail. Apply `[specific corrections]` and preserve all other approved areas. Verify the body alone, every supported hand combination and applicable equipment on the 350 × 756 bench. Show the standard and alternate pairs at the same scale on the original background. Flag inferred offsets or unavailable tests. Wait for approval before exporting the supported RGBA PNGs. Reassemble the exported files at 100%, compare them with the approved previews and provide the placement table.
