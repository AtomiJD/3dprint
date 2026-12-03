# Pirate ship: mini galleon for the pirate bunny

Ticket: 3dprint #1355
Status: agreed 2026-12-03

Agreed by Atomi as drafted: seat 110 x 110 mm stays an assumption (not
measured), sail stripe in PLA Matte Marineblau, AMS slots assumed.

Concept: version 2 "bow gun" of the mini galleon, picked by Atomi
2026-12-03 (`concepts/galleon_v2_planks.png`, `concepts/galleon2.jdb`).

## Function

A cute, symbolic (not historical) pirate ship that Atomi's plush pirate bunny
sits in. She sits in the low waist between a high stern castle and a raised
forecastle. The ship is a toy for play and display; it does not float.

This brief covers the hull, the mast with its sail, the flag and the
walk-the-plank plank. Winch, cannon, treasure chest and anchor are separate
parts made later; here they appear only as room on deck or as holes they
will fit into.

## Interfaces

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| plush pirate bunny, sitting | waist (seat) length and width | stated by Atomi: about 100 x 100 mm sitting, 180 mm high to the head, ears lie at the sides; not measured | - | she sits in the waist with room around her: `seat_l` x `seat_w` |
| mast (this brief) | mast socket in the stern castle | nominal | - | sliding, mast stands without wobble; clearance on the mast |
| plank (this brief) | plank notch in the waist rail, both sides | nominal | - | plank drops in, its hook holds it behind the bulwark; clearance on the plank |
| flag (this brief) | slot in the mast top | nominal | - | push fit; clearance on the flag |
| winch (later part, not designed yet) | two clip holes in the forecastle deck, each with a pocket below the deck skin for the clip to latch | nominal | - | snap fit; clearance on the winch |
| anchor string (later) | bow eye, a hole through the bow bulwark | nominal | - | string passes freely |
| cannon, chest (later parts) | free deck area, no holes | - | - | stand loose on deck |

All fits are made on the small, cheap parts: the hull holes have their plain
nominal size, and the clearance parameters belong to mast, plank and flag
(and later to the winch). A wrong fit never costs a hull reprint.

## Loads and environment

Indoors, handled by a child at play: lifted at the rails, the bunny pushed in
and out, the mast and plank pulled. No heat. The weak spots are the mast
socket, the plank hook and the clip pockets; the mast is held by the depth
of its socket, not by a press fit.

## Material and print

- Filament (slots assumed, Atomi changes them in Bambu Studio):
  - hull, mast, yards, plank: brown `Bambu PLA Basic @BBL H3C` (Braun 10800),
    assumed slot 1
  - sail: white `Bambu PLA Basic @BBL H3C`, assumed slot 3. Atomi has it;
    it is not in `FilamentLager/stock.csv`.
  - sail stripe: blue `Bambu PLA Matte @BBL H3C` (Marineblau 11600),
    assumed slot 5, agreed by Atomi.
  - flag: black `Bambu PLA Basic @BBL H3C` (Schwarz, slot 9), skull white
    (slot 3), crossed carrots Kuerbis-Orange (slot 7) with green tips
    (Bambusgruen, slot 2)
- Nozzle and layer height: 0.4 mm, `0.20mm Standard @BBL H3C`
- Orientation on the plate, and why:
  - Hull: upright, flat bottom on the plate, open waist up. The deck tops
    and the engraved plank seams on the sides are then all in view, and
    every colour of the hull is the same brown.
  - The hull bottom is round in the sketches, and there the curves leave the
    plate horizontally. Rule: the outer hull overhangs at most `overhang_max`
    from vertical, so the round bottom starts at that angle from the plate
    and then curves up to the sides. A 0.4 mm chamfer runs on the plate edge.
  - Stern castle and forecastle are solid blocks in the model. The slicer
    fills them with sparse infill and the deck tops rest on it, so they need
    no support and no hollow under a wide deck. Their weight is checked when
    slicing against the brown refill (1 kg).
  - Mast, yards, crow's nest and sail are one flat piece, lying on the sail's
    front (bow) face. The sail is a flat plate; mast and yards stand up from
    it with rounded top edges. Sail and stripe colours change within the
    layers.
  - Flag and plank lie flat.
- Supports: none
- Plate: Textured PEI. Plate 1: the hull alone. Plate 2: mast piece, flag,
  two planks (one spare).

Size check: hull 298 x 145 x 118 mm fits 330 x 320 x 325 with room for a
brim. The mast piece is 268 x 106 mm lying flat.

## Parameters

