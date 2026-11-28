# Private Display

Automatic multi-monitor screen privacy blur and real-time facial tracking for Windows laptops.

## Features
- Automatically blurs your primary laptop display and extended monitor when you look away or step out of camera view, and restores screens immediately when you look back.
- **Minimal Desktop UI**: Compact left camera view showing your face breakdown, a right-hand details card for head degrees and facial movements, and a bottom adjustment bar.
- **Interactive Angle Sliders & Saved Settings**: Left-click and drag the **Left**, **Right**, **Up**, and **Down** slider bars (`5°–90°`), adjust blur/display options, and click **Save Settings** to store `privacy_settings.json` directly in your folder for future runs.
- Default viewing range: `30°` left, `70°` right, `75°` up, `85°` down (with one-click **Reset Defaults**).
- Auto-detects your built-in laptop webcam.

## Quick Start (Windows)

### Option 1: Full Windows Setup Installer (Recommended)
1. Download **`PrivateDisplaySetup.exe`** from the latest GitHub Release.
2. Double-click **`PrivateDisplaySetup.exe`**, pick your install folder (`C:` Recommended, `C:\Program Files`, `D:\`, or any custom folder), and click **Install**.
3. Setup installs the app, legal notices (`LICENSE.txt`, `EULA.txt`, `THIRD_PARTY_NOTICES.txt`), **`Uninstall.exe`** inside the install folder (and Windows Installed Apps), and creates a **Private Display** shortcut on your Desktop.

### Option 2: Standalone App or Smart `.bat` Launcher
- Download **`PrivateDisplay.exe`** directly from Releases to run without installing, **or** clone this repository and double-click **`Start_Privacy_System.bat`** (checks requirements, asks permission `Y/N`, downloads missing pieces, and launches automatically).

## Controls
- `P` — Pause / resume privacy blur
- `R` — Calibrate current sitting angle as center (`0°`)
- `C` — Reset calibration
- `V` — Toggle telemetry sidebar
- `M` — Cycle webcam preview background (`Live` / `Dim` / `Face-Only`)
- `T` — Toggle full face mesh overlay
- `+` / `-` — Adjust blur intensity (`1–5`)
- `Q` / `Esc` — Quit and restore all screens

## Command-Line Options
```bat
PrivateDisplay.exe --full --camera auto
```
- `--headless` — Run in background without preview window (`Ctrl+C` to stop)
- `--left-deg`, `--right-deg`, `--up-deg`, `--down-deg` — Customize angle thresholds
- `--blur-strength 1..5` — Set blur intensity (`default: 4`)
- `--camera 0|1|auto` — Select webcam device
