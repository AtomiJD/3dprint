# Continue here

Paused 2026-12-03, Atomi continues at the weekend. Delete or rewrite this
note once the items are done.

## Pirate ship (#1355, doing)

State: brief agreed (0484cdb), design done and exported (c72af4a):
`parts/pirate-ship/design.sc`, `export/pirate-ship.step`,
`export/pirate-ship.3mf` (objects Hull, Ship_mast, Ship_flag, Plank,
Plank (2)). Live tab in SolidCraft: `pirate-ship`. Parameter extremes build
without errors. Ticket has a comment with the result.

Single-filament slice check (`slice/`, not committed): one plate,
10h 8m, 631 g, no supports. Bambu warns: "It seems object Hull has floating
cantilever. Please re-orient the object or enable support generation."

Open, in this order:

1. Atomi looks at the model. Answer his feedback first.
2. Find the "floating cantilever" in the slice preview. Suspected: the latch
   ledges of the winch pockets under the forecastle deck skin (1-2 mm, about
   z 70-72). If it is something else, fix it in the design, not with supports.
3. Brief changes, only with Atomi's yes, noted under the status line:
   - add the design-only parameters: bow_r 60, knuckle_r 30, plank_hook_t 3,
     sail_top_gap 42, yard_w 6, flag_slot_l 10, part_spacing 8, and the
     split of winch_pocket into winch_pocket_l/w/d
   - plate layout: everything fits on one plate (brief says two)
   - bow rake is only the bilge chamfer (rounder, more upright bow than the
     sketch); mast_x 80 (12 mm further aft than the sketch); fore deck seams
     stop at the curved bulwark
   - brief says flag_t 2.0, model uses flag_pt 1.6 for the flag plate: check
     and settle
4. Slice handover: open `parts/pirate-ship/slice/pirate-ship.sliced.3mf` in
   Bambu Studio (or re-slice after changes); Atomi assigns colours (assumed
   slots: brown 1, white 3, Marineblau 5, black 9, orange 7, green 2) and
   presses print.
5. After the print: entry in `parts/pirate-ship/printlog.md` against the
   acceptance table, then ticket to review.

Later, one ticket each when Atomi wants them: winch (clips into the two
holes, own clearance), cannon, treasure chest, anchor (string through the
bow eye, 4 mm).

## Keychain (#1323, doing)

- printlog entry with measurements
- brief: vox_gap default 0.8
- production plate

## Git

Not pushed (push only when Atomi says so): 53713c9, 522cb5b, bc393ed,
c937ed6, b8061f4, 428643e, 4c223bb, 8e95c6e, 0484cdb, c72af4a, plus the
commit that adds this note.
