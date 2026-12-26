# OpenYAMM Portrait Generation — Workflow and Prompt

**Revision 4 — 24 December 2026**

This document is the authoritative workflow for creating original OpenYAMM-compatible portrait sets. It supersedes earlier portrait prompts, including earlier rules using KXpc04 as the facial-scale benchmark.

Transform the attached character reference into an original, animated portrait set compatible with OpenYAMM, following the specifications at:
https://oyeditor.jasicek.net/paperdoll/#portraits

## 1. Artistic Direction

- Use an original early-2000s pre-rendered 3D fantasy RPG aesthetic, taking style and technical framing cues from the project’s approved references and templates.
- Aim for a polished remastered appearance with improved detail, textures, shading and anatomical quality; preserve the approved project aesthetic without reproducing unrelated existing game artwork.
- Maintain a recognisable pre-rendered 3D appearance rather than a modern digital painting or photographic style.
- Use realistic anatomy, sculptural facial shading, natural skin textures and clearly defined materials.
- Maintain consistent lighting across all characters and animation frames, independently of the source image's lighting.
- Avoid excessive skin smoothing, exaggerated details, modern cinematic effects and cartoon stylisation.

## 2. Character Identity

- Preserve the most defining characteristics of the supplied reference, including facial structure, apparent age, skin tone, hairstyle, race and distinctive features.
- Allow artistic flexibility when adapting clothing, hairstyles and accessories to the fantasy setting, provided the character remains recognisable.
- Prioritise the supplied character reference over any corresponding paperdoll when differences arise.

## 3. Neutral Portrait — Frame 01

- Initially generate only frame 01.
- Strictly follow the corresponding neutral reference template for head orientation, expression, perspective, scale and composition.
- Ensure all important facial features fit within the elliptical in-game portrait display.
### KXpc03 facial landmark and scale standard

**KXpc03-01 is the primary neutral framing benchmark**, superseding KXpc04. Measure the actual face on the 118 × 158 px canvas (origin top-left, X rightwards, Y downwards), not the external silhouette of hair, helmet, horns, ears or beard.

| Landmark | Approximate native-pixel target | Relative canvas height / width |
|---|---:|---:|
| Facial sagittal midline | X = 59–60 | 50% width |
| Anatomical hairline / upper forehead, when visible | Y = 24–30 | 15–19% height |
| Eyebrow center / arch | Y = 55–59 (nominal 56) | 35% height |
| Eye centers | Y = 68–72 (nominal 70) | 44% height |
| Eye centers, left / right | X ≈ 36–38 / 83–85 | — |
| Prominent cheekbones | Y = 82–89 (nominal 85) | 54% height |
| Nose tip | Y = 88–91 | 56–58% height |
| Nasal base | Y = 94–97 (nominal 95) | 60% height |
| Actual lip seam / mouth opening | Y = 110–112 (nominal 111) | 70% height |
| Anatomical chin (not beard tip) | Y = 138–143 | 87–91% height |
| Facial width across cheeks | 85–90 px (X ≈ 15–104) | 72–76% width |
| Anatomical hairline-to-chin height | 110–120 px | 70–76% height |
| Brow-to-lip distance | ≈ 55 px | — |
| Eye-to-lip distance | ≈ 41 px | — |
| Interocular distance | ≈ 46–48 px | — |

These are measured, approximate targets, not a rigid facial mold. Respect individual, racial and age-related differences; document any meaningful exception.

