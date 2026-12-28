# Bloody Roar 2 Reborn (Releases)

> 🌐 **Language:** [Tiếng Việt](README.md) | **English**

Official binary releases of **Bloody Roar 2 Reborn** — a native PC client (HD rendering + PGXP, no ePSXe emulator required), reproducing 1:1 gameplay behavior of the EU release.

> **BYO-Disc Notice:** This repository distributes **client binaries only (`br2_app.exe`)**. No game disc images (`BR2RIP.bin`), PlayStation BIOS, or copyrighted assets are included. Users must supply their own legal `BR2RIP.bin` (EU) image.

---

## 🎮 Current Features (`v0.3.1-lan`)

- **Integrated Single-File Launcher (`br2_app.exe`):** Clean GUI launch (no black console window), automatic intro/splash skip straight to the Main Menu (keeps the *"BLOODY ROAR TWO!"* callout; toggleable via `F1` → `SKIP INTRO`), **Maximize (`□`)** button on both Launcher and Game windows, resizable Launcher borders, and 5 `4:3` window presets (`800×600` to `1600×1200`) in `F1`.
- **2P LAN Versus + Live Spectators:**
  - Host a room, auto-discover LAN rooms, or connect directly by IP with customizable port (default `47220`).
  - Ready check for both fighters, `P1 ↔ P2` side swap, Fighter ↔ Spectator seat switching, and host-as-spectator support to run matches for two other players.
  - Spectators can join from match start or mid-match without causing hitches for the two fighters.
- **Upgraded Rollback Netcode for WiFi & Long-Distance / Unstable Links:**
  - More responsive inputs and smoother opponent motion under jitter, packet loss, or asymmetric latency; improved two-way delay consensus with automatic delay reduction during pauses when the link stabilizes.
  - Deduplicated, smoother audio during rollbacks.
  - **Auto** / **Manual** Rollback settings with inline help (`?`), plus a live network HUD via **`Delete`** (Ping, Jitter, Loss, Rollback, Bandwidth `KB/s`).
  - *(Note: Both fighters and spectators must update to `v0.3.1-lan` to join the same LAN room.)*
- **Complete Offline Modes 1:1:** Full `ARCADE` (including Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH`, and `CUSTOM → PRACTICE` (with COM Practice).
- **Low-End PC Optimizations & 2-Tab `F1` Window (`RENDER` + `CONTROLS`):** Live graphics presets (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) saved to `br2_settings.ini`, 14-button remapping saved to `br2_keymap.ini`, `9` key `500 FPS` fast-forward, `Alt + Enter` fullscreen, and high-DPI laptop support (`125%–200%`).
- **No Memory Card Required:** All 11 fighters, default audio levels, and P1/P2 combat controls work out of the box (optional `.mcr` save files next to `br2_app.exe` or inside `Save/` are still supported).

---

## 🚀 Quick Start

1. Download **`br2-reborn-v0.3.1-lan-win64.zip`** from **[Releases](../../releases)**.
2. Extract it to any folder (e.g., `D:\BR2-Reborn\`).
3. Place your **`BR2RIP.bin`** (EU) **next to `br2_app.exe`** (or inside `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (or CD/BR2RIP.bin)
   ```
4. Launch **`br2_app.exe`** to open the Launcher and jump into Offline or LAN Play.

---

## ⌨️ Default Controls

> Press **`F1`** anytime to open the **2-tab `RENDER` / `CONTROLS`** window (saved to `br2_settings.ini` & `br2_keymap.ini`).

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
| **Network HUD** | `Delete` | Toggle Ping, Jitter, Loss, Rollback, `KB/s` (LAN) |
| **Fast-Forward** | `9` | Toggle fast-forward (`500 FPS` default, Offline) |
| **Fullscreen** | `Alt + Enter` | Toggle Windowed / Fullscreen |

---

## ⭐ Support & Bug Reports

- If you enjoy the project, please leave a **Star ⭐** to support upcoming updates (**Online Internet Play**, **Gamepad/XInput**)!
- **Issues Welcome:** If you hit a crash, visual glitch, LAN/Rollback issue, audio bug, or low-end performance problem, please open an **[Issue](../../issues)** with reproduction steps and system info.
- **Note:** This repository is binary-only (closed source) and **welcomes Issues only (no Pull Requests)**.
