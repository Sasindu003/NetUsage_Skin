# Rainmeter Download Monitor (`v1.0.0`)

A lightweight Rainmeter skin that displays real-time download speed and cumulative download usage, with automatic 15-minute and manual logging to `UsageHistory.txt`.

## Features
- **Real-time Download Speed & Total:** Uses Rainmeter's `NetIn` measure (`Download` and `TotalDownload`).
- **Automatic Logging:** Logs data usage every 15 minutes (`15-Min Auto`) to `UsageHistory.txt`.
- **Manual Reset & Log:** Middle-click or use the right-click context menu to save the current session and reset stats.
- **Quick Task Manager Access:** Left-click to open Windows Task Manager.

## Quick Controls

![Quick Controls](controls.jpg)

- **Left-Click:** Open Windows Task Manager.
- **Middle-Click:** Log current session and reset stats.
- **Right-Click → Custom skin actions:**
  - `Log & Reset Data Usage` — Save current usage to `UsageHistory.txt` and reset stats.
  - `View Usage Log` — Open `UsageHistory.txt`.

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
- `Logger.lua` — Lua script handling 15-minute intervals, byte formatting, and `UsageHistory.txt` logging.
- `UsageHistory.txt` — Log file storing timestamped usage records.
- `controls.jpg` — Quick controls preview image.