- Overlay KXpc03 and the new neutral portrait with horizontal guides through brows, eye centers, cheekbones, nose base, lips and anatomical chin, plus the vertical midline. Start with proportional scaling and translation about the lip seam. Match actual face size and all visible landmark levels rather than lips alone; the goal is that the eyes, brow, cheeks and lips read as a coherent lineup. Use the specified ranges as targets, not a rigid requirement to erase racial, age, or individual anatomical differences. Aim for about ±3 px on frontal landmark heights when anatomy allows; record meaningful exceptions. If a modest landmark correction is specifically requested, use constrained local adjustment instead of globally stretching the face; check eye shape and identity carefully.
- Face size takes priority over keeping the entire helmet, hairstyle, horns or beard inside the frame. Natural cropping at the canvas top/sides is allowed, and for bearded characters the beard may obscure the chin and neck. Do not zoom out just to fit those accessories or use their tips as facial scale references. Preserve the recognizable accessory design and reveal the helmet crown/horns naturally in lowered poses (especially 35–36). Keep a short visible neck when the character's anatomy and accessories permit.
- Review all neutral portraits together at 100% game size against KXpc03’s landmark guides. Preserve each approved facial structure, skin tone, apparent age, expression, hair and accessories. Do not introduce extra wrinkles, change identity or skin color during simple framing corrections. Keep skin shading natural and appropriately varied.
- FACIAL CENTERING: For an ordinary frontal portrait, align the facial sagittal midline (nose bridge, philtrum and midpoint of the lips) with the actual canvas center, x ≈ 59 px at 118 px width. Measure the face, not the bounding box of the hair, ears, horns, beard or helmet. Asymmetrical hair/accessories may naturally occupy more space on one side. Check frontal alignment visually against a vertical guide; avoid a systematic rightward or leftward offset. Use a small horizontal translation if needed (the recent KXpc03 and KXpc06 sets required a 3 px left adjustment; this is a correction example, not a universal preset).
- Scale and frame the actual face, not the outer hairstyle, helmet or beard. Preserve the approved helmet design, horns, ear shape, earrings, headbands, gems, and other features. Use proportionate scaling and controlled cropping, never arbitrary horizontal or vertical stretching. Check the chin-to-neck transition wherever visible.
- Review frame 01 at 118 × 158 px as well as alongside the approved KXpc03 facial landmark benchmark. Confirm facial scale, horizontal centering, brow, eye, cheekbone, nose, lip and anatomical chin guides before presenting the neutral frame for approval.
- Wait for my explicit approval before proceeding.
- Once approved, establish frame 01 as the definitive visual reference for the entire animation set. Preserve its exact pixels in the final set unless I explicitly request a correction that applies to frame 01 (for example, global centering or tone/quality matching).

## 4. Animation Frames 02–56

Generate the remaining 55 frames in small batches, allowing for review and corrections between batches.

For each frame:

- Strictly follow the corresponding numbered reference template, including facial expression, mouth shape, gaze, eyelid position, head rotation and perspective.
- Treat each frame as a different rendering of the same underlying 3D character model.
- Always use the approved frame 01 as the primary identity reference.
- Maintain consistent facial anatomy, proportions, hairstyle, clothing, accessories, colours, textures and lighting.
- Preserve asymmetrical features correctly during head rotations. Do not achieve rotations by simply mirroring images.
- Avoid unintended movement of facial landmarks, changes in head size or inconsistencies in the character's appearance.
- Use the approved neutral facial scale and full landmark map (especially lip seam, eyes, brows and cheeks) as the reference anchor for ordinary frontal frames. Retain the intended movement of mouth, chin, gaze and head for expressions, rotations, injury, upward/downward tilts and ducking; do not force the moving lips onto the neutral guide or recenter the ducking frames. Apply the same approved neutral scale, coloration and proportions consistently to all 55 animation frames. Preserve visible neck and the approved hair/helmet/beard/horn design wherever the pose permits. Check the original numbered expression references and the entire set for transitions; never substitute duplicate neutral frames for real expressions.
- Keep the same facial midline framing across ordinary frontal frames. Measure the nose bridge, philtrum and midpoint of the mouth against the x = 59 px guide, and use the relative amount of the two visible ears as a secondary visual clue (not the sole measurement).
- Correct a systematic offset with one consistent translation per affected batch or frame group; use a single set-wide translation only when the offset is truly set-wide. Different generated batches can drift in opposite directions. Typically a 1–3 px correction suffices; measure rather than apply a preset. Include frame 01 only if explicitly authorized.
- For a centered frontal face, compare the actual midline and bilateral facial features; do not center the outer hair silhouette or force both ears to be the same size. Intentional head turns, tilts, injuries and ducking must retain their intended asymmetry and vertical motion. For those frames, use the batch’s registration correction, not an independent recentring of the face.
- When possible, adjust the crop window in the original high-resolution source rather than shifting an already cropped 118 × 158 frame. This prevents a transparent strip at one side, accidental clipping of an ear or profile, and repeated interpolation. Check that the nose and chin remain within the display and the neck is natural.
- Frame 12 (petrification): preserve the same actual head and facial scale, centering, neck length and lip level as the corresponding neutral portrait. Apply the gray stone material and template-specific expression without enlarging the portrait. Do not zoom the stone face relative to the other frames or change the character’s facial identity. If it is too large, register an intact source with proportional scaling and translation. Do not shrink an already clipped portrait into a padded box, which can create a visible horizontal cut through the hair.
- Match the approved neutral face scale, full facial landmark positions, skin tone and detail level across every batch (including frames 46–56). Compare ordinary frontal frames against frame 01 at native resolution. Avoid a distinctly sharper/darker first frame, changing jaw width or face length, squashed late frames, or abrupt jumps in texture and contrast between batches. Correct the mismatched frames rather than changing the approved identity unless asked.
- Frame 17 (looking upward) must show a natural upward eye movement, with iris/pupil position and sclera following the corresponding reference. Do NOT substitute glowing white eyes or emit light just because the eyes roll upward. Naturally luminous/pupil-less eyes may retain their established character-specific appearance; magical effects are used only when called for by the numbered template or the approved design. Preserve head orientation separately from eye direction.
- For frames 35–36, follow the progressively lower ducking poses and maintain the original head scale; frame 35 shows the lowered upper face/eyes and frame 36 shows only the upper hair/head or helmet/horns near the bottom, as specified by the reference. Do not shrink the entire head or center these frames vertically. Keep the area above the head genuinely transparent.
- Keep anatomical changes within the expression itself: believable jaw opening, lip shapes, eyelids, cheek motion and neck articulation. Use the approved proportions, visible neck, skin tone, hair, facial hair and accessories consistently. Preserve the defined status-effect colour changes only in their intended frames.
### Batch generation and precise sprite extraction

