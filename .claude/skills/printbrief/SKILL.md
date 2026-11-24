---
name: printbrief
description: Turn an idea for a printed part into an agreed brief (parts/<slug>/brief.md) before any geometry exists - function, mating parts with measured dimensions, loads, material, print orientation, parameters, acceptance checks. Use when Atomi describes a part to make, says "neues Teil", "ich brauche einen Halter / Adapter / Gehaeuse ...", hands over measurements or a photo of something a part must fit, or when a design session is about to start and the part has no agreed brief.
---

# printbrief - from idea to agreed brief

The brief is what the design is checked against later. A dimension that is
wrong here is wrong in every print, so this step is a conversation, not a
form to fill in alone.

## Steps

1. **Ticket and folder.** Check trakr `3dprint` for an existing ticket, else
   file one (type `feature`, assignee Kaiku). Copy `parts/_template/` to
   `parts/<slug>/`; the slug is short, lower-case, English (`hose-clip`).
2. **Ask what you cannot know.** Function and where the part sits, then every
   interface. For each mating part: which dimension, measured how, and what
   fit is wanted. Ask for a caliper reading rather than a nominal size - a
   "20 mm" tube is rarely 20.00. One round of questions, grouped, not a drip.
3. **Decide orientation before shape.** Which face lies on the plate decides
   strength (layers split under tension across them), which surface looks
   good, and where overhangs appear. Write the choice and the reason into the
   brief. The design follows from it, not the other way round.
4. **Material and preset.** Propose filament, nozzle and layer height from
   the presets that exist for the H3C
   (`%APPDATA%\BambuStudio\system\BBL\filament` and `\process`, names ending
   in `@BBL H3C`). Name the exact preset; the slice step takes it verbatim.
5. **Parameters.** List the driving dimensions with name, value, allowed
   range and meaning. These names are used unchanged in the design.
6. **Assumptions.** Every clearance not backed by a measured test piece for
   this filament goes here, stated as an assumption, and becomes a parameter
   so it can change without redrawing.
7. **Acceptance.** What will be measured or tried on the printed part, with
   target and tolerance. If nothing can be checked, the brief is not done.
8. **Agreement.** Show Atomi the brief. Design starts only after an explicit
   yes; then set `Status: agreed <date>` and commit it.

## Size check

The part in its print orientation must fit 330 x 320 x 325 mm with room for
a brim. If it does not, splitting it is a design decision for the brief, with
the joint as an interface of its own.

## After agreement

The agreed brief is not edited to make a design or a print pass. If the
design shows the brief was wrong, say so, change the brief with Atomi, and
note the change under the status line.
