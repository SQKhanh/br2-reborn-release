# Bloody Roar 2 Reborn (Releases)

> 🌐 **Language:** [Tiếng Việt](README.md) | **English**

Official binary releases of **Bloody Roar 2 Reborn** — a native PC client built with Rust + `wgpu` (HD rendering + Native PGXP, no ePSXe emulator required), reproducing 1:1 gameplay behavior of the EU release (`SLES_017.22`).

> **BYO-Disc Notice:** This repository distributes **client binaries only (`br2_app.exe`)**. No game disc images (`BR2RIP.bin`), PlayStation BIOS, or copyrighted assets are included. Users must supply their own legal `BR2RIP.bin` (EU `SLES_017.22`) image.

---

## 🎮 Current Features (`v0.2.0-offline`)

- **Complete Offline Modes 1:1:** Full `ARCADE` (including Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH`, and `CUSTOM → PRACTICE` (with COM Practice & custom options).
- **Low-End PC Optimizations:** Live render settings with 3 presets (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) and 9 toggles (`MSAA OFF/4X`, `Scale 1X/Native/2X`, `PGXP`, `Filter`, `VSync`, `Aspect 4:3/Stretch`, `Alt+Enter` fullscreen).
- **Upgraded `F1` Window (2 Tabs: `RENDER` + `CONTROLS`):** Press `F1` anytime to tweak graphics live (saved to `br2_settings.ini`) and remap all 14 PS1 buttons (saved to `br2_keymap.ini`) next to `br2_app.exe`.
- **`9` Key Fast-Forward (ePSXe-style):** Capped at `500 FPS` by default (configurable `300 / 500 / 800 / Unlimited` under `F1 → RENDER`), keeping audio and state synchronized.
- **HD Native Rendering + PGXP & 1:1 Audio:** Modern GPU rendering via `wgpu` with full SFX and BGM/XA playback directly from the disc image.
- **No Memory Card Required:** All 11 fighters and default audio settings are unlocked out of the box (optional `.mcr` save files placed next to `br2_app.exe` or inside `Save/` are still supported).

---

## 🚀 Quick Start

1. Download **`br2-reborn-v0.2.0-offline-win64.zip`** from **[Releases](../../releases)**.
2. Extract it to any folder (e.g., `D:\BR2-Reborn\`).
3. Place your **`BR2RIP.bin`** (EU `SLES_017.22`) **next to `br2_app.exe`** (or inside `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (or CD/BR2RIP.bin)
   ```
4. Launch **`br2_app.exe`** and enjoy all Offline modes.

---

## ⌨️ Default Controls

> Press **`F1`** anytime in-game to open the **2-tab `RENDER` / `CONTROLS`** window (saved to `br2_settings.ini` & `br2_keymap.ini`).

| Button / Shortcut | Default Key | Function |
| :--- | :--- | :--- |
| **Up / Down / Left / Right** | `Num5` / `Num2` / `Num1` / `Num3` | Movement / Menu navigation |
| **△ (Triangle)** | `Y` | Attack / △ |
| **○ (Circle)** | `U` | Beast / Confirm |
| **× (Cross)** | `H` | Kick / Cancel |
| **□ (Square)** | `J` | Punch |
| **R1** | `V` | Guard / R1 |
| **L1 / L2 / R2** | `Num4` | L1 / L2 / R2 |
| **START** | `P` | Pause / Open `PRACTICE MENU` |
| **SELECT** | `O` | Reset Practice state |
| **Render & Key Config** | `F1` | Open 2-tab `RENDER` + `CONTROLS` window |
| **Fast-Forward** | `9` | Toggle fast-forward (`500 FPS` default) |
| **Fullscreen** | `Alt + Enter` | Toggle Windowed / Fullscreen |

---

## ⭐ Support & Bug Reports

- If you enjoy the project, please leave a **Star ⭐** to support upcoming milestones (**Online Rollback Netcode**, **Gamepad/XInput**)!
- **Issues Welcome:** If you hit a crash, visual glitch, audio issue, input bug, or low-end performance problem, please open an **[Issue](../../issues)** with reproduction steps and system info.
- **Note:** This repository is binary-only (closed source) and **welcomes Issues only (no Pull Requests)**.
