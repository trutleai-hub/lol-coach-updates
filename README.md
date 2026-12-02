# Trut Coach

A League of Legends coach for Windows: small focus reminders in game, item help in base, and a coach after every game. It only reads Riot's own local game data; nothing hooks into the game.

## Install

1. Download **[Trut-Coach.zip](https://github.com/trutleai-hub/lol-coach-updates/releases/download/install/Trut-Coach.zip)** (about 160 MB).
2. Right-click it → **Extract All**. Put the folder where you want to keep it (for example Documents).
3. Open the folder and start **Trut Coach.exe**. If Windows says "Windows protected your PC", click **More info → Run anyway** (the app isn't signed).
4. On the first start it adds Start menu and desktop shortcuts. Look for the gold icon in the tray, bottom right.

After that, Trut Coach updates itself: **Settings → Updates**. Your games and settings stay in its `data` folder.

Prefer it done for you? **[Install-Trut-Coach.bat](https://github.com/trutleai-hub/lol-coach-updates/releases/download/install/Install-Trut-Coach.bat)** downloads the same app into `%LOCALAPPDATA%\Programs\Trut Coach` and starts it (also updates an existing copy in place).

## Remove

Quit Trut Coach from the tray, then delete its folder (`%LOCALAPPDATA%\Programs\Trut Coach` if you used the installer) and the two shortcuts. Your games are in its `data` folder, so copy that first if you want to keep them.

Needs Windows 10 or 11 and the League client.

---

What's in here:

- `download/Install-Trut-Coach.bat` – the optional installer script. The full download (`Trut-Coach.zip`) and the same script are on the [Download release](https://github.com/trutleai-hub/lol-coach-updates/releases/tag/install).
- `updates/` – the newest update for apps that are already installed. You don't need it: the app gets it itself.
- `latest.json` – which update is newest (read by the app).