- Use the approved frame 01 as the identity reference for every batch, and supply corresponding numbered pose/expression references separately. The pose reference establishes expression/gaze/orientation only; it must not overwrite character identity.
- Recommended batch layout: seven groups of eight cells, frames 01–08, 09–16, 17–24, 25–32, 33–40, 41–48 and 49–56. If 01 is rendered again for context, discard that render and keep the approved original frame 01. Smaller batches or individual frames are appropriate when necessary. Do not increase batch size at the expense of consistency.
- A 4-column × 2-row equal-cell sheet is convenient. Each cell has the same 118:158 aspect ratio; the overall sheet ratio is 472:316 (approximately 1.494:1). Use row-major ordering without decorative labels, gridlines, or extraneous padding. Tell the generator the exact ordered frame-to-cell mapping; never assume that visual similarity identifies the correct frame.
- Inspect actual sheet dimensions and cell boundaries before extraction. A generator may produce a different aspect ratio or a 3:1 sheet despite a 4 × 2 prompt. Do not stretch such a sheet to 472 × 316; that would distort all faces. Crop individual cells at native resolution, preserve aspect ratio, and independently register them to the approved face scale. If the underlying render itself is distorted, regenerate the problematic cells rather than stretch them back.
- Keep unmodified source sheets and the approved 01 master until final checks are complete. Extract using exact integer cell boundaries (e.g. floor(i × W / columns) and floor(j × H / rows)), with no bleed from adjoining cells. If actual layout differs, manually inspect and resolve cell boundaries.
- First compare each batch’s neutral or near-neutral frontal frames against 01. Measure eye-to-lip distance, brow height, chin and face width; estimates of 10–20% zoom corrections may be necessary if generated sheets are too loosely framed. Determine the actual correction from landmarks, not a global preset. Apply proportional scale and translation from the high-resolution crop, anchor about the lip seam, and preserve expressions, intentional head turns and ducking.
- Where the generator has added too much neck or collar, correct the crop so actual face size and lip position match 01; do not independently stretch the face. Avoid a sudden visual jump when advancing between batches.
- Inspect all individually extracted images, not merely the intermediate sheet. Check for remnants of an adjacent cell, off-center face, excessive crop, artificial background, wrong expression, altered neck, and color or facial-detail drift.
- Preserve all valid, approved images when correcting a subset. Regenerate only a failed frame or batch when feasible; repeat registration and alpha validation after any replacement.
- Ensure smooth and believable transitions between frames.
- Correct individual problematic frames without unnecessarily regenerating approved frames.

## 5. Technical Specifications

- Frame dimensions: exactly 118 × 158 px.
- Format: individual losslessly saved RGBA PNG files with a real alpha channel and transparent backgrounds. Do not use a visible checkerboard, a solid background, or a flattened RGB export.
- Total frames: 56.
- Naming convention: 9pcXX-01.png through 9pcXX-56.png, replacing the prefix with the assigned character identifier.
- Work toward the intended output resolution. High-resolution source generation and proportional downsampling are useful for precise registration and clean edges; maintain source masters during production, but do not include them in the final ZIP. Avoid successive lossy re-resizes.
- Preserve clean, naturally antialiased edges. Eliminate faint alpha residue, stray pixels, halos and accidental neighboring sprite fragments without damaging the foreground. Preserve fully or substantially opaque foreground pixels and transparency outside the silhouette.
### Transparency safety and matte removal

