---
name: scdesign
description: Model a part in SolidCraft from an agreed brief, live in the desktop app so Atomi can watch, then save and export it (parts/<slug>/design.sc, export/*.step, export/*.3mf). Use for any SolidCraft modelling or editing in this repo - "zeichne", "modelliere", "bau das Teil", changing a dimension of an existing design, or re-exporting after a change. Covers this repo's conventions on top of SolidCraft's own bundled skills.
---

# scdesign - modelling in SolidCraft

SolidCraft ships its own agent skills, kept in step with the installed
version. They hold the command shapes, the batch workflow and the known
traps. This skill adds only what is specific to this repo. Read theirs first:

- `skill_reference {"skill":"solidcraft-modeling"}` (then `"file":"SKILL.md"`)
  for a new part
- `solidcraft-editing` for changing an existing design
- `solidcraft-checking` for the checks SolidCraft does not make itself. Its
  helper scripts are Python and are not used here: run the same checks
  through the MCP tools or `solidcraft\solidcraft-cli.exe`.

## Before the first call

1. `parts/<slug>/brief.md` exists with `Status: agreed`. If not, stop and use
   `printbrief`.
2. Use the `solidcraft-live` tools. `version` must report mode `app`. If the
   tools are missing or the mode is `headless`, tell Atomi instead of
   carrying on unseen.
3. `inspect_design {"measure":false,"sketches":false}`. If the open design
   has features, ask before `new_design` or `open`: both discard unsaved
   work. `new_design {"new_tab":true}` keeps what is open.
4. Write the plan in chat before building: parameters, placement, each
   feature, and the expected volume and bounding box per stage, computed by
   hand. Atomi reads this while watching.

## Conventions

- **Print orientation is model orientation.** The face that lies on the plate
  is on Z = 0 and +Z is up, as the brief says. Then the slicer needs no
  re-orientation and overhangs can be judged in the model.
- **Parameters** carry the brief's names, unchanged, each with a comment that
  states the allowed range. Clearances are parameters of their own
  (`clearance_shaft`), never folded into another value.
- **Names.** Sketches, features and bodies are named after what they are
  (`mount_holes`, `cable_slot`), in English. One feature per thing a person
  would want to change on its own.
- **Every sketch at 0 degrees of freedom.**
- **Edges on the plate get a chamfer, not a fillet.** A fillet there starts as
  a near-horizontal overhang on the first layers.
- **Slow enough to follow.** Keep the agent cursor on
  (`agent_cursor {"show":true}`); one batch per stage, not one giant batch,
  and say in a line what the stage is before running it.

## Verify each stage

`measure {"summary":true}` against the numbers from the plan: volume,
bounding box, face count. Then a `screenshot` of the view that shows the new
features. After the last stage, walk each driving parameter to both ends of
its allowed range with `check_parameters` and expect no errors.

## Save and export

Paths are inside the repo (the servers are restricted to it):

1. `save {"path":"D:/usr/dev/3dprint/parts/<slug>/design.sc"}`
2. `export` to `parts/<slug>/export/<slug>.step` - the exact geometry, for
   exchange and comparison.
3. `export` to `parts/<slug>/export/<slug>.3mf` - the slicer input. Use a
   fine mesh quality so round faces stay round (`describe_command` on
   `file.export` shows the current option).

A rebuild without the app gives the same files:
`solidcraft-cli run --in design.sc --out export/<slug>.step --out export/<slug>.3mf --quality fine`

Commit `design.sc` and `export/` together with a message that says what
changed in the part. Then comment on the ticket and hand over to `slice`.
