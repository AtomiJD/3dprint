# Print log - purge bin

One entry per print, newest first.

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
