# 3dprint - repo notes for Claude

Parts designed in SolidCraft and printed on a Bambu Lab H3C. jdTrakr project
key: **`3dprint`**.

## The pipeline

`idea -> brief -> design -> printability check -> slice -> print -> print log`

Every part lives in `parts/<slug>/` and each step leaves one artifact there:

| Step | Artifact | Skill |
|---|---|---|
| brief | `brief.md` | `printbrief` |
| design | `design.sc`, `export/<slug>.step`, `export/<slug>.3mf` | `scdesign` |
| slice | `slice/` (generated, gitignored) | `slice` |
| print | `printlog.md` | - |

`design.sc` is the source. STEP, 3MF and everything under `slice/` are build
results and are regenerated, never edited. Start a part by copying
`parts/_template/`.

Not built yet (tickets in trakr `3dprint`): printability check, tolerance
calibration, the review and slice agents, the blocking gates, sending to the
printer.

## SolidCraft

Installed copy in `solidcraft/` (gitignored). Two user-scope MCP servers:

- `solidcraft-live` drives the running desktop app. This is the default:
  Atomi watches the model being built. The app must run as
  `solidcraft\solidcraft.exe --control 7878`; the SessionStart hook
  `tools/hooks/check_solidcraft.ps1` starts it when it is not running and
  prints a `[SOLIDCRAFT]` line when something is off. If that line appears, or
  the `solidcraft-live` tools are missing, say so and ask Atomi to reconnect
  with `/mcp` - do not silently fall back to headless.
- `solidcraft` is headless, with its own design session. Use it for checks
  and rebuilds that need no audience, and from agents (the live app holds one
  shared design).

Both may read and write only inside this repo (`--allow-path`).

Readable diffs of `.sc` files need this once per clone:
`git config diff.solidcraft.textconv "D:/usr/dev/3dprint/solidcraft/solidcraft-cli.exe textconv"`

## The printer

Facts about the H3C come from the installed Bambu Studio system presets in
`%APPDATA%\BambuStudio\system\BBL`, never from memory. Read there
(Bambu Studio 02.09.01.70):

- build volume 330 x 320 x 325 mm
- nozzles 0.2 / 0.4 / 0.6 / 0.8 mm
- chamber temperature control
- default plate Textured PEI; Cool Plate and Smooth PEI are not supported

## Slicing

`tools/slice.jdb` is the one command (see the `slice` skill). Two findings it
is built around:

- Bambu Studio's command line follows neither `inherits` nor `include` in a
  preset file. Fed a system preset as it is, it slices with generic start
  G-code and default temperatures and reports success. The tool resolves each
  preset first and refuses to slice when the result lacks the real start
  G-code or a filament density.
- The command line reads 3MF, not STEP. The slicer input is always
  `export/<slug>.3mf`.

## Sending to the printer

Claude does not send jobs. The slice step ends with the sliced project opened
in Bambu Studio; Atomi reviews the preview and presses print.

## Task tracking

jdTrakr is primary (skill `jdtrakr`, acting as Kaiku). One ticket per part,
moved `doing -> review`; Atomi approves to `done`. Recap board changes at
session end.
