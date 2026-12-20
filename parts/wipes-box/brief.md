# Wipes box

Ticket: 3dprint #1767
Status: agreed 2026-12-19

Changes after agreement, all with Atomi's OK on 2026-12-19:

- `pack_clear` 3 -> 5 mm. With 3 mm the guide skirt left only 0.9 mm per
  side around the pack and would have sat on its corners and seal fins.
- New parameters `cut_corner_r` and `lid_gap`, found necessary in the design.
- Lower limit of `flip_gap_left` and `flip_gap_top` corrected: at 0 the
  cutout leaves the lid.
- Grip recesses stay although they reach the lid only while the pack is
  nearly full; later the lid is lifted through the cutout.
- Flip-top position stays as given (left 10, top 10); the 3.4 mm that the
  width readings do not add up to lie on the bottom side.
- Lid weight corrected from about 40 g to about 26 g, flap check restored.

Changes after the first lid print (photo `tmp/kiste/IMG_2178.jpeg`), asked
for by Atomi on 2026-12-19:

- `cut_clear` 3 -> 0 mm: all four cutout edges move 3 mm inwards, the cutout
  is now the caliper size of the flip-top. Range widened to 0..10.
- `cut_corner_r` 20 -> 27 mm so the corners follow the flip-top. Its corners
  read about 29 mm in the photo (circle through three points per corner,
  scale from the 97.94 mm length); 27 stays below that. Range now 5..32.
- Both values were tried with a test plate (lid outline with the same
  cutout, three layers, straight walls) and confirmed by Atomi on 2026-12-19:
  it fits. The test body is removed from the design again.

Changes asked for by Atomi on 2026-12-20:

- Box 5 mm lower: new parameter `lid_proud` = 5 mm, box height
  45.44 -> 40.44 mm. The lid still rests on the pack, so on a full pack its
  top now stands 5 mm above the box rim instead of flush.
- Lid 5 mm higher: `lid_skirt_h` 8 -> 13 mm, lid 10 -> 15 mm. On a full pack
  10 mm of the lid stay inside the box walls, as before.
- Everything else is unchanged.
- Agreed consequence of the higher skirt: the lid follows the pack only until
  the skirt stands on the box floor, now at a pack thickness of 13 mm
  (`lid_skirt_h`) instead of 8 mm. Below about 8 mm pack thickness
  (`lid_skirt_h - flip_h`) the flip-top drops under the cutout, before at
  about 3 mm. The check "nearly empty pack: flip-top still inside the
  cutout" holds down to that thickness.
- New acceptance target (lid top 5 mm above the rim) and the new guide
  constraint `lid_t + lid_skirt_h - lid_proud >= 5` agreed by Atomi.

## Function

A two-part box (box + lid) with rounded corners that hides a soft pack of
moist toilet wipes (42 pcs) and stands in the bathroom. The pack stays in its
foil; its own rigid flip-top looks through a cutout in the lid, so the wipes
stay sealed and are taken out through the pack's own opening.

Chosen by Atomi on 2026-12-19:

- **Floating lid.** The lid is an inset plate with a short guide skirt. It
  sits inside the box walls and rests on the pack, not on the box rim. As the
  pack gets thinner the lid sinks with it, so the flip-top stays in the
  cutout down to the last wipe. With a full pack the lid top stands
  `lid_proud` (5 mm) above the box rim.
- **Non-slip feet.** Four pockets in the underside for stick-on silicone
  bumpers.
- **Grip recesses.** One scallop in the box rim on each short side. Two
  fingers reach the lid edge there while the pack is nearly full; a sunken
  lid is lifted out through the cutout.
