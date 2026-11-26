# Print log - star bowl

One entry per print, newest first.

## 2026-11-26 - print 1

- Design: commit 267b93f (`rim_diameter` 160, `foot_scale` 0.70, `twist` 10)
- Slice: 0.20mm Standard @BBL H3C, Bambu PLA Silk+ @BBL H3C (pink),
  0.4 nozzle, Textured PEI Plate; estimate 1h 18m, 43 g. No supports.
- Printer: nothing unusual reported
- Result: ok - in use, filled with 101 lucky stars, and the princess loves
  it (Atomi, photo `tmp/Stern.jpeg`, not in the repo).

| Check (from the brief) | Target | Measured | Verdict |
|---|---|---|---|
| Size from the centre to a tip | 75.1 +/- 0.5 | not measured; next to a ruler in the photo the bowl is about 15 cm across | ok by eye |
| Height | 30 +/- 0.3 | not measured | open |
| Stands flat on the table, does not rock | yes | no complaint, not reported explicitly | open |
| Outside wall without sagging loops or drooping at the ridges | yes | not visible in the photo (top view); rim and inside walls look clean | open |
| A paper star pushed into a tip comes out with one finger | yes | not reported | open |
| The princess approves | yes | loves it | ok |

Corrections from this print:

- A lucky star is 14 across and 7 high, not 6 x 3 as first estimated.
- Capacity: 101 stars fill the bowl loosely to about the rim. The estimate
  "well over a thousand" was wrong by a factor of ten, because it used the
  wrong star size.

Change for the next print: none asked for. For a bowl that holds more,
`bowl_height` and `rim_diameter` are the parameters to raise.
