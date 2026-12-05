# Viva notes: M-2 Fog Watch

## 1. The problem (30 seconds)
Every December and January, fog closes the M-2 between Islamabad and Lahore. Students going home, families and drivers get stuck for hours or drive into dangerous visibility. The official closure notice comes when the road is already closed. People need to know the night before: when is it safe to leave?

## 2. What I built (1 minute)
- A live map of the M-2, coloured by fog risk at the hour you would actually reach each part of the road.
- A "Should I leave now?" answer and a 36 hour strip showing the best departure times, in both directions.
- A live check against official airport weather reports in Islamabad and Lahore.
- A public website anyone can open on their phone, updated automatically every hour.

## 3. How it works (simple version)
1. Free forecast data (Open-Meteo): visibility, humidity, temperature, dew point and wind, every hour, at 10 checkpoints from Islamabad to Lahore.
2. A rule turns that into risk: under 200 m is dense fog, 200 m to 1 km is fog, 1 to 3 km is caution. Air that is almost saturated (humidity 95%+, temperature within 1 °C of the dew point, light wind) is also flagged, because models often miss this kind of fog.
3. For each possible departure time, the tool works out when you reach each checkpoint (100 km/h on a 367 km road) and takes the worst risk you would meet.
4. Live airport reports (METAR) correct the forecast when real visibility is worse.

## 4. Marking criteria
- **Complexity:** two live data sources, a map, time-based route simulation for 36 departure hours in two directions, a correction step using real measurements, and an automated hourly data job on GitHub.
- **Relevance:** fog season is now, on a motorway many NUST students use. Climate, traffic and maps together.
- **Utility:** answers one practical question: "When should I leave?" It is a public link anyone can open on their phone, with no app or sign in.

## 5. The number I checked by hand
On 5 Dec 2026 at 15:00, the forecast said 2.2 km visibility at Islamabad airport. The official airport report said **500 m with fog**. Lahore: forecast 6.5 km, airport 1,500 m. That is why the tool now uses the airport readings. (Run the check again on viva day and quote the new numbers.)

## 6. What the AI got wrong (see MISTAKES.md)
1. The road line made a detour off the motorway. I removed the wrong points.
2. The distance came out 34 km too short. Scaled to the real 367 km.
3. The forecast missed real fog. Added live airport readings.
4. The browser blocked the airport data. Fixed with an hourly GitHub job that saves it for the site.

## 7. Demo script (3 minutes)
1. Open the page. Read the "Should I leave now?" answer.
2. Point to the live airport check: "the forecast said X, the airport says Y, so the map trusts the airport."
3. Drag the slider to early morning: show the route turning orange or red near Kallar Kahar (Salt Range).
4. Switch direction to Lahore → Islamabad.
5. Open the public link on your phone to show anyone can use it.
6. Open MISTAKES.md and explain mistake 3.

## 8. Likely questions
- **Why not Google Maps traffic?** It needs a paid account. Fog is the real cause of M-2 closures in winter, so I focused on that.
- **How accurate is it?** It is a forecast. That is why I added real airport readings, and why it tells people to check NHMP 130.
- **What would you add next?** WhatsApp alerts for subscribers, more live sensors along the middle of the road, and NHMP closure updates.
- **Where did the data come from?** Open-Meteo (forecast), aviationweather.gov (airport reports), OpenStreetMap (map). All free.
- **What did you do and what did Claude do?** I chose the problem, set the rules (never show "clear" when data is missing, trust the worse number), checked the numbers by hand and caught the mistakes. Claude Code wrote the code.
