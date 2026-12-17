# NSMBDS Tracker Development Kit

Extract the entire ZIP and keep these folders next to each other:

```text
NSMBDS-Tracker-Dev/
  nsmbds-poptracker/   Editable tracker, maps, tools and build inputs
  world-source/       Matching world source snapshot for the builder
```

Python 3.13 (with Tkinter and the Windows `py` launcher) and PopTracker
0.35.4 or newer must be installed separately. No ROM, emulator, Archipelago
installation or server connection is needed to edit and test map markers.

## First build

1. Open `nsmbds-poptracker` and run `setup.bat` to update pip with a verified SHA256 hash before installing Pillow.
2. Run `build.bat`. The matching world source is already configured.
3. Copy the versioned `nsmbds-poptracker-*.zip` from the configured output folder into PopTracker's `packs` folder.
4. Load the pack in PopTracker. You can inspect maps offline.

The source snapshot stays next to the tracker folder. Do not replace
`dev_paths.json` with the maintainer's personal configuration.
The generated runtime ZIP is the pack to load in PopTracker, not this development ZIP.

## Move an existing block marker

The most direct persistent edit is `data/reviewed_positions.json`.
Under `individual`, update or add the full check name and its coordinates:

```json
"World 1-1 Blocksanity Block 1": { "x": 248, "y": 362 }
```

Use the exact check name from `locations/world_1/world_1_1.json` (or the
corresponding world/level). Coordinates are original-image pixels from the
top-left corner: x increases rightward, y increases downward.
For overworld markers use the `overworld` section of the same reviewed file.
Keep JSON commas and braces valid. Existing check names and access rules
must remain intact when changing positions.

For visual coordinate picking, run from `nsmbds-poptracker`:

```powershell
py -3.13 tools/coordinate_picker.py images/maps/World_1-1.png
```

Left click records a point, right click undoes a point, mouse wheel zooms,
middle drag pans, and Ctrl+S saves. Name points `Blocksanity Block 1`, etc.
The picker writes `World_1-1_coordinates.json` next to the map.
Reviewed coordinates override picker coordinates, so update the matching
reviewed entry when it already exists. The picker is for collecting points;
it does not automatically display all existing tracker markers.

After each edit, run `build.bat`. A rebuild of the same version overwrites the
ZIP and its checksum in the configured output folder. Replace the ZIP in
PopTracker's `packs` folder and reload the pack. Enable Blocksanity in the offline tracker to see
block checks. Keep corrected source JSON files to share your changes back.
Editing `runtime/locations.json` alone is temporary: builds regenerate it.

## Other tools and validation

Basic building and coordinate picking only need Pillow. To run calibration,
landmark detection and the full regression suite, install the optional dependencies:

```powershell
py -3.13 -m pip install -r requirements-dev.txt
py -3.13 -m unittest discover -s tests -v
py -3.13 tools/build.py --check
```

The extracted Blocksanity manifest and existing calibration data are included.
Recalibration is optional; it is not required after manual marker edits.
ROM extraction requires your own local ROM file.

The development ZIP contains source files and dependency lists, not Python,
PopTracker, ROMs or preinstalled Python packages.