Positions along the ship are `x` from the stern (x = 0) to the bow, heights
`z` from the plate.

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| hull_l | 298 | 260 - 310 | overall hull length, stern to bow |
| hull_w | 145 | 130 - 170 | overall hull width at the rails |
| bottom_w | 90 | 60 - 110 | width of the flat bottom |
| wall_t | 3.0 | 2.4 - 4.0 | wall thickness of hull and bulwarks |
| floor_t | 3.0 | 2.4 - 4.0 | floor thickness in the waist |
| overhang_max | 45 | 35 - 50 | steepest overhang of the outer hull from vertical, degrees |
| chamfer_bottom | 0.4 | 0.2 - 0.6 | chamfer on the plate edge against elephant foot |
| castle_l | 88 | 70 - 100 | length of the stern castle |
| castle_deck_z | 88 | 75 - 100 | height of the castle deck |
| castle_rail_z | 116 | 100 - 125 | height of the castle rail top |
| fore_l | 90 | 75 - 100 | length of the forecastle |
| fore_deck_z | 80 | 70 - 95 | height of the forecastle deck |
| fore_rail_z | 100 | 90 - 110 | height of the forecastle rail top at the bow |
| waist_rail_z | 74 | 60 - 85 | height of the waist rail top |
| seat_l | 110 | 100 - 140 | free length she needs in the waist; waist = hull_l - castle_l - fore_l must be at least seat_l |
| seat_w | 110 | 100 - 140 | free width she needs; hull_w - 2 wall_t must be at least seat_w |
| seam_h | 12 | 8 - 16 | height of one hull plank |
| seam_w | 1.0 | 0.8 - 1.4 | width of an engraved seam |
| seam_d | 0.6 | 0.4 - 1.0 | depth of an engraved seam |
| butt_pitch | 75 | 50 - 100 | distance between plank ends in one row; rows offset by a third |
| deck_seam_pitch | 12 | 8 - 16 | distance of the deck seams |
| window_d | 0.8 | 0.4 - 1.2 | depth of the engraved stern windows |
| mast_x | 80 | 70 - castle_l - mast_w - 4 | mast centre; the socket lies fully inside the castle |
| mast_w | 9 | 8 - 12 | mast cross section, square with rounded edges |
| mast_h | 268 | 220 - 300 | mast length, plate to top, in place |
| mast_socket_d | 30 | 20 - 40 | depth of the mast socket in the castle |
| mast_clear | 0.3 | 0.1 - 0.5 | clearance of the mast in its socket (on the mast) |
| sail_w | 96 | 80 - 120 | sail width between the yards' ends |
| sail_h | 96 | 80 - 110 | sail height between the yards |
| sail_t | 2.4 | 1.6 - 3.2 | sail thickness |
| stripe_h | 28 | 15 - 40 | height of the blue stripe |
| flag_w | 36 | 30 - 50 | flag width |
| flag_h | 24 | 20 - 35 | flag height |
| flag_t | 2.0 | 1.6 - 3.0 | flag thickness |
| flag_clear | 0.2 | 0.1 - 0.4 | clearance of the flag in the mast slot (on the flag) |
| plank_x | 194 | castle_l + 10 - hull_l - fore_l - 10 | centre of the plank notches, both sides |
| plank_l | 70 | 50 - 90 | plank length out from the hull side |
| plank_w | 16 | 12 - 20 | plank width |
| plank_t | 4 | 3 - 5 | plank thickness; also the notch depth, so it sits flush with the rail |
| plank_hook_h | 8 | 5 - 12 | hook on the inner end, hanging down behind the bulwark |
| plank_clear | 0.3 | 0.1 - 0.5 | clearance of the plank in its notch (on the plank) |
| winch_x | 232 | fore deck | centre of the winch on the forecastle |
| winch_y | 38 | - | winch centre from the centre line, starboard |
| winch_hole_l | 8 | 6 - 12 | clip hole length (across the ship) |
| winch_hole_w | 4 | 3 - 6 | clip hole width (along the ship) |
| winch_hole_pitch | 33 | 25 - 40 | distance of the two clip holes |
| winch_skin_t | 2.0 | 1.6 - 3.0 | deck skin above the pockets; the clip latches under it |
| winch_pocket | 12 x 6 x 8 | - | pocket below each hole (l x w x depth); its roof is a short bridge |
| bow_eye_d | 4 | 3 - 6 | bow eye for the anchor string |

## Assumptions

- She fits in 110 x 110 mm when sitting. Atomi stated about 100 x 100, it is
  not measured; legs pointing forward can make her longer. `seat_l` and
  `seat_w` change the waist without redrawing.
- Clearances, not tested on a printed piece for this filament: mast 0.3,
  plank 0.3, flag 0.2, all on the small part. A clip for the winch latches
  under a 2.0 mm deck skin; the winch brief sets its own clearance.
- 45 degrees from vertical prints clean on the outer hull with this preset.
- The solid castle and forecastle on sparse infill stay within the brown
  refill; the slice reports the grams.
- White PLA is loaded although it is not in `stock.csv`.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| hull length, width | 298 x 145 mm | +- 0.5 |
| bunny sits in the waist with the mast in place, nothing pressed | yes | try |
| mast stands upright without wobble, pulls out by hand | yes | try |
| plank sits flush in either notch and holds when pressed down at its tip | yes | try |
| flag stays in the mast top | yes | try |
| plank seams visible on the hull and the decks | yes | look |
| printed without supports, no sagging under the round bottom | yes | look |
| sail and flag colours clean | yes | look |
