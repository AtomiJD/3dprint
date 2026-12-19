# Wipes box

Ticket: 3dprint #1767
Status: agreed 2026-12-19

## Function

A two-part box (box + lid) with rounded corners that hides a soft pack of
moist toilet wipes (42 pcs) and stands in the bathroom. The pack stays in its
foil; its own rigid flip-top looks through a cutout in the lid, so the wipes
stay sealed and are taken out through the pack's own opening.

Chosen by Atomi on 2026-12-19:

- **Floating lid.** The lid is an inset plate with a short guide skirt. It
  sits inside the box walls and rests on the pack, not on the box rim. As the
  pack gets thinner the lid sinks with it, so the flip-top stays in the
  cutout down to the last wipe. With a full pack the lid top is flush with
  the box rim.
- **Non-slip feet.** Four pockets in the underside for stick-on silicone
  bumpers.
- **Grip recesses.** One scallop in the box rim on each short side, so two
  fingers reach the lid edge to lift it out for a refill.
- **Cutout as a plain open slot.** The cutout follows the outline of the
  flip-top with even clearance all around. Nothing covers the flip-top: no
  cover, no flap and no hinge on the printed parts. The pack's own flap
  stands 3 mm above the lid and swings freely over it.

## Interfaces

Photos with the readings: `tmp/kiste/IMG_2172..2177.jpeg`.

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| Wipes pack | thickness of the full pack, foil to foil, without flip-top (IMG_2175) | 41.44 mm | caliper | lid rests on it |
| Wipes pack | flip-top length (confirmed by Atomi) | 97.94 mm | caliper | clearance in the lid cutout |
| Wipes pack | flip-top width (confirmed by Atomi) | 66.64 mm | caliper | clearance in the lid cutout |
| Wipes pack | body length without seal fins | 125 mm | Atomi | loose clearance |
| Wipes pack | body width | 100 mm | Atomi | loose clearance |
| Wipes pack | flip-top height above the foil | 5 mm | Atomi | flip-top 3 mm proud of the lid |
| Wipes pack | flip-top position, pack lying so the print reads upright: gap to the left pack edge 10 mm, to the top edge 10 mm, to the bottom edge 20 mm | 10 / 10 / 20 mm | Atomi | cutout position |
| Lid | guide skirt inside the box walls | own part | - | loose sliding, sinks under its own weight, does not jam when tilted |
| Silicone bumper | diameter 10 mm, height 1 mm | 10 x 1 mm | Atomi | clearance in the pocket, bumper proud of the floor |

Cross-check: 10 + 66.64 + 20 = 96.64 mm against 100 mm pack width, and
10 + 97.94 = 107.94 mm leaves 17 mm to the right edge. The 3 mm that do not
add up are the soft pack edge; `cut_clear` covers them.

## Loads and environment

Bathroom: room temperature, humid air, splashes, now and then wiped with a
damp cloth and mild cleaner. No sunlight load known. Force: the pull on a wipe,
a few newtons upwards and forwards. The pull acts on the pack, not on the
lid; the box must not slide or lift with it (feet).

## Material and print

- Filament: `Bambu PLA Matte @BBL H3C` (proposal; colour open). Alternative if
  the box gets wet often: `Bambu PETG HF @BBL H3C`.
- Nozzle and layer height: 0.4 mm, `0.20mm Standard @BBL H3C`.
- Orientation on the plate, and why:
  - Box: floor on the plate, opening up. Walls are vertical, the grip
    recesses are open to the top, the foot pockets are shallow bridges of
    one bumper diameter. No overhang that needs support.
  - Lid: top face down on the plate. The visible top gets the even Textured
    PEI surface, the guide skirt grows upwards, the cutout is a plain hole.
  - Consequence for "round corners": the vertical corners of box and lid are
    true radii. The edges that lie on the plate (box floor edge, lid top
    edge, cutout edge) get a chamfer, because a fillet that starts on the
    plate prints as a ragged overhang. The box rim on top gets a real fillet.