- A real alpha channel is necessary but not sufficient. A generated sheet may contain a white or gray matte, a painted checkerboard, or background pixels with alpha 180–250, even if its file format is RGBA and its preview claims transparency. Verify the empty background numerically and visually on both light and dark contrasting backgrounds.
- Prefer true transparency from the image generator. If an opaque or partially opaque background has been baked in, use a controlled silhouette-aware matte cleanup or regenerate the affected frame/batch. Preserve the foreground and antialiased edge; do not globally color-key skin, eyes, beard, jewelry, or gray stone material.
- Keep an untouched source and inspect alpha before and after cleanup. Limit background removal to exterior-connected regions and verified background pockets; inspect curls, ear rims, under the chin and around the collar. An operation that globally keys pale pixels can make invisible holes in the nose, sclera, hair highlights or skin. Do not rely on an alpha cleanup that accidentally erases the entire foreground.
- Remove any low-alpha haze, halo, stray pixel or neighboring-cell remnant in the transparent area. Preserve natural soft edges and foreground opacity; do not use heavy erosion or thresholding that produces jagged contours or removes fine curls. For gray petrification frames, be particularly careful not to remove legitimate stone highlights.
- Check every saved RGBA file for nonzero visible foreground, substantial opaque pixels and truly transparent empty space. Repeat visual inspection after each cleanup, especially on frames 35–36, which intentionally have a small visible area. Restore from the original if a processing mistake affects the image; no invisible or defective frames are acceptable.
- Do not include decorative borders, backgrounds, HUD elements or unrelated visual effects.
- Death and eradication graphics are shared game assets and are not part of this portrait set.

## 6. Quality Control

Before final delivery, verify:

- Consistency of character identity across all 56 frames.
- Accuracy of expressions and orientations against the numbered reference templates.
- Stability of facial landmarks, proportions and positioning.
- Consistency of lighting, colours and materials.
- Animation continuity and readability at the actual in-game scale.
- Correct dimensions, transparency, filenames and frame count.
- Use a contact sheet of all individual PNGs at 100% native size on a neutral contrasting background, with frame numbers and horizontal/vertical landmarks for the frontal poses. Compare frame 01 with representative near-neutral frames from every batch (e.g. 16, 21, 27, 32, 40 and 52) and frame 12. Check the visibility of both ears together with the facial midline, and review the contact sheet at equal scale on dark and light backgrounds. Examine visible portraits, not just filenames or intermediate art. Check individual frames at higher zoom when an edge, expression or neck appears suspect.
- Verify every PNG programmatically: readable/decodable PNG; exactly 118 × 158 px; a valid alpha channel; at least some genuinely visible foreground pixels (alpha > 0) and substantial foreground coverage appropriate to its pose. A fully transparent PNG is an immediate failure even if its RGB channels contain an image. Confirm meaningful high-opacity pixels (e.g. maximum alpha ≥ 128 on an 8-bit scale) and that visible-pixel coverage is plausible for the reference. Do not apply a full-head area threshold to frame 36; ducking is intentionally mostly transparent. Check that ordinary backgrounds, visible corners and the empty areas above ducking heads have zero alpha, where applicable, while antialiased silhouette edges are retained.
- Compare approved neutral frame 01 against the exported frame 01 (prefer byte-for-byte equality if no authorized correction). Check each filename and verify the images are distinct by pixel hash where the animation calls for distinct frames; do not substitute duplicate neutral frames.
- After packaging, perform a ZIP integrity test, extract the actual final archive into a fresh directory, and repeat the count, naming, dimension, decodability, alpha-channel and visible-foreground tests on ALL 56 files. Build a final visual contact sheet from the extracted archive and inspect it. Do not rely on pre-ZIP files or previews. Reject, fix and recheck any missing, corrupted or invisible frame before delivery.

Use the OpenYAMM portrait editor to preview and validate animations whenever possible. Do not claim successful validation unless it has actually been performed.

## 7. Final Delivery

Once the neutral frame is approved and the remaining animation frames are generated and reviewed (and any requested corrections completed), package the 56 individual PNG files into a single ZIP archive. Keep the individual filenames exactly as required (e.g. KXpc06-01.png through KXpc06-56.png), with no extra nesting or unrelated files. Do not include reference images, intermediate generations, spritesheets or preview files inside the ZIP. A separate numbered contact sheet is useful for review; deliver it separately when useful or requested.

