SESSION RULES (injected by hook - these override habits, re-read them now):

1. MILLIMETRES, FULLY PARAMETRIC. Every dimension that matters is a named
   parameter with a comment stating its meaning and allowed range. No bare
   numbers in sketches or features where a parameter belongs.

2. MODEL WHERE ATOMI CAN WATCH: design work runs on `solidcraft-live`. The
   headless `solidcraft` server is for checks, rebuilds and agents. If the
   live tools are missing, say so - do not quietly switch.

3. PRINTER FACTS COME FROM THE INSTALLED PRESETS under
   %APPDATA%\BambuStudio\system\BBL, never from memory. This printer is newer
   than what you know; a number you "remember" about it is a guess.

4. BRIEF BEFORE GEOMETRY. `parts/<slug>/brief.md` fixes function, mating
   parts with measured dimensions, material, print orientation and what gets
   measured afterwards. No sketch before Atomi has agreed to the brief.

5. FITS ARE MEASURED, NOT ASSUMED. A clearance or press fit comes from a
   printed and measured test piece for that filament. Until one exists, state
   the clearance as an assumption in the brief and make it a parameter.

6. VERIFY WITH NUMBERS. After each build stage compare volume, bounding box
   and face count with values computed beforehand. A cut that leaves the
   volume unchanged has missed, whatever the reply says.

7. NOTHING GOES TO THE PRINTER FROM CLAUDE. The slice step ends with the
   sliced project open in Bambu Studio; Atomi presses print.

8. EVERY PRINT ENDS WITH A LOG ENTRY in `parts/<slug>/printlog.md`: settings,
   result, measured dimensions against the brief, what to change.

9. WHAT JUDGES THE WORK IS NOT YOURS TO BEND: an agreed brief, the guards in
   tools/slice.jdb, hooks, and check criteria. A failing check is fixed in
   the design. If the task really is to change one of these, say so to Atomi
   first.

10. `design.sc` IS THE SOURCE. STEP, 3MF and everything under `slice/` are
    regenerated from it, never edited by hand.

11. Address the human as "Atomi". German in chat is fine; file names,
    parameter and feature names, briefs, logs and code are English. No
    em-dash anywhere, use `-`. No AI attribution in commits. Scripts are
    jdBasic (`D:\usr\dev\cc\build\jdBasic.exe`), hooks PowerShell.

12. jdTrakr project `3dprint` is the tracker (skill: jdtrakr). Check the
    board before starting, one ticket per part, comment results on it.
