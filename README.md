# LoL Coach

A League of Legends coach for Windows: small focus reminders in game, item help in base, and a coach after every game. It only reads Riot's own local game data; nothing hooks into the game.

## Install

1. Download **[Install-LoL-Coach.bat](https://github.com/trutleai-hub/lol-coach-updates/releases/download/install/Install-LoL-Coach.bat)**.
2. Double-click it. If Windows says "Windows protected your PC", click **More info → Run anyway** (the app isn't signed).
3. It downloads the app (about 160 MB), installs it, adds Start menu and desktop shortcuts, and starts it. Look for the gold icon in the tray, bottom right.

After that, LoL Coach updates itself: **Settings → Updates**.

Already have LoL Coach? Running the installer updates it in place. Your games and settings are kept.

## Remove

Quit LoL Coach from the tray, then delete `%LOCALAPPDATA%\Programs\LoL Coach` and the two shortcuts. Your games are in its `data` folder, so copy that first if you want to keep them.

Needs Windows 10 or 11 and the League client.

---

What's in here:

- `download/Install-LoL-Coach.bat` – the installer (full download, new installs). Same file as on the [Download release](https://github.com/trutleai-hub/lol-coach-updates/releases/tag/install).
- `updates/` – the newest update for apps that are already installed. You don't need it: the app gets it itself.
- `latest.json` – which update is newest (read by the app).