Deliver the ZIP only after the post-extraction quality checks in section 6 pass. State what was actually verified and distinguish visual/file verification from an in-game animation test. If the editor was not used, say that in-game testing remains outstanding. For revisions, preserve the existing character identifier, regenerate only the necessary frames or apply the specifically requested set-wide correction, and repeat every final-archive check.

## 8. Worked lessons from the KX series

These are examples, not mandatory correction presets.

- **KXpc05 (dwarf):** matching only the lip seam left the actual facial scale too small. Enlarge and register the visible anatomical face against KXpc03’s brow/eye/cheek/lip landmarks. Let the helmet and horns crop naturally rather than zooming out to contain the entire accessory; show the crown and horns in the lowered poses when appropriate.
- **KXpc03 / KXpc06:** a systematic 3 px offset was corrected by translating the batch/set as applicable. Measure each new portrait’s actual offsets; do not reuse that displacement universally.
- **KXpc08 (halfling):** copper curls, green eyes, short ginger beard and defining facial features stayed consistent with the approved neutral. Frame 12 was initially too tightly zoomed, and frames 13–39 contained small horizontal registration discrepancies (different batches drifted in different directions). Correct frame 12 to the neutral head scale; apply measured batch-specific horizontal corrections of approximately 1–2 px from the source crop, preserving intentional expression, rotation and the two ducking poses. Do not modify the unaffected frames. The initial 09–16 batch also had a partially opaque pale background rather than real transparency; validate the matte on every batch and inspect every actual exported PNG after cleanup.
- A character’s face can look appropriately sized in a high-resolution render but too small or unevenly positioned in a multi-image grid. The approved **native-size** frame 01, not the size of the high-resolution generation, is the definitive registration and identity reference.

## 9. Reusable prompt

Copy and complete the fields below for a new character:

> Character identifier: [e.g. KXpc09]<br>
> Race / body type: [specify]<br>
> Character reference: [attached original design/reference]<br>
> Defining features and requested changes: [specify]<br>
>
> Follow this complete OpenYAMM portrait generation workflow. First create only neutral frame 01: a polished original early-2000s pre-rendered 3D fantasy RPG portrait, with frontal eyes and facial midline centered at X ≈ 59 px. Match KXpc03’s actual facial size and landmark levels, including brows Y ≈ 56, eyes Y ≈ 70, cheeks Y ≈ 85, nose base Y ≈ 95, lips Y ≈ 111 and anatomical chin Y ≈ 140. Preserve individual anatomy, character identity, visible neck, and a naturally cropped accessory silhouette. Export the verified 118 × 158 RGBA transparent PNG and wait for approval.
>
> Once approved, retain that frame 01 unchanged. Generate frames 02–56 in small, numbered batches, following the corresponding expression and orientation references. Use the approved frame as the identity, face-scale and color anchor across every batch. Verify the actual grid dimensions, extract equal cells without geometric distortion, register batch scale and centering, and correct any matte or alpha issues without damaging the foreground. Give special attention to frame 12’s unchanged scale, frame 17’s natural upward eye movement, frames 35–36’s lowered head and transparent upper space, and the consistency of later frames. Review every exported individual PNG and package exactly 56 numbered files into a ZIP only after the final archive-extraction checks. Report actual validation and any limitations.

## 10. Final Checklist (Mandatory)
- [ ] Frame 01 approved and final identity retained.
- [ ] Frontal face centered on X ≈ 59–60 px; neutral facial scale and brow, eye, cheek, nose, lip and chin levels checked against the KXpc03 standard in section 3.
- [ ] Facial proportions, face size, skin tone, detail quality and natural neck consistent across batches; defining accessories preserved.
- [ ] All numbered expressions and rotations match their intended pose, including stable frame-12 petrification scale, true upward gaze in 17 and ducking in 35–36.
- [ ] Each batch’s facial midline, ear visibility, landmarks and actual face size checked against 01; any correction is measured and limited to the affected frames.
- [ ] Verified actual sheet geometry; no squashing, accidental neighboring-cell remnants, or missing frames.
- [ ] All 56 individual RGBA PNGs are 118 × 158 px; no blank or fully transparent frames.
- [ ] No unintended solid/checkerboard/partially opaque backgrounds, halos, alpha residue, missing opaque facial areas, seams or clipping. Frame 12 stone highlights and curls remain intact.
- [ ] Final ZIP extracted and all 56 files checked programmatically and visually; in-game validation status accurately reported.
