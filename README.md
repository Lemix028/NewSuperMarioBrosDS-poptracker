# New Super Mario Bros. DS PopTracker

Map tracker for the [Archipelago implementation of New Super Mario Bros. DS](https://github.com/Lemix028/Archipelago-NewSuperMarioBrosDS)

## Installation

Download the latest release and place the ZIP file in PopTracker's `packs`
folder. Start PopTracker, select the NSMBDS pack and connect to your
Archipelago room through the AP connection window.

The tracker reads `star_coin_gate_gap` from the seed (1–5, default 5).
Offline, the Gate Gap selector sets the same interval manually. A live AP
connection keeps the seed's value authoritative. Thresholds use total received
Star Coins; spending coins in the game does not lower these thresholds.

The pack requires PopTracker 0.26.0 or newer. PopTracker 0.35.4 or newer is recommended.

## Local build

Run `build.bat` from this folder to regenerate the pack and create a versioned
ZIP in `dist/` (or the configured output directory). Python 3.13 with the build dependencies must be available
through the Windows `py` launcher.

The development folder can live anywhere. Bootstrap pip securely and install the build dependency:

```powershell
.\setup.bat
```

Copy `dev_paths.example.json` to `dev_paths.json` and set `world_source` to
the matching `worlds/nsmbds` source folder or an Archipelago repository root.
An APWorld ZIP is not a source folder. By default, the tools look for a sibling
`world-source` folder. All relative configuration and path-option values are
resolved against this tracker folder, independent of the working directory.
Local `dev_paths.json` is ignored by Git; do not distribute your personal copy.

For example:

```text
Tracker-Dev/
  nsmbds-poptracker/    This complete development folder
  world-source/        Matching NSMBDS world source (items.py, data/, etc.)
```

Alternatively, pass paths without editing a configuration file:

```powershell
.\build.bat --world-source "D:/Projects/Archipelago" --output-dir "dist"
```

Priority is command-line option, environment variable, local configuration,
then default. The environment variables are `NSMBDS_WORLD_SOURCE`,
`NSMBDS_BLOCK_MANIFEST` and `NSMBDS_OUTPUT_DIR`.

For map marker editing, the existing files in `data/` are sufficient; rebuilding
does not require a ROM or recalibration. Open a map with:

```powershell
py -3.13 tools/coordinate_picker.py images/maps/World_1-1.png
```

Use check names such as `Blocksanity Block 1` and save the resulting
`*_coordinates.json` beside the map. Entries in `data/reviewed_positions.json`
take precedence over picker coordinates; update those entries when correcting
an already reviewed check. Build again, place the release ZIP in PopTracker's
`packs` folder, and reload it to inspect the markers offline.

The optional `calibrate_maps.py` tool additionally needs NumPy, Pillow and an
extracted Blocksanity manifest, configured as `block_manifest` or passed with
`--block-manifest`. OpenCV is optional for calibration and required by
`detect_landmarks.py`. Both tools accept `--world-source`.
`extract_rom_positions.py` has its own bundled NitroFS reader and accepts a
local ROM path plus `--world-source`; no external diagnostics folder is needed.

Development distributions must include `data/`, `locations/`, `tools/`,
`tests/`, the BAT files, this configuration example and the requirements file,
in addition to the runtime pack. These development directories are currently
ignored by Git, so cloning the runtime repository alone is insufficient.

Run `bump_version.bat` to increase the patch version before the next build.
Pass `minor` or `major` to increase another component instead, for example
`bump_version.bat minor`. The version is stored in `manifest.json`.

The builder validates the pack's AP location IDs against the configured
NSMBDS world source.

## Features

- Tracks all levels, Star Coins, blocks, bosses and Toad Houses
- Supports progressive and individual gate permits
- Supports world keys, optional routes and level randomization
- Shows the assigned course and its check progress at each entrance on the world map when connected to a Level Shuffle seed
- Opens the matching world and level map while playing
- Can also be used as a manual tracker without an AP connection

Map images are based on the collection at [Mario Mayhem](https://www.mariomayhem.com/downloads/mario_game_maps/new_super_mario_bros_maps.php).
