# Rainmeter Network Usage Monitor (`v1.3.0`)

A Rainmeter skin that tracks combined upload + download speed and per-network (Wi-Fi SSID) data usage, now with customizable font colors from the context menu.

## What's New in `v1.3.0`
- **Font Color Switcher:** Added `"Font Color: White"` and `"Font Color: Black"` options to the right-click context menu.
- **Persistent Theme Variables:** Uses `!WriteKeyValue` and `!SetVariable` to save `FontColor` and `FontColor2` across skin reloads.
- **Dynamic Meter Updates:** Enabled `DynamicVariables=1` on meters and escaped `&` as `&&` in `ContextTitle`.

## Features
- Real-time combined network speed (`NetTotal`) and per-network cumulative total.
- Per-network Wi-Fi SSID detection (`WiFiStatus`) with `"Offline/Wired"` fallback.
- Persistent per-network totals (`NetworkTotals.txt`) and session logging (`UsageHistory.txt`).
- Instant White/Black font color switching via right-click menu.

## Quick Controls

![Quick Controls](controls.jpg)

- **Left-Click:** Open Windows Task Manager.
- **Middle-Click:** Log and reset the current network's counter.
- **Right-Click → Custom skin actions:**
  - `Log & Reset Current Network` — Save current network usage and reset its counter.
  - `View Usage Log` — Open `UsageHistory.txt`.
  - `View Saved Network Totals` — Open `NetworkTotals.txt`.
  - `Font Color: White` / `Font Color: Black` — Switch text color.

## How to Setup on PC
1. **Install Rainmeter:** Download and install [Rainmeter](https://www.rainmeter.net/) (Windows).
2. **Copy Skin Files:** Place the `Download` folder into your Rainmeter Skins directory:
   ```text
   C:\Users\<YourUsername>\Documents\Rainmeter\Skins\Download\
   ```
3. **Refresh Rainmeter:** Right-click the Rainmeter tray icon and select **Refresh all**.
4. **Load the Skin:** Open **Manage Rainmeter**, navigate to `Download\Download.ini`, and click **Load**.

## Files
- `Download.ini` — Skin configuration with font color context menu actions.
- `Logger.lua` — Per-network tracking and `UsageHistory.txt` logging.
- `NetworkTotals.txt` — Saved byte totals per SSID.
- `UsageHistory.txt` — Timestamped usage history log.
- `controls.jpg` — Quick controls preview image.
