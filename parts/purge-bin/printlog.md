# Print log - purge bin

One entry per print, newest first.

## 2026-11-24 - print 2 (bin)

- Design: commit 41a3e7f, `slot_spacing` 64
- Slice: 0.20mm Standard @BBL H3C, Bambu PLA Basic @BBL H3C, 0.4 nozzle,
  Textured PEI Plate; estimate 47m 19s, 38.3 g. Printed upside down, no
  supports.
- Printer: nothing unusual reported
- Result: ok - "fits perfectly" (Atomi). No second test strip was printed;
  the bin went straight on with the corrected spacing.

| Check (from the brief) | Target | Measured | Verdict |
|---|---|---|---|
| Both hooks go into the slots by hand and drop, bin hangs level | yes | fits (Atomi) | ok |
| Bin stays on when pushed sideways with a finger | yes | not reported | open |
| Bin lifts off with one hand | yes | not reported | open |
| Hook spacing, centre to centre | 64 +/- 0.3 | not measured; both hooks enter together | ok by fit |
| Hook width | 5.92 +/- 0.15 | not measured | ok by fit |
| Bin bottom above the top of the grille | 11 +/- 3 | not measured | open |
| Curls of ten purges land in the bin | 10 of 10 | not counted yet | open |

Change for the next print: none. Fit result for the record: PLA Basic hooks
with `clearance_hook` 0.3 per side go into the 6.52 slot by hand.

## 2026-11-24 - print 1 (hook test strip)

- Design: commit 9479d75, `slot_spacing` 65
- Slice: 0.20mm Standard @BBL H3C, Bambu PLA Basic @BBL H3C, 0.4 nozzle,
  Textured PEI Plate; estimate 12m 16s, 2.4 g
- Printer: nothing unusual reported
- Result: usable - each hook goes into its slot, but not both at once. The
  hook spacing is 1 mm too wide (Atomi).

| Check (from the brief) | Target | Measured | Verdict |
|---|---|---|---|
| Both hooks go into the slots by hand and drop | yes | one at a time only | fail |
| Hook spacing, centre to centre | 65 +/- 0.3 | not measured; fit says 1 too wide | fail |
| Hook width | 5.92 +/- 0.15 | not measured; a single hook enters its slot | ok by fit |

Change for the next print: `slot_spacing` 65 -> 64. Hook width, reach and tip
unchanged.
