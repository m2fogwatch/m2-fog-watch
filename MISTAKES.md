# Mistakes log: what the AI got wrong, and how it was caught

Built with Claude Code on 5 December 2026. Each entry: what went wrong, how it was found, how it was fixed.

## 1. The route left the motorway
- **What happened:** To draw the M-2, Claude asked a free routing service for a road through four points. One point was Pindi Bhattian town, which is off the motorway, so the line made a detour into the town and back. A second small loop appeared near Kallar Kahar.
- **How it was caught:** Reading the list of route coordinates, two points jumped away from the road and came back.
- **Fix:** Removed the two detour points. The line now follows the motorway.

## 2. The trip was 34 km too short
- **What happened:** The first version said Islamabad to Lahore is 333 km. The real M-2 is about 367 km.
- **How it was caught:** Compared the page's total with the known length of the motorway.
- **Why:** The map line is simplified (29 points), so it cuts across curves.
- **Fix:** Distances are scaled to the real 367 km road length, so the "you pass this checkpoint at" times are realistic.

## 3. The free forecast missed real fog (the most important one)
- **What happened:** On 5 Dec 2026 at 15:00 (Pakistan time), the forecast model said visibility at Islamabad airport was 2.2 km. The official airport weather report (METAR, OPIS) said **500 m, fog with light rain, temperature equal to dew point (12/12 °C)**. Lahore airport reported **1,500 m** while the model said **6.5 km**.
- **How it was caught:** Checked one number by hand against an independent, official source.
- **Fix:** The page and the WhatsApp alert now read live airport reports for Islamabad and Lahore. If an airport sees worse visibility than the model, that value is used at the nearest checkpoint for the next 2 hours. The page shows both numbers so the user can see the difference.
- **Lesson:** A model forecast is not the same as what is happening outside. Missing fog is the dangerous mistake, so the tool now leans toward the real measurement.

## 4. The WhatsApp message disagreed with the web page
- **What happened:** After fix 3, the page said "Better to wait: fog on the way", but the WhatsApp test message still said "Good time to leave: Sat 15:00".
- **How it was caught:** Ran the alert in test mode and compared it with the page at the same moment.
- **Fix:** The alert script now applies the same airport rule before writing its advice. Both now say the next good time to leave Islamabad is 18:00.

## 5. Browser blocked the airport data
- **What happened:** The page could not fetch airport reports directly; the browser blocked the request.
- **How it was caught:** Tested the request in the browser and it failed.
- **Fix:** The small local server (`serve.ps1`) fetches the airport reports and passes them to the page.

## Known limits (not fixed)
- Checkpoint coordinates are approximate (nearest point on the simplified line to each interchange).
- Only two airports are used for live readings; the middle of the motorway (Salt Range, Kallar Kahar) relies on the forecast.
- Average speed is fixed at 100 km/h.
- This is a forecast tool, not an official closure notice. NHMP (130) is the authority.
