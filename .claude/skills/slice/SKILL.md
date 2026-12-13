---
name: slice
description: Slice an exported part for the Bambu Lab H3C with tools/slice.jdb, read back time, filament, supports and warnings, and hand the sliced project to Atomi in Bambu Studio. Use when a design is exported and should be sliced, when Atomi says "slice", "slicen", "wie lange druckt das", "wieviel Filament", or wants to compare presets, layer heights or filaments for a part.
---

# slice - from 3MF to a sliced project

## The one command

```
D:\usr\dev\cc\build\jdBasic.exe tools\slice.jdb parts\<slug>\export\<slug>.3mf parts\<slug>\slice [key=value ...]
```

| Option | Default |
|---|---|
| `process=` | `0.20mm Standard @BBL H3C` |
| `filament=` | `Bambu PLA Basic @BBL H3C` |
| `nozzle=` | `0.4` |
| `bed=` | `Textured PEI Plate` |
| `orient=` | `0` (keep the model's orientation) |
| `set.<key>=` | none; changes one key of the resolved process preset, e.g. `set.wall_generator=arachne` |

Walls thinner than the line width (0.42 for the 0.4 nozzle) are left out by
the default `classic` wall generator without a warning. A part with such
walls needs `set.wall_generator=arachne`. For a foreign STL,
`tools\stlcheck.jdb <model.stl>` reports shells, inside-out shells, holes and
doubled faces.

Which filament is still there and in which AMS slot it sits is in
`FilamentLager\stock.csv` (columns `left` and `slot`, kept by Atomi). Read
it before proposing a filament or naming a slot; an empty `slot` means not
loaded, so ask.

Quote an option whose value has spaces: `"filament=Bambu PETG HF @BBL H3C"`.
Take the preset names from the brief. Available ones are the file names in
`%APPDATA%\BambuStudio\system\BBL\process` and `\filament` ending in
`@BBL H3C` (with ` 0.2 nozzle` etc. for the other nozzles).

It prints printer, process, filament and one line per plate: time, grams,
supports yes/no, warnings, and each object's size on the plate. Exit codes:
0 sliced, 2 bad input, 3 preset guard, 4 slicer error.

## Several colours

A 3MF with one object per body cannot go through the command above: the
slicer spreads the objects over the plate, and its `--assemble` drops every
body to the bed before merging. Give a plan in place of the model:

```
jdBasic.exe tools\slice.jdb parts\<slug>\slice_plan.json parts\<slug>\slice [key=value ...]
```

`slice_plan.json` lists the filaments (`colour`, `use`, optionally an own
`preset`) and one STL per body with its filament number; paths are relative to
the plan. Export the bodies from the design with `file.export_stl`
(`bodies: [name]`, `quality: fine`) into `export/bodies/`, all in the model's
coordinates. The bodies become one object in the middle of the bed, or with
their origin at `"position": [x, y]` when the plan gives one. The guards run
on every filament.

"G-code conflicts detected after slicing" (slicer error -101) on a large part
means the prime tower found no free place: move the part with `position` so
that one side of the bed stays free for the tower.

The matrix then also shows grams per filament (model, and total with purge and
prime tower) and the number of filament changes. Check per filament: model
grams against body volume x density, and the object size against the model's
bounding box.

## Why not call Bambu Studio directly

Its command line takes a preset file literally. It follows neither `inherits`
nor `include`, so a system preset given as it is slices with generic start
G-code and default temperatures - and still reports success. `slice.jdb`
resolves machine, process and filament preset into self-contained files under
`slice/profiles/` and refuses to slice (exit 3) when the result has no real
start G-code, no filament density or no nozzle temperature. Do not work
around that exit; it means the preset chain is broken.

The input is the 3MF. The command line cannot parse STEP.

## Reading the result

- **Object size** must equal the model's bounding box. A different size means
  a unit or scale problem in the export.
- **Supports yes** on a part whose brief says none: the design has an
  overhang the brief did not plan. That goes back to the design, not into a
  support setting.
- **Warnings** are quoted to Atomi verbatim.
- **Time and grams** go to the ticket. When comparing variants, slice each
  into its own folder (`slice\petg-016`) and show them side by side.

`orient=0` is deliberate: the model is designed in its print orientation.
Use `orient=1` only to see what the slicer would choose, as a second opinion.

## Handover

Slicing ends here for Claude. Open the sliced project for Atomi:

```
Start-Process "D:\Program Files\Bambu Studio\bambu-studio.exe" parts\<slug>\slice\<slug>.sliced.3mf
```

Report the matrix and say what to look at in the preview (first layer, the
overhangs named in the brief, seam position). Atomi checks the preview,
selects the printer and filament slot, and presses print. Claude does not
send jobs to the printer.

After the print, the result goes into `parts/<slug>/printlog.md`.
