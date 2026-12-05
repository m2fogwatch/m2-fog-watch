# CLAUDE.md

## Project
M-2 Fog Watch: fog risk and best departure time on the Islamabad to Lahore motorway, with a daily WhatsApp alert.

## Rules
- Never invent weather numbers. If a source is missing, show "No data", never "Clear".
- Missing fog is the dangerous error. When the forecast and a real measurement disagree, use the worse one.
- The web page (index.html) and the alert (fog-alert.ps1) must use the same checkpoints, distances and risk rule. Change both together.
- Every number shown must name its source (Open-Meteo forecast or airport METAR).
- Never put the WhatsApp API key in code. It lives only in alert-config.json, which is private.
- No dashes in user-facing text.

## How to check
- Run serve.ps1, open http://localhost:8765, and confirm the "Live airport check" shows both airports.
- Run fog-alert.ps1 -DryRun and confirm its advice matches the page for the same hour.
- Compare one visibility value with the latest OPIS METAR by hand.
