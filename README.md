# Trut Coach

A League of Legends coach for Windows: small focus reminders in game, item help in base, and a coach after every game. It only reads Riot's own local game data; nothing hooks into the game.

## Install

1. Download **[Trut-Coach.zip](https://download.trutle-ai.workers.dev/Trut-Coach.zip)** (about 160 MB).
2. Right-click it → **Extract All**. Put the folder where you want to keep it (for example Documents).
3. Open the folder and start **Trut Coach.exe**. If Windows says "Windows protected your PC", click **More info → Run anyway** (the app isn't signed).
4. Look for the gold icon in the tray, bottom right.

After that, Trut Coach updates itself: **Settings → Updates**. Your games and settings are kept in `%APPDATA%\trut-coach`, not in the app's own folder.

## Remove

Quit Trut Coach from the tray, then delete its folder and any shortcuts to it. Your games and settings stay in `%APPDATA%\trut-coach`; delete that folder too if you don't want to keep them.

Needs Windows 10 or 11 and the League client.

---

What's in here:

- A copy of the full download (`Trut-Coach.zip`, can be a few versions behind the link above) is on the [Download release](https://github.com/trutleai-hub/lol-coach-updates/releases/tag/install).
- `updates/` – the newest update (the app's code, one file) for apps that are already installed. You don't need it: the app gets it itself.
- `latest-2.json` – which update is newest (read by the app from 0.5.00 on).
- `latest.json` – the same for older apps (0.4.x): it leads them to the step to the new app.
