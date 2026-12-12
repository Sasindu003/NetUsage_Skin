# Rainmeter Network Usage Monitor (`v1.2.0`)

A lightweight Rainmeter skin that displays real-time combined (upload + download) network speed and per-network cumulative usage, with automatic 15-minute, network-switch, and manual logging to `UsageHistory.txt`.

## Features
- **Real-time Combined Speed & Per-Network Total:** Uses Rainmeter's `NetTotal` measure (`NetSpeed` and `TotalUsage`) alongside `WiFiStatus` (`MeasureWiFi`) to track combined upload and download usage per Wi-Fi SSID (or `Offline/Wired`).
- **Persistent Network Totals:** Saves per-network totals to `NetworkTotals.txt` every 60 seconds and on log/reset/network switch.
- **Automatic Logging:** Logs data usage every 15 minutes (`15-Min Auto`) and when switching networks (`Network Switch`) to `UsageHistory.txt`.
- **Manual Reset & Log:** Middle-click or use the right-click context menu to save the current network's session and reset its total.
- **Quick Task Manager Access:** Left-click to open Windows Task Manager.

## Quick Controls

![Quick Controls](controls.jpg)

- **Left-Click:** Open Windows Task Manager.
- **Middle-Click:** Log current network session and reset its total.
- **Right-Click → Custom skin actions:**
  - `Log & Reset Current Network` — Save current network usage to `UsageHistory.txt` and reset its total.
  - `View Usage Log` — Open `UsageHistory.txt`.
  - `View Saved Network Totals` — Open `NetworkTotals.txt`.

## How to Setup on PC
1. **Install Rainmeter:** Download and install [Rainmeter](https://www.rainmeter.net/) (Windows).
2. **Copy Skin Files:** Place the `Download` folder into your Rainmeter Skins directory:
   ```text
   C:\Users\<YourUsername>\Documents\Rainmeter\Skins\Download\
   ```
3. **Refresh Rainmeter:** Right-click the Rainmeter tray icon and select **Refresh all**.
4. **Load the Skin:** Open **Manage Rainmeter**, navigate to `Download\Download.ini`, and click **Load**.

## Files
- `Download.ini` — Main Rainmeter skin configuration.
- `Logger.lua` — Lua script handling per-network tracking, 15-minute/network-switch logging, byte formatting, and `NetworkTotals.txt` persistence.
- `UsageHistory.txt` — Log file storing timestamped usage records.
- `NetworkTotals.txt` — Stores persistent cumulative combined (Up + Down) totals per network.
- `controls.jpg` — Quick controls preview image.
