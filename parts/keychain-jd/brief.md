# Keychain "> jd_" with voxel logo

Ticket: 3dprint #1323
Status: agreed 2026-12-02

## Function

A keychain tag with the jdBasic voxel logo "> jd_" (concept B from
`brand/jdbasic/logos.jdb`): a flat black tag, each pixel of the logo a
separate raised cube. First merch item and test piece at the same time: it
shows whether separate voxels and the gaps between them print cleanly at real
size. Three variants with different voxel gaps go on one plate.

## Interfaces

| Mating part | Feature | Measured | Tool | Fit wanted |
|---|---|---|---|---|
| Key ring or lanyard | eyelet hole | open: wire or cord diameter | caliper | ring passes freely |

No other mating parts. The logo layout comes from `PIX_PROMPT`, `PIX_J`,
`PIX_D` and the cursor in `brand/jdbasic/logos.jdb`: 16 columns by 8 rows.

## Loads and environment

Pocket and key ring: pulled at the eyelet, rubbed against keys, occasional
sun in a car. No heat load beyond that; PLA is fine for a test piece.

## Material and print

- Filament: the ones loaded in the AMS, slots confirmed by Atomi 2026-12-02:
  tag in black `Bambu PLA Basic @BBL H3C` (slot 9), letter voxels in
  green `Generic PLA @BBL H3C` (slot 2), prompt and cursor in magenta
  `Bambu PLA Basic @BBL H3C` (slot 4; magenta is the keyword colour of the website
  theme)
- Nozzle and layer height: 0.4 mm, `0.16mm High Quality @BBL H3C`
- Orientation on the plate, and why: flat, tag bottom on the plate, voxels
  pointing up. The voxels need no support, their tops are the visible faces,
  and all colour changes happen in the voxel layers only.
- Supports: none
- Plate: Textured PEI (the tag back gets its texture)

## Parameters

| Name | Value | Allowed range | Meaning |
|---|---|---|---|
| vox_pitch | 3.2 | 2.4 - 4.0 | distance from one voxel to the next, mm |
| vox_gap | 1.2 | 0.8 - 1.6 | gap between neighbouring voxels; voxel size is vox_pitch - vox_gap |
| vox_h | 1.6 | 0.8 - 2.4 | height of the voxels above the tag |
| tag_t | 3.2 | 2.4 - 4.0 | tag thickness |
| tag_margin | 3.0 | 2.0 - 5.0 | tag edge to the outer voxels |
| tag_r | 4.0 | 1.0 - 8.0 | corner radius of the tag outline |
| eye_d | 4.5 | 3.5 - 6.0 | eyelet hole diameter |
| eye_wall | 2.5 | 2.0 - 4.0 | wall around the eyelet hole |
| chamfer_bottom | 0.4 | 0.2 - 0.6 | bottom edge chamfer against elephant foot |

The test plate carries three tags with `vox_gap` 0.8, 1.2 and 1.6, everything
else equal. Logo area at the defaults: 16 x 3.2 - 1.2 = 50.0 mm by
8 x 3.2 - 1.2 = 24.4 mm; the tag about 66 x 30.4 mm with the eyelet on the
left.

## Assumptions

- Green in slot 2 is set up in Bambu Studio as Generic PLA; the stock list
  has only PLA Basic Bambusgruen. Either preset prints at PLA temperatures.
- `eye_d` 4.5 mm, agreed by Atomi; the key ring is not measured.
- A `vox_gap` of 0.8 mm (two line widths) stays open without strings; this is
  what the three variants test.

## Acceptance

| Check | Target | Tolerance |
|---|---|---|
| tag outline | 66.0 x 30.4 mm | +- 0.2 |
| tag thickness, voxel height | 3.2 mm, 1.6 mm | +- 0.1 |
| voxel size, per variant | vox_pitch - vox_gap | +- 0.15 |
| gaps | open down to the tag surface, no strings or bridges | visual, all 30 voxels and the cursor bar |
| colours | no green on black or magenta, no black on the voxel tops | visual |
| eyelet | key ring passes | try |
| logo reads "> jd_" from arm's length | yes | look |
