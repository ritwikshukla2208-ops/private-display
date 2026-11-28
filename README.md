# Private Display

Automatic multi-monitor screen privacy blur and real-time facial tracking for Windows laptops.

## Features
- Automatically blurs your primary laptop display and extended monitor when you look away or step out of camera view, and restores screens immediately when you look back.
- **Minimal Desktop UI**: Compact left camera view showing your face breakdown, a right-hand details card for head degrees and facial movements, and a bottom adjustment bar.
- **Interactive Angle Sliders & Saved Settings**: Left-click and drag the **Left**, **Right**, **Up**, and **Down** slider bars (`5°–90°`), adjust blur/display options, and click **Save Settings** to store `privacy_settings.json` directly in your folder for future runs.
- Default viewing range: `30°` left, `70°` right, `75°` up, `85°` down (with one-click **Reset Defaults**).
- Auto-detects your built-in laptop webcam.

## Quick Start (Windows)

### Option 1: Standalone App (`.exe`)
Download **`PrivateDisplay.exe`** from the latest GitHub Release and double-click it to launch immediately.

### Option 2: Smart Auto-Setup Launcher (`.bat`)
1. Download or clone this repository.
2. Double-click **`Start_Privacy_System.bat`**.
3. It checks your system for required components (Visual C++ Redistributable, Python 3.11 runtime/packages, AI model, and camera), asks your permission (`Y/N`) before downloading anything missing, and launches automatically once ready.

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
