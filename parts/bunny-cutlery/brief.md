# Bunny cutlery: carrot fork, knife and spoon

Ticket: 3dprint #1346
Status: agreed 2026-12-03

Changed with Atomi 2026-12-03, after the design: `leaf_n` fixed at 3,
`carrot_groove_n` 1 - 6, `edge_r` 0.4 - 1.0, `bowl_rim` added, minimum
length rule added. The design does not follow other values.

Changed with Atomi 2026-12-03, after the first print: the 60 mm set was too
small next to the bunnies. Every size scaled by 1.5 to 90 mm; `edge_r`
range 0.4 - 1.5 (still at most tine_w / 2). `chamfer_bottom` and
`part_spacing` stay, they belong to the printer, not to the size.

## Function

Toy cutlery for Atomi's small plush bunnies: a fork, a knife and a spoon,
each with a carrot as its handle. The carrot is orange, widest at the end
where the green carrot leaves sprout, and tapers towards the head (tines,
blade, bowl), which is orange as well. For play and display only, never for
real food. The bunnies do not hold it; it lies next to them.

## Interfaces

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| plush bunny, 15 cm sitting, 20 cm standing, paw about 10 mm across | overall length | first print at 60 mm judged too small by Atomi | look | looks right next to the bunny: 90 mm |

No part has to fit into another.

## Loads and environment

Handled and dropped by a child at play. No heat. The weak spots are the fork
tines and the leaves; both have minimum widths below. All top edges rounded,
the knife blunt, nothing small that can break off.

## Material and print

- Filament: carrot and head in orange `Bambu PLA Basic @BBL H3C`
  (Kuerbis-Orange 10301, slot 7), leaves in green `Bambu PLA Basic @BBL H3C`
  (slot 2). Slots confirmed by Atomi 2026-12-03.
- Nozzle and layer height: 0.4 mm, `0.20mm Standard @BBL H3C`
- Orientation on the plate, and why: each piece lies flat, its underside on
  the plate, the top side up. The flat underside carries everything, so no
  overhang exists: the spoon bowl is a dish cut into the top side, the
  rounded edges are on the top only. Leaves and carrot lie side by side in
  the same layers; the colour change happens within each layer where both
  exist.
- Supports: none
- Plate: Textured PEI; one set (fork, knife, spoon) on one plate, one run.

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| cutlery_l | 90 | 45 - 120 | overall length, leaf tips to head tip, mm |
| carrot_l | 42 | 20 - 60 | length of the carrot handle |
| carrot_w | 12.0 | 6 - 14 | carrot width at the leaf end |
| carrot_tip_w | 6.0 | 3 - 7 | carrot width where it meets the head |
| carrot_t | 6.0 | 3.2 - 7.0 | carrot thickness |
| carrot_groove_n | 3 | 1 - 6 | number of cross grooves on top (carrot rings) |
| carrot_groove_d | 0.75 | 0.3 - 1.0 | groove depth |
| head_t | 3.6 | 2.0 - 3.6 | thickness of tines, blade and bowl |
| leaf_n | 3 | 3 (fixed) | number of leaves |
| leaf_l | 15 | 6 - 18 | leaf length |
| leaf_w | 4.5 | 2.4 - 5.0 | leaf width |
| leaf_t | 3.0 | 1.6 - 3.2 | leaf thickness |
| leaf_fan | 30 | 10 - 45 | angle between neighbouring leaves, degrees |
| tine_n | 3 | 2 - 4 | fork: number of tines |
| tine_w | 3.0 | 1.6 - 3.0 | fork: tine width |
| tine_gap | 2.4 | 1.2 - 2.4 | fork: gap between tines |
| tine_l | 12 | 5 - 14 | fork: tine length |
| blade_w | 10.5 | 5 - 12 | knife: blade width |
| bowl_w | 16.5 | 8 - 20 | spoon: bowl width |
| bowl_l | 22.5 | 10 - 26 | spoon: bowl length |
| bowl_depth | 1.5 | 0.6 - 1.6 | spoon: dish depth in the top side; floor is head_t - bowl_depth |
| bowl_rim | 1.8 | 1.0 - 2.0 | spoon: rim width around the dish |
| edge_r | 1.2 | 0.4 - 1.5 | rounding of the top edges; at most tine_w / 2 |
| chamfer_bottom | 0.3 | 0.2 - 0.6 | bottom edge chamfer against elephant foot |
| part_spacing | 8 | 5 - 20 | space between the pieces on the plate |

The head takes what is left: `cutlery_l - carrot_l - leaf_l` (33 mm at the
defaults). It must stay longer than `bowl_l` and `tine_l` with room for
the neck: `cutlery_l` >= `carrot_l + leaf_l + bowl_l + 2 mm`.

## Assumptions

- 90 mm overall: the 60 mm print scaled by 1.5 after Atomi saw it next to
  the bunnies.
- Green leaves bond well enough to the orange carrot side to side in the same
  layers (PLA to PLA). The leaf roots reach into the carrot.
- Tines 3.0 mm wide and 3.6 mm thick survive play in PLA.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| overall length, each piece | cutlery_l = 90 mm | +- 0.3 |
| carrot thickness, head thickness | 6.0 mm, 3.6 mm | +- 0.15 |
| tine gaps | open to the plate, no strings | visual |
| colours | no green on the orange, leaves cleanly green | visual |
| leaves | stay on when bent gently by hand | try |
| edges | no sharp edge or point anywhere, knife blunt | touch |
| looks like a carrot fork, knife and spoon next to a bunny | yes | look |