- **Cutout as a plain open slot.** The cutout follows the outline of the
  flip-top closely (clearance see `cut_clear`). Nothing covers the flip-top: no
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
- Size check: box 139 x 114 x 40.4 mm, lid 134 x 109 x 15 mm, both parts side by side fit the
  330 x 320 mm plate in one run.

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| `pack_l` | 125 | 120..200 | pack body length without seal fins |
| `pack_w` | 100 | 90..150 | pack body width |
| `pack_h` | 41.44 | 30..60 | thickness of a full pack |
| `pack_clear` | 5 | 1..8 | air around the pack per side, in length and width |
| `flip_l` | 97.94 | 60..130 | flip-top length |
| `flip_w` | 66.64 | 40..90 | flip-top width |
| `flip_h` | 5 | 4..15 | flip-top height above the foil |
| `flip_gap_left` | 10 | see constraints | gap from the left pack edge to the flip-top; the cutout centre along the length follows from it |
| `flip_gap_top` | 10 | see constraints | gap from the top pack edge to the flip-top; the cutout centre along the width follows from it |
| `cut_clear` | 0 | 0..10 | air between the flip-top caliper size and the cutout per side |
| `cut_corner_r` | 27 | 5..32 | corner radius of the cutout, below `flip_w / 2 + cut_clear`; at or below the flip-top corner radius (about 29 from IMG_2178), smaller is safer |
| `wall_t` | 2.0 | 1.2..4 | wall thickness of the box |
| `floor_t` | 2.0 | 1.6..4 | floor of the box, must stay at least 1 mm under the foot pockets |
| `lid_t` | 2.0 | 1.2..4 | thickness of the lid plate, must stay below `flip_h` |
| `lid_skirt_h` | 13 | 4..15 | height of the guide skirt under the lid plate |
| `lid_proud` | 5 | 0..10 | height of the lid top above the box rim on a full pack; 0 is flush |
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
| `lid_gap` | 15 | 5..50 | distance between box and lid on the plate |
Derived: inner box height = `pack_h + lid_t - lid_proud`, so the lid top
stands `lid_proud` above the rim on a full pack.

Constraints between parameters (the model rebuilds without an error when they
are broken, so they are checked by hand):

- The cutout must stay inside the guide skirt on all four sides:
  `flip_gap_left - cut_clear + pack_clear - lid_clear - lid_skirt_t >= 2`,
  the same with `flip_gap_top`, and on the far sides
  `flip_gap_left + flip_l + cut_clear <= pack_l + pack_clear - lid_clear - lid_skirt_t - 2`
  (the same with `flip_gap_top`, `flip_w`, `pack_w`). Now: 12.9 mm left and
  top, 20.0 mm right, 26.3 mm bottom.
- `corner_r > wall_t + lid_clear + lid_skirt_t`.
- `lid_t < flip_h` and `edge_chamfer <= lid_t / 2`.
- `lid_t + lid_skirt_h - lid_proud >= 5`, so the lid stays guided by the box
  walls on a full pack. Now: 10 mm.

## Assumptions

- Pack length, width, flip-top height and position are Atomi's readings
  from one pack, taken to the millimetre. Other packs will differ a little.
- `lid_clear` 0.5 mm per side: no measured fit table exists for this filament
  (#1088). Loose on purpose, the lid has to fall, not seal. Assumption, kept
  as a parameter.
- The pack is soft; `pack_clear` and `cut_clear` are generous on purpose,
  because flip-top position varies from pack to pack.
- The lid's own weight (about 30 g) is enough to follow the pack down and
  does not squeeze liquid out of it.
- The seal fins at both pack ends fold flat against the pack.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| Full pack drops into the box without force | yes | - |
| Lid top on a full pack stands above the box rim | 5 mm | +-2 mm |
| Lid drops over the flip-top without force | yes | - |
| Flip-top sits in the cutout, widest gap on any side | at most 2 mm | - |
| The pack's own flap opens fully with the lid on | yes | - |
| Lid sinks freely when pressed at one corner and released, no jamming | yes | - |
| Gap lid to box wall, feeler gauge | 0.5 mm per side | +-0.2 mm |
| Lid lifts out: through the grip recesses on a full pack, through the cutout on an empty one | yes | - |
| Half-empty and nearly empty pack: flip-top still inside the cutout | yes | - |
| Pulling one wipe with one hand on a tiled surface: box stays put | yes | - |
| Bumpers sit in the pockets and stand proud of the floor | 0.6 mm | +-0.2 mm |
| Outer size of the box, caliper | from the parameters | +-0.3 mm |
| No supports, no visible overhang defects on chamfered edges | yes | - |
