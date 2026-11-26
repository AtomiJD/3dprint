# Star bowl

Ticket: 3dprint #1106
Status: agreed 2026-11-26

Changed 2026-11-26 during design, confirmed by Atomi the same day:
- `rim_diameter` 150 -> 160. Rounding the tips takes 4.9 off each one, so
  150 gave a bowl only 140 across. 160 gives 150.1 across the rounded tips.
- `foot_scale` 0.66 -> 0.70, so the ridges still lean about 42 degrees with
  the larger rim.
- The bowl is not hollowed with a shell (the kernel refuses it on the turned
  surface). The inside is a second star, cut in from floor height to the
  rim and set in by 1.3 x `wall` horizontally. Measured square to the
  surface the wall is 2.2 to 2.3 thick, the floor is `wall`.

## Function

A bowl for folded paper lucky stars. It stands on a table and is filled and
emptied by hand. The whole bowl is a five-pointed star, shaped like one of
the lucky stars it holds: plump points, soft notches, walls that open
upwards, and a slight turn between foot and rim.

## Interfaces

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| Paper lucky star | width across | about 6 | by eye (Atomi) | must not wedge in a point of the bowl |
| Paper lucky star | height | about 3 | by eye (Atomi) | - |
| Table | flat surface | - | - | bowl stands flat, does not rock |

No part mates with the bowl. The size is a wish: about 150 across, about 30
high.

## Loads and environment

- A few hundred paper stars, a few grams. No load worth designing for.
- Indoors, on a table. PLA is fine.
- Handled often: no sharp points, no sharp rim.

## Material and print

- Filament: pink silk PLA (Atomi has a spool), sliced with
  Bambu PLA Silk @BBL H3C. Whether the spool is Silk, Silk+ or another
  brand is not confirmed yet; the preset follows the spool.
- Nozzle and layer height: 0.4, 0.20mm Standard @BBL H3C
- Orientation on the plate: upright, the foot on the plate. Reason: the
  walls lean outwards at no more than 45 degrees from vertical, so they
  print without supports, and the layer lines run around the star and follow
  its turn.
- Supports: none
- Plate: Textured PEI (gives the underside of the foot its texture)

## Shape

- Rim: a five-pointed star, `rim_diameter` across the tips. The notches sit
  at `notch_ratio` of the tip radius. A geometric pentagram has 0.38; a
  folded lucky star is plumper, and so is this bowl.
- Foot: the same star, scaled by `foot_scale` and turned by `twist` against
  the rim. The wall is the surface between the two stars, so each point
  runs up the outside as a ridge that leans slightly to one side.
- Tips and notches are rounded (`tip_radius`, `notch_radius`). A paper star
  must not wedge in a tip, and a finger must reach into it.
- The bowl is hollowed to a constant `wall`. The inside repeats the outside:
  ridges become grooves, and the floor is itself a small star.
- In the middle of the floor a small star is sunk in by `emblem_depth`: a
  star in a star in a star.
- The foot edge on the plate gets a small chamfer.

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| rim_diameter | 160 | 100 to 250 | circle through the five rim tips, before rounding |
| bowl_height | 30 | 20 to 50 | outside height |
| notch_ratio | 0.55 | 0.40 to 0.70 | notch radius divided by tip radius |
| foot_scale | 0.70 | 0.55 to 0.85 | foot star size divided by rim star size |
| twist | 10 | 0 to 12 | degrees the rim is turned against the foot |
| tip_radius | 5 | 3 to 8 | rounding of the rim tips; scaled by foot_scale at the foot |
| notch_radius | 8 | 4 to 12 | rounding of the rim notches; scaled by foot_scale at the foot |
| wall | 2 | 1.6 to 3 | wall and floor thickness |
| emblem_diameter | 30 | 15 to 40 | tip circle of the star sunk into the floor |
| emblem_depth | 0.6 | 0.4 to wall - 1 | depth of that star, three layers |
| foot_chamfer | 0.6 | 0.4 to 1 | chamfer on the foot edge on the plate |

Derived:

- rim tip radius 80 (75.1 after rounding), rim notch radius 44
- foot tip radius 56, foot notch radius 30.8
- a ridge moves outwards by 24 and sideways by about 12 over 30 of height:
  about 42 degrees from vertical, the steepest lean. The wall faces lean
  27 to 33 degrees (measured in the model).
- size on the plate 141.2 x 142.0 x 30
- material volume 39 130 mm3, volume inside roughly 0.18 l

## Assumptions

- The lucky star size is an estimate by eye, not measured. Nothing in the
  bowl depends on it except the rounding of the tips.
- The wall between the two stars is modelled as a loft. Whether SolidCraft
  lofts and shells the turned, rounded star cleanly is not tried yet. If it
  does not, `twist` goes to 0 before anything else is given up.
- A 43 degree lean prints cleanly in silk PLA at 0.20 without supports. Silk
  shows overhang flaws more than Basic; if the first print shows them,
  `twist` or `foot_scale` is adjusted.
- "About 150" and "about 30" leave room: both are parameters.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| Size from the centre to a tip | 75.1 | +/- 0.5 |
| Height | 30 | +/- 0.3 |
| Stands flat on the table, does not rock | yes | - |
| Outside wall without sagging loops or drooping at the ridges | yes | - |
| A paper star pushed into a tip comes out with one finger | yes | - |
| The princess approves | yes | - |