- Supports: none
- Plate: Textured PEI
- Size check: box 135 x 110 x 45.4 mm, both parts side by side fit the
  330 x 320 mm plate in one run.

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| `pack_l` | 125 | 120..200 | pack body length without seal fins |
| `pack_w` | 100 | 90..150 | pack body width |
| `pack_h` | 41.44 | 30..60 | thickness of a full pack |
| `pack_clear` | 3 | 1..8 | air around the pack per side, in length and width |
| `flip_l` | 97.94 | 60..130 | flip-top length |
| `flip_w` | 66.64 | 40..90 | flip-top width |
| `flip_h` | 5 | 4..15 | flip-top height above the foil |
| `flip_gap_left` | 10 | 0..40 | gap from the left pack edge to the flip-top; the cutout centre along the length follows from it |
| `flip_gap_top` | 10 | 0..40 | gap from the top pack edge to the flip-top; the cutout centre along the width follows from it |
| `cut_clear` | 3 | 1..10 | air between flip-top and cutout per side |
| `wall_t` | 2.0 | 1.2..4 | wall thickness of the box |
| `floor_t` | 2.0 | 1.6..4 | floor of the box, must stay at least 1 mm under the foot pockets |
| `lid_t` | 2.0 | 1.2..4 | thickness of the lid plate, must stay below `flip_h` |
| `lid_skirt_h` | 8 | 4..15 | height of the guide skirt under the lid plate |
| `lid_skirt_t` | 1.6 | 1.2..3 | wall thickness of the guide skirt |
| `lid_clear` | 0.5 | 0.2..1.0 | gap between box wall and lid per side |
| `corner_r` | 15 | 5..30 | outer radius of the vertical corners of the box |
| `edge_chamfer` | 1.0 | 0.4..2 | chamfer on the edges that lie on the plate |
| `rim_fillet` | 0.8 | 0.3..0.9 | fillet on the top rim of the box, below `wall_t / 2` |
| `grip_w` | 30 | 20..45 | width of each grip recess in the short walls |
| `grip_d` | 12 | 6..20 | depth of each grip recess from the rim down |
| `foot_d` | 10.5 | 6..20 | diameter of the foot pockets, for 10 mm bumpers |
| `foot_depth` | 0.4 | 0.2..0.8 | depth of the foot pockets, less than the 1 mm bumper height |
| `foot_inset` | 20 | 12..40 | pocket centre distance from the outer walls |

Derived: inner box height = `pack_h + lid_t`, so the lid is flush with the rim
on a full pack.

## Assumptions

- Pack length, width, flip-top height and position are Atomi's readings
  from one pack, taken to the millimetre. Other packs will differ a little.
- `lid_clear` 0.5 mm per side: no measured fit table exists for this filament
  (#1088). Loose on purpose, the lid has to fall, not seal. Assumption, kept
  as a parameter.
- The pack is soft; `pack_clear` and `cut_clear` are generous on purpose,
  because flip-top position varies from pack to pack.
- The lid's own weight (about 40 g) is enough to follow the pack down and
  does not squeeze liquid out of it.
- The seal fins at both pack ends fold flat against the pack.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| Full pack drops into the box without force | yes | - |
| Lid on a full pack is flush with the box rim | 0 mm | +-2 mm |
| Flip-top sits in the cutout, gap all around | `cut_clear` = 3 mm | +-2 mm |
| Lid sinks freely when pressed at one corner and released, no jamming | yes | - |
| Gap lid to box wall, feeler gauge | 0.5 mm per side | +-0.2 mm |
| Lid lifts out with two fingers through the grip recesses | yes | - |
| Half-empty and nearly empty pack: flip-top still inside the cutout | yes | - |
| Pulling one wipe with one hand on a tiled surface: box stays put | yes | - |
| Bumpers sit in the pockets and stand proud of the floor | 0.6 mm | +-0.2 mm |
| Outer size of the box, caliper | from the parameters | +-0.3 mm |
| No supports, no visible overhang defects on chamfered edges | yes | - |
