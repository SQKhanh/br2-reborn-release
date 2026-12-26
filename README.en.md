# Bloody Roar 2 Reborn (Releases)

> 🌐 **Language:** [Tiếng Việt](README.md) | **English**

Official binary releases of **Bloody Roar 2 Reborn** — a native PC client built with Rust + `wgpu` (HD rendering + Native PGXP, no ePSXe emulator required), reproducing 1:1 gameplay behavior of the EU release (`SLES_017.22`).

> **BYO-Disc Notice:** This repository distributes **client binaries only (`br2_app.exe`)**. No game disc images (`BR2RIP.bin`), PlayStation BIOS, or copyrighted assets are included. Users must supply their own legal `BR2RIP.bin` (EU `SLES_017.22`) image.

---

## 🎮 Current Features (`v0.1.0-practice`)

- **`CUSTOM → PRACTICE` Mode:** Character select, stage select, combo practice, `O` (`SELECT`) to reset state, `P` (`START`) to open `PRACTICE MENU` (`RESUME` / `QUIT`).
- **HD Native Rendering + PGXP:** Modern GPU rendering via `wgpu` with sharper visuals and reduced PS1 polygon wobble.
- **1:1 Audio:** Full SFX and BGM/XA playback directly from the disc image.
- **Standalone Key-Config Window (`F1`):** Press `F1` anytime to open the 14-button controller remapper; saves automatically to `br2_keymap.ini` next to `br2_app.exe`.
- **No Memory Card Required:** All 11 fighters and default audio settings are ready out of the box (optional `.mcr` save files placed next to `br2_app.exe` or inside `Save/` are still supported).

---

## 🚀 Quick Start

1. Download **`br2-reborn-v0.1.0-practice-win64.zip`** from **[Releases](../../releases)**.
2. Extract it to any folder (e.g., `D:\BR2-Reborn\`).
3. Place your **`BR2RIP.bin`** (EU `SLES_017.22`) **next to `br2_app.exe`** (or inside `CD\BR2RIP.bin`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── BR2RIP.bin          (or CD/BR2RIP.bin)
   ```
4. Launch **`br2_app.exe`**.
5. From the Main Menu, select **`CUSTOM`** → **`GAME START (PRACTICE)`**.

---

## ⌨️ Default Controls

> Press **`F1`** anytime in-game to remap all 14 buttons (saved to `br2_keymap.ini`).

| PS1 Button | Default Key | Practice Shortcut |
| :--- | :--- | :--- |
| **Up / Down / Left / Right** | `Num5` / `Num2` / `Num1` / `Num3` | Movement / Menu navigation |
| **△ (Triangle)** | `Y` | Attack / △ |
| **○ (Circle)** | `U` | Beast / Confirm |
| **× (Cross)** | `H` | Kick / Cancel |
| **□ (Square)** | `J` | Punch |
| **R1** | `V` | Guard / R1 |
| **L1 / L2 / R2** | `Num4` | L1 / L2 / R2 |
| **START** | `P` | Open `PRACTICE MENU` (`RESUME` / `QUIT`) |
| **SELECT** | `O` | Reset Practice state |
| **Key Config** | `F1` | Open standalone key-remapping window |

---

## ⭐ Support & Bug Reports

- If you enjoy the project, please leave a **Star ⭐** to support upcoming modes (`ARCADE`, `VS 2P`, `Online Rollback Netcode`)!
- **Issues Welcome:** This early release focuses on `PRACTICE` mode. If you hit a crash, visual glitch, audio issue, or input bug, please open an **[Issue](../../issues)** with reproduction steps and system info.
- **Note:** This repository is binary-only (closed source) and **welcomes Issues only (no Pull Requests)**.
