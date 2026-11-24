# Purge bin

Ticket: 3dprint #1091
Status: agreed 2026-11-24

Changed 2026-11-24 after hook test strip 1 (Atomi): `slot_spacing` 65 -> 64.
With 65 each hook entered its slot, but not both at once.
Changed 2026-11-24 (agreed by Atomi): range of `hook_tongue` corrected from
2 to 4 to 2 to 3.2; the value 2.5 is unchanged.

## Function

Hangs on the two slots below the waste chute on the back of the H3C and
catches the purge and warm-up filament curls that now fall onto the table.
Lifts off without tools for emptying. Small: a handful of curls, about a
quarter litre.

## Interfaces

Measured by Atomi on 2026-11-24 unless marked otherwise.

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| Back panel | slot spacing, centre to centre | 65 | caliper | hooks drop in |
| Back panel | slot opening, width | 6.52 | caliper | clearance |
| Back panel | slot opening, clear height | 9.8 | caliper | hook passes while lifted |
| Back panel | sheet thickness at the slot | 1 | caliper | hook gap spans it |
| Back panel | free space behind the slot | 3 deep, 4 down | probe | hook tip drops behind the lower edge |
| Back panel | slot bottom edge up to chute lower edge | 10 | caliper | sets the height of the hooks |
| Back panel | slot top edge up to chute lower edge | 3 | caliper | - |
| Waste chute | opening width | 45 | caliper | bin mouth wider on both sides |
| Back panel | slot bottom edge down to the top of the air outlet grille | 55 | caliper | bin ends above the grille |
| Table | slots down to table surface | 220 | ruler | no constraint for a bin this small |

## Loads and environment

- Own weight plus curls: under 100 g, on two hooks. The bin leans against
  the panel with its rear wall; the hooks only carry and locate it.
- Exhaust air is not warm enough to matter (Atomi). PLA is fine.
- Where the curls fall is not known: straight down the panel or thrown
  outwards. The rear wall sits flat on the panel, so nothing can pass behind
  it; `bin_depth` covers what is thrown.

## Material and print

- Filament: Bambu PLA Basic @BBL H3C
- Nozzle and layer height: 0.4, 0.20mm Standard @BBL H3C
- Orientation on the plate: upside down, the rim on the plate, the floor on
  top. Reason: the hook tips point down in use, and a tip that starts in mid
  air cannot print. Upside down the tips point up and grow out of the tongue.
  The tongue's upper face (in use) is sloped at 45 degrees so it prints as a
  slope, and the floor edges are chamfered at 45 degrees so only a short flat
  strip of floor is bridged.
- Supports: none
- Plate: Textured PEI

## Shape

- A rectangular bin, open at the top, rear wall flat against the back panel.
- It ends above the air outlet grille, so nothing covers the grille.
- The rim lies `rim_below_chute` under the chute's lower edge: low enough to
  lift the bin by `hook_tip` when hanging it without touching the chute frame.
- Two hooks on the rear wall, `slot_spacing` apart. Each goes through a slot
  and its tip drops behind the lower slot edge.
- The two long floor edges are chamfered by `floor_chamfer`.

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| slot_spacing | 64 | 55 to 80 | centre to centre of the two hooks; caliper reading of the slots was 65, test strip 1 showed 64 fits |
| slot_width | 6.52 | 5 to 10 | measured slot opening width |
| slot_to_chute | 10 | 6 to 20 | slot bottom edge up to the chute's lower edge |
| sheet | 1 | 0.5 to 3 | sheet thickness at the slot |
| clearance_hook | 0.3 | 0.2 to 0.6 | gap per side in the slot, and between sheet and hook tip |
| hook_reach | 2.8 | sheet + clearance_hook + 1.2 to 3 | how far the hook stands off the rear wall |
| hook_tip | 3.5 | 2 to 4 | how far the tip drops behind the lower slot edge |
| hook_tongue | 2.5 | 2 to slot_to_chute - rim_below_chute - hook_reach (3.2) | tongue thickness at its outer end; above the limit the tongue root would pass the rim |
| rim_below_chute | 4 | hook_tip + 0.5 to 8 | rim below the chute's lower edge |
| bin_width | 90 | slot_spacing + 15 to 160 | outside width, along the back panel |
| bin_depth | 70 | 40 to 120 | outside depth, away from the printer |
| bin_height | 50 | 30 to 55 | outside height |
| wall | 1.6 | 1.2 to 3 | wall and floor thickness, a multiple of the 0.4 line |
| floor_chamfer | 15 | 5 to bin_depth / 2 - 10 | 45 degree chamfer on the two long floor edges |

Derived:

- hook width `slot_width - 2 * clearance_hook` = 5.92
- tongue height at the wall `hook_tongue + hook_reach` = 5.3 (45 degree slope)
- height needed to pass the slot `hook_tongue + hook_reach + hook_tip` = 8.8
- tip thickness `hook_reach - sheet - clearance_hook` = 1.5
- tongue underside sits `slot_to_chute - rim_below_chute` = 6 below the rim
- bin bottom sits `bin_height - 6` = 44 below the slot bottom edge
- volume inside about 0.26 l

- clearance above the grille `55 - 44` = 11

## Assumptions

- The three height readings do not add up: clear height 9.8, bottom edge to
  chute 10, top edge to chute 3. The design uses 10 for the hook position,
  the reading that puts the rim lowest. If the true distance is 12.8, the rim
  only sits 2.8 lower than it could.

- "3 deep" behind the slot is taken as counted from the front of the sheet,
  the smaller reading. `hook_reach` 2.8 fits either way.
- `clearance_hook` 0.3 per side is not backed by a test piece for PLA Basic.
  A hook test strip (the rear wall's top 15 mm with both hooks) is printed
  and tried on the printer before the bin.
- The slots are meant to carry a hanging load of this size.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| Both hooks go into the slots by hand and drop, bin hangs level | yes | - |
| Bin stays on when pushed sideways with a finger | yes | - |
| Bin lifts off with one hand | yes | - |
| Hook spacing, centre to centre | 64 | +/- 0.3 |
| Hook width | 5.92 | +/- 0.15 |
| Bin bottom above the top of the grille | 11 | +/- 3 |
| Curls of ten purges land in the bin | 10 of 10 | - |
