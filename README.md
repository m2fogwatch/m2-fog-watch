# M-2 Fog Watch

Fog risk on the Islamabad to Lahore motorway (M-2) for the next 36 hours, with a live map and a "best time to leave" planner.

**Who it is for:** students, families and drivers who travel on the M-2 in winter, when fog closes the motorway.

## What it does
- Shows the M-2 on a map, coloured by fog risk at the hour you would reach each part of the road.
- Tells you whether to leave now, and the next good time to leave, in either direction.
- Checks the latest official airport reports (Islamabad and Lahore) and uses them when the forecast misses fog.

## How people use it
Open https://m2fogwatch.github.io/m2-fog-watch/ on any phone or laptop. No sign in. The page loads the latest forecast every time it opens.

It can also be installed as an app: on Android tap "Install app" (or browser menu › Add to Home screen); on iPhone use Safari's Share › Add to Home Screen.

## How it stays up to date
- The forecast loads live in the visitor's browser from Open-Meteo.
- A GitHub job (`.github/workflows/update-airports.yml`) fetches the official airport reports every hour and saves them as `metar.json`, so the site stays current even when nobody's laptop is on.

## Run it on a laptop (optional)
1. Open PowerShell in this folder.
2. Run: `powershell -ExecutionPolicy Bypass -File serve.ps1`
3. Open http://localhost:8765

## Data sources (all free)
- Forecast: Open-Meteo (visibility, humidity, temperature, dew point, wind), hourly.
- Live readings: official airport weather reports (METAR) for Islamabad (OPIS) and Lahore (OPLA) via aviationweather.gov.
- Map and road line: OpenStreetMap.

## Risk rule
- Under 200 m visibility: dense fog
- 200 m to 1 km: fog
- 1 to 3 km: caution
- Also caution when the air is fog-friendly: humidity at least 95%, temperature within 1 °C of the dew point, wind under 10 km/h

## Files
- `index.html`: the website
- `metar.json`: latest airport reports (updated hourly by GitHub)
- `serve.ps1`: optional local web server
- `manifest.webmanifest`, `sw.js`, `icon-192.png`, `icon-512.png`: make the site installable as an app
- `MISTAKES.md`: what the AI got wrong and how it was caught
- `CLAUDE.md`: project rules for Claude Code
