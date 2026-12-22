# Rainmeter Network Usage Monitor (`v1.3.1`)

A Rainmeter skin that tracks combined upload + download speed and per-network (Wi-Fi SSID) data usage, with a streamlined font color toggle.

## What's New in `v1.3.1`
- **Single Font Color Toggle:** Replaced the separate `"Font Color: White"` and `"Font Color: Black"` context menu items with a single `"Toggle Black/White Font"` option.
- **Lua-Powered Theme Toggle:** Added `ToggleFontColor()` in `Logger.lua` to inspect the current `FontColor`, switch between Black and White, persist the values, and redraw meters.

## Features
- Real-time combined network speed (`NetTotal`) and per-network cumulative total.
- Per-network Wi-Fi SSID detection (`WiFiStatus`) with `"Offline/Wired"` fallback.
- Persistent per-network totals (`NetworkTotals.txt`) and session logging (`UsageHistory.txt`).
- One-click Black/White font color toggle in the context menu.

## Quick Controls

![Quick Controls](controls.jpg)

- **Left-Click:** Open Windows Task Manager.
- **Middle-Click:** Log and reset the current network's counter.
- **Right-Click → Custom skin actions:**
  - `Log & Reset Current Network` — Save current network usage and reset its counter.
  - `View Usage Log` — Open `UsageHistory.txt`.
  - `View Saved Network Totals` — Open `NetworkTotals.txt`.
  - `Toggle Black/White Font` — Switch between Black and White text.

## How to Setup on PC
1. **Install Rainmeter:** Download and install [Rainmeter](https://www.rainmeter.net/) (Windows).
2. **Copy Skin Files:** Place the `Download` folder into your Rainmeter Skins directory:
   ```text
   C:\Users\<YourUsername>\Documents\Rainmeter\Skins\Download\
   ```
3. **Refresh Rainmeter:** Right-click the Rainmeter tray icon and select **Refresh all**.
4. **Load the Skin:** Open **Manage Rainmeter**, navigate to `Download\Download.ini`, and click **Load**.

## Files
- `Download.ini` — Skin configuration calling `ToggleFontColor()`.
- `Logger.lua` — Per-network tracking, logging, and `ToggleFontColor()` implementation.
- `NetworkTotals.txt` — Saved byte totals per SSID.
- `UsageHistory.txt` — Timestamped usage history log.
- `controls.jpg` — Quick controls preview image.
