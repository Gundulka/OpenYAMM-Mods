# OpenYAMM Mods

This repository holds Gundulka’s OpenYAMM mods. Each installable content mod lives in `mods/<id>/`, with its `mod.yml` at the top of that folder.

## KX – Xeen Characters

[Kubla’s version 1.0.9](mods/kubla_xeen_characters) adds seven selectable characters to the Xeen portrait category using the existing racial class rules. The mod targets API 1.1.

To install, copy the entire `kubla_xeen_characters` folder into the game’s `mods/` directory, enable the mod and restart OpenYAMM.

- [mod.yml](mods/kubla_xeen_characters/mod.yml) declares the version, compatibility and character IDs 22741–22747.
- [character_data.yml](mods/kubla_xeen_characters/tables/character_data.yml) assigns each portrait, body, hand layer, voice and race. Use each row’s `face_prefix` to find its artwork.
- [icons_x2](mods/kubla_xeen_characters/assets/icons_x2) contains the editable PNGs. Each character has 56 portrait frames numbered 01–56, one body and six hand layers. See the [upstream paperdoll guide](https://github.com/pjasicek/openyamm/blob/main/docs/modding/PCS_AND_PAPERDOLLS.md) for placement and animation details.

## Development

Keep [OpenYAMM](https://github.com/pjasicek/openyamm) in a sibling directory named `openyamm`, or set `OPENYAMM` to its absolute path. Follow the [modding guide](https://github.com/pjasicek/openyamm/tree/main/docs/modding) to build Map Studio and prepare the game assets.

Keep editable Map Studio projects in `studio/`, original artwork in `source/`, and gameplay scenarios in `tests/`. Only the contents of the individual mod folder go into its release ZIP.

Run these commands from this repository’s root to check the mod and build its ZIP.

```sh
core="${OPENYAMM:-../openyamm}"
oymap="$core/openyamm-studio/build/oymap"
id=kubla_xeen_characters
mkdir -p dist
"$oymap" mod check "mods/$id" --assets "$core/assets_dev" --mods mods &&
  "$oymap" mod zip "mods/$id" --out dist
```
