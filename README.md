# OpenYAMM Mods

This repository holds Gundulka’s OpenYAMM mods. Each installable content mod lives in `mods/<id>/`, with its `mod.yml` at the top of that folder.

## Development

Keep [OpenYAMM](https://github.com/pjasicek/openyamm) in a sibling directory named `openyamm`, or set `OPENYAMM` to its absolute path. Follow the [modding guide](https://github.com/pjasicek/openyamm/tree/main/docs/modding) to build Map Studio and prepare the game assets.

Keep editable Map Studio projects in `studio/`, original artwork in `source/`, and gameplay scenarios in `tests/`. Only the contents of the individual mod folder go into its release ZIP.

From this repository’s root, replace `your_mod_id` with the folder name to check a content mod and build its ZIP.

```sh
core="${OPENYAMM:-../openyamm}"
oymap="$core/openyamm-studio/build/oymap"
id=your_mod_id
mkdir -p dist
"$oymap" mod check "mods/$id" --assets "$core/assets_dev" --mods mods &&
  "$oymap" mod zip "mods/$id" --out dist
```
