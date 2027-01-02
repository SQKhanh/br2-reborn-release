# Bloody Roar 2 Reborn (Releases)

> 🌐 **Language:** [Tiếng Việt](README.md) | **English**

Official binary releases of **Bloody Roar 2 Reborn** — a native PC client (crisp HD rendering, no ePSXe emulator required), reproducing 1:1 gameplay behavior of the EU release.

> **BYO-Disc Notice:** This repository distributes **client binaries only (`br2_app.exe`)**. No game disc images, PlayStation BIOS, or copyrighted assets are included. Users must supply their own legal EU game disc image.

> 📱 **Android ARM64 Cross-Play Edition (PC ↔ Mobile):** [Download at `SQKhanh/br2-reborn-release-android`](https://github.com/SQKhanh/br2-reborn-release-android)

---

## 🎮 Current Features (`v0.8.2`)

- **PC Alt+Tab/F1 Stuck-Left Fix, Spectator Auto-Replay & Cleaner Replay Compatibility (`v0.8.2`):**
  - **Fixed PC Stuck-Left Movement on Returning to 3D Match:** eliminates characters walking left on their own after Alt+Tab, clicking outside the window, or opening/closing `F1` Settings.
  - **Automatic `.br2rep` Replay Saving for Spectators (PC & Android, Online & LAN):** saves full matches from start or from mid-match join, seamlessly continuing if promoted to a fighter seat; enabled by default with a `Auto-save Spectator Replay` toggle in Settings (`System`).
  - **Removed Redundant Replay Version Warnings:** no more yellow mismatch banners for compatible Replays (`v0.7.5` – `v0.8.2`) while keeping warnings for genuinely incompatible files.

- **`NET v18 · ONLINE v9` — 2-Phase Hot-Swap Overhaul, 3 Room Connection Modes, 1-Tap Disc Download & `PERF` HUD (`v0.8.1`):**
  - **2-Phase Hot-Swap & Anti-Desync:** synced 2-phase mid-match seat swapping across PC and Android (preserves bindings & Replays) eliminating Cross-Play & hot-swap desyncs; fixed clipped `SRV ...ms` ping text on compact PC screens / 125% DPI.
  - **Online/LAN Networking & 1-Tap Disc Setup:** pre-filled 1-tap default disc download link; 3 live-switchable Online room connection modes (`Auto P2P + Relay`, `P2P Only`, `Force Relay`); multi-address LAN copy (Invite Code / WAN / LAN with masked IP by default); platform (`PC`/`Mobile`) & network (`LAN`/`Wi-Fi`/`4G`) badges, health-bar-aligned nameplates with win-streak `★ NW` badges, and optional **`PERF (CPU | GPU ms)`** HUD metrics.

- **PC ↔ Android Cross-Play (60 FPS), Laptop GPU Fix, Color Emoji & -91.8% Rollback RAM (`v0.8.0`):**
  - **Frame-Exact PC ↔ Android Cross-Play (60 FPS):** 100% deterministic sync with Android ARM64 players on the same Online Server & IPv6 LAN.
  - **Fixed Software-GPU (`safe_gpu=true` / WARP) Lockout on Integrated-GPU Laptops (e.g. Intel i3-8145U):** raised GPU init watchdog to `20s`, auto-clears stale `v0.7.15` flags, adds a manual WARP compatibility toggle in `F1` and a 1-Click **"Restore Hardware GPU"** banner button.
  - **True Color Emoji (`Segoe UI Emoji`) & Vietnamese IME:** crisp color emojis in Lobby/Room chat, nameplates, and in-match toasts.
  - **-91.8% Rollback Ring RAM (~12 MB HD), 4-Corner Chat Toast Position in `F1`** (`Bottom Center`, `Top Center`, `Top Left`, `Top Right`) and direct URL game-disc downloader (Google Drive / HTTP).

- **Hotfix — Minimize Mid-Match Crash (`-1073740791`) & Replay MP4 Resolution-Switch Crash (`v0.7.15-online`):**
  - **Eliminated Online/LAN/Spectator crashes (`-1073740791`) when minimizing or shrinking the window:** fixed nameplate layout at tiny sizes and cleanly pauses rendering while minimized while keeping network sync alive in the background with zero disconnects.
  - **Fixed MP4 export crashes on Replay frame-size transitions (`512×478` / `512×480`):** safely clamped software framebuffer bounds before scaling, and improved VI/EN Launcher crash diagnostics (`0xC0000409`) pointing to `br2_error.log`.

- **MP4/Replay Crash Fix (`-1073741571`), Replay/MP4 VS-Screen Toggle & Hardened FFmpeg Downloader (`v0.7.14-online`):**
  - **Eliminated stack-overflow crashes (`-1073741571`) during MP4 export and Replay playback:** optimized stack usage and shared the GPU device directly with the export worker, cutting RAM usage across Replay/Offline/MP4.
  - **Toggleable VS Screen & Announcer Voice in Replay & MP4 Export (ON by default):** press **`VS`** (or **`V`**) on the Replay bar to restore the full PS1 VS screen & voice (or skip straight to combat without frame drift); MP4 export adds **`Include VS Screen & Voice`**.
  - **Hardened 1-Click FFmpeg Downloader:** supports automatic download `resume` and GitHub CDN fallback (fixing `DownloadFailed 28` timeouts), clearer VI/EN error messages, and an **`Open tools\ folder`** button for manual `ffmpeg.exe` placement.

- **Responsive UI/UX Overhaul, 4-Tab `F1` Settings, Instant VS-Screen Skip (`NET v17`) & 100% VI/EN Localization (`v0.7.13-online`):**
  - **Responsive UI/UX & Refined HUD:** wider `1120×700` default Launcher (auto-stacks Chat on narrow windows, zero text overlap at `100%–140%`); cleaner Room header with a prominent red-bordered **`Leave Room`** button on the bottom-left bar; explicit Ping labels (**`SRV XXms`**, **`~Relay XXms`**, **`LAN XXms`**) with unified 4-tier colors; softer `55%` default top HUD opacity (auto-brightens to `100%` on hover, configurable `35%–100%` in `F1`).
  - **4-Tab `F1` Settings & Skip VS Screen / Announcer (ON by default):** split into `Graphics & Audio`, `System & Utilities`, `Controls`, and `Hotkeys` (Reset Defaults applies to active tab only); new **Skip VS Screen / Announcer** option jumps straight into the arena (`0`-frame wait), synced across Online/LAN/Spectators/Replays via `NET v17` (backward-compatible with older Replays).
  - **UTF-8 / Mojibake Repair & 100% VI/EN Coverage:** auto-repairs legacy corrupted `.ini` Vietnamese fonts and localizes 100% of Online Server messages, LAN rooms, dialogs, and UI controls (`1,426` synced VI/EN keys).

- **`NET v16` Upgrade — Smooth High-Ping (`300–400ms`), Enhanced P2P NAT Traversal & Fighter-First Spectators (`v0.7.12-online`):**
  - **Smoother High-Ping / Cross-Region Matches (`300–400ms`):** automatically scales delay to `7F` (`>= 330ms`) and `8F` (`>= 360ms`) with an `18`-frame rollback recovery buffer to cut visual stutter/warping on long-distance matches while keeping `100%` responsiveness for local/domestic ping (`< 300ms`).
  - **Stronger Direct P2P NAT Traversal:** expands NAT port probing to 16 ports, re-opens handshake windows for late joiners, and improves packet-loss resilience — boosting direct P2P success while preserving one-way NAT freeze protection.
  - **Fighter-First Mid-Match Spectators & `Minimum Input Delay` in `F1`:** throttles spectator scene-sync bursts on distant/weak links so mid-match spectators never spike fighters' ping; keeps your preferred input delay on good connections while automatically scaling up on high-ping rooms.

- **Hotfix — HD (GPU) Black Screen on AMD Polaris DX12 (`v0.7.11-online`):**
  - Fixed the `HD (GPU)` black screen on certain AMD Polaris GPUs (`RX 580 2048SP`) under DirectX 12 by moving per-frame constants to a dedicated Root CBV, removing `centroid` at `1×` scale, and adding a real-frame startup self-check that automatically switches to `Vulkan` (or safe fallback) without impacting AMD Ryzen 5 5500U laptops.

- **Hotfix — Fighter Nameplate Positioning & Quick-Chat i18n (`v0.7.10-online`):**
  - **Repositioned In-Match Fighter Nameplates:** tucked P1/P2 nameplates cleanly into the gap above both health bars (auto-scaled from `800×600` to `1080p` / `Wide FOV`) — never overlaps health bars, HUD, or `CHAMPION X WINS`.
  - **Fixed i18n for 4 Online Room Quick-Chat Buttons:** clicking quick presets (`Swap seats?`, `Ready up!`, `Wait 1 min`, `GG!`, etc.) now sends text in the active language / community language pack instead of hardcoded Vietnamese.

- **In-Match Quick Room Chat, Fighter Nameplates, Rock-Steady HUD & `System Hotkeys` Tab (`v0.7.9-online`):**
  - **Sliding-Window `RB` Counter & Non-Jitter HUD:** `RB` tracks the last `2s / 10s peak` (auto-drops to `0/0` on steady connections), fixed-width HUD cells prevent layout jitter, hover any HUD cell in-match for instant VI/EN tooltips, plus a new `04 · HUD & Network` guide tab.
  - **Fighter Nameplates & Quick In-Match Room Chat:** crisp P1 (red) / P2 (blue) nameplates above health bars across Online, LAN, Spectator, and Replay (updates on hot-swap, toggleable in `F1`); press **`Enter`** (rebindable) to open a bottom-docked Room Chat box with the last 4 messages (IME/Vietnamese-ready, auto-locks combat keys while typing) plus larger Chat Toasts.
  - **New `System Hotkeys` Tab (Tab 3 in `F1`):** freely rebind `F1`, `F2`, `F3`, Quick Chat (`Enter`), Toggle HUD (`Delete`), Fullscreen (`F11`), Offline Pause (`0`), and Fast-Forward (`9`), with middle-click/`×` to unbind to `NONE` and P1/P2 combat key conflict protection.

- **One-Way NAT Freeze Fix, Room-Level `Force Relay` & Spectator Stream Stability (`v0.7.8-online` · `ONLINE v8`):**
  - **Eliminated network freezes, erratic rollbacks, and Spectator `FPS 0.0` drops on one-way NAT/firewalls:** only switches to P2P after true 2-way verification, falls back to Relay rapidly before stall thresholds, and caps retries for smooth matches.
  - **Room-Level `Force Relay` toggle for Hosts (Online Room & `F3` Live Settings):** forces the entire room onto stable Server Relay (persisting even while Host spectates or during live `Hot-Swap`) and **takes effect immediately mid-match** without restarting.
  - **Clearer Spectator Status & Resilient Streaming:** transitions `SYNC OK` → `WAIT` after `0.8s` and shows a brief waiting notice after `1.5s` if fighters pause on network hiccups (auto-clears on resume), with stronger live stream recovery.

- **GPU-Accelerated `.mp4` Highlight Export & Launcher Window Size Fix (`v0.7.7-online`):**
  - **GPU Video Encoding for `.mp4` Export (`Auto | NVENC | AMD VCE | Intel QSV | CPU x264`):** automatically probes hardware and prioritizes GPU encoding for ultra-fast 60 FPS exports without pegging the CPU (gracefully falls back if the GPU encoder is busy, e.g. OBS), paired with nearest-keyframe seeking and parallel frame piping to FFmpeg.
  - **Fixed Launcher Shrinking Below `800×600`:** eliminates the issue where returning from a match after using the `F3` Room & Chat window could leave the Launcher stuck at `460×660` or mis-scaled across Offline, LAN, Online, and Replay.

- **Hotfix — Online/LAN Disc Check & Instant Online Session Sync (`v0.7.6-online`):**
  - Fixed a `v0.7.5` regression where the game disc showed valid (green) and Offline worked normally, yet Lobby Chat, Create Room, and Join Room were blocked on Online/LAN.
  - Automatically re-syncs the Online session as soon as background disc scanning finishes or after clicking rescan (`↻`) — no manual server switch needed.

- **Major Update `NET v15 · ONLINE v7 · Replay v2` (`v0.7.5-online`):**
  - **Zero-Snapshot Fast Hot-Swap & Per-Player Input Delay:** near-instant mid-match seat swapping on Online & LAN (with automatic delta fallback); live personal **Input Delay (`Room | 0f..8f`)** tuning in `F1` without forcing your opponent's delay.
  - **Upgraded `F1` Settings & `F3` Companion:** `0–100%` volume slider + 5 quick presets + Mute + auto-mute on focus loss; 2-way synced **`CONTROLLER CONFIG`** per player across P2 seat & hot-swaps; live Host room settings inside `F3` (spectator cap, Public/Private, password, kick spectator, clear local chat); smooth dark progress splash for 1-Click self-updates.
  - **In-Replay `.mp4` Highlight Exporter (60 FPS) & Crisp 1:1 HiDPI/4K Overlays:** press **`● REC`** (or **`R`**) to mark `A–B` and export H.264+AAC `.mp4` (`800×600` / `720p` / `1080p`, with built-in 1-Click `ffmpeg` download); razor-sharp 1:1 overlays on 1080p/1440p/4K; release-version tagging in `.br2rep`; startup anti-freeze watchdog (for AMD Ryzen/Vega) + full Unicode/special-character path support.

- **Hotfix — No Accidental Hot-Swap Keybind Conflict (`v0.7.4-online`):**
  - Completely removed the `Y` / `N` hotkeys on the in-match seat-swap invite banner (preventing accidental acceptance mid-combo since `Y` overlaps with P1's default `△` button).
  - In-match seat-swap invites now require **mouse click only** on **`Accept` / `Decline`** (or inside the `F3` Room window), and silently expire after `15s` without ever swallowing inputs or interrupting combos.

- **Hardened 1-Click Auto-Updater, Auto 1080p/HiDPI Overlay Scaling & Standard Disc Integrity Verification:**
  - **Hardened 1-Click Updater & 100% VI/EN Localization:** instant cancel during download, file size & 64-bit PE integrity checks, clean auto-close of `F1` Settings before replacing the binary, clear error dialogs for locked files or permissions, automatic cleanup of old temp files on startup, scrollable changelog with **`Details`** button, and a **`↻`** icon on the footer version button.
  - **Auto-Scaled Crisp Overlays (1080p/2K/HiDPI) & Smoother Lobby/Room:** all in-game overlays (HUD, Replay bar, `?` cheat sheet, `Room ▾` menu, Chat Toasts) scale crisply to window resolution; instant frame counter sync while scrubbing Replay; live language hot-sync across all `F1` tabs; reduced idle redraws in Online Lobby and lower memory usage in Room / `F3` Companion.
  - **Anti-Desync EU Disc Verification:** verifies EU game disc integrity on Launcher startup (clearly reporting invalid/modified discs to prevent online desyncs) while preparing multi-version support for upcoming releases (`v0.7.4+`).

- **Launcher CPU/RAM Optimization (`~0.0%` Idle), Built-In 1-Click Auto-Updater & Sharper Larger Fonts:**
  - Eliminated the `17–19%` CPU usage in Launcher when idle, minimized, or running on legacy GPUs — now drops to **`~0.0%` CPU** with lower RAM usage.
  - **Seamless In-Launcher 1-Click Updater:** Update directly from the new-version banner, version-mismatch dialog, or by clicking the bottom-right version label (`v0.7.2-online · NET v14`) — automatically downloads, verifies, replaces `br2_app.exe`, and relaunches while preserving 100% of your disc image, bindings, Replays, language, and chat history (`update.bat` remains included as fallback).
  - Larger, bolder, crisper fonts across Lobby, Room, `F3` Chat Companion, `F1` Settings, Replay bar, `?` shortcut sheet, Input Display, `Room ▾` menu, and Chat Toasts, plus smoother spectator/room network relay.

- **Fixed Chat Toast FPS Drop & Perfected Live Hot-Swap (Online & LAN):**
  - Eliminated the `60 FPS` → `~30 FPS` drop whenever room chat toasts or seat-swap invites appear in-match, keeping a locked `60 FPS`.
  - Fixed disconnects and reconnect prompts triggered when hot-swapping mid-match; spectators switching roles or watching live transition smoothly without the game window closing.
  - Re-enabled **`→P1 / →P2`** buttons for the Host while spectating so the Host can step back into a fighter seat anytime.

- **Multi-Language (`VI ▾ / EN ▾`) + Community Language Packs (`lang\*.ini`):**
  - Quick **`VI ▾ / EN ▾`** switcher on the Launcher top bar that hot-syncs across Launcher, `F1` Settings, `F3` Room/Chat, and in-match HUD (saved in `br2_launcher.ini`).
  - Community translation support: click **"Export Template & Open lang\"** in the language menu to generate `lang\template_en.ini`, save UTF-8 translations (`ja.ini`, `es.ini`, ...) into `lang\` next to `br2_app.exe`, and click **"Reload"**.
- **Multi-Window Support, Lobby Rename & Room-Leave UI Fix:**
  - Run multiple `br2_app.exe` windows connected to the Online Server simultaneously on one PC (the server only cleans up stalled/silent connections `>= 8s`).
  - Removed the default `Player1` name — prompts for a display name before entering Online/LAN (existing custom names are preserved); clicking `ONLINE` opens the `SERVER` list + name bar first; added a **`Rename`** button inside the Online Lobby (locked while in a room).
  - Fixed a UI race condition where leaving an Online room could leave the room view stuck on screen.

- **Fixed Match Crash `-1073741571` & Rock-Solid Room Lifecycle (Online + LAN):**
  - Eliminates crashes during mid-match spectator joins, high-ping (`340ms+`) reconnects, and live hot-swaps.
  - Persistent host ownership per machine (auto-restored on reconnect), new **Transfer Host** button in both Lobby and the compact `F3` Room window, automatic cleanup of duplicate connections / stuck reconnect states, and safe 2-phase hot-swaps.
- **`Fullscreen (Expanded FOV)` Aspect Mode in `F1` & Sharper UI:**
  - In **HD** mode, expands the 3D camera horizontally to fill `16:9` / `21:9` displays while preserving exact character/stage proportions and centered 4:3 HUD — zero stretching and 100% sync-safe when playing Online/LAN against `4:3` players.
  - Fixed the `F3` Room window shrinking by 50%, increased font sizes across Launcher/Room/Chat, added **`UI Scale 140%`** in `Layout`, and ensured the **`Room ▾`** dropdown always renders above the `FPS/NET` bar.

- **Fixed Black Screen on Legacy GPUs (WARP) & Auto 60 FPS Optimization:**
  - Resolves the black game viewport issue on older Intel HD PCs without DX12/Vulkan (e.g., Pentium G3240, Core i5-3470) running DX12 WARP (`Microsoft Basic Render Driver`).
  - Automatically enforces **`SOFT 1:1 (CPU)`** and disables **`MSAA`** on software renderers (even if an existing `br2_settings.ini` saved `HD`), keeping 60 FPS smoothly instead of dropping to ~22 FPS, and logs F1 GPU diagnostics into `br2_diag.log`.
- **Arcade Standard Ruleset Preset (`Arcade (2·60s·3W)`):**
  - Added a 1-click **`Arcade (2·60s·3W)`** preset (*Damage 2 · 60s · FT3 / 3 Rounds to Win*) in **Ruleset** across Offline, LAN, and Online rooms while keeping `PS1 Standard (4·60s·2W)` as default.

- **In-Match Relay Play & Room/Chat Companion (Online & LAN — No Need to Exit to Lobby):**
  - New **`[Room ▾]`** button on the game title bar (unread count + yellow dot on swap invites) and **`F3`** hotkey (works in Fullscreen too).
  - Compact floating Room & Chat companion window (**`Pin on top`**, fighter & spectator list with **`WATCHING`** / **`OUTSIDE`** status, live Room/Lobby chat) plus a slim 1–3 line bottom-center chat toast (auto-fades after 5s, toggleable).
  - **Live Hot-Swap without restarting the game:** Host can swap `P1 ↔ P2` or promote a **`WATCHING`** spectator directly into the match; fighters can send swap invites with an inline `Accept (Y) / Decline (N)` banner. Records continuously into a **single `.br2rep` Replay file** across the entire relay session.
- **Hardcore Replay Player & 2-Column Replay Library (`.br2rep` / `.br2idx`):**
  - 2-tier auto-hiding control bar (2.5s), hover timeline preview with timestamp & chapter name, and **1-click dropdown menus** for Speed (`0.1X..8X`), Graphics (4 modes), and Chapters/Bookmarks.
  - Full shortcut suite (press **`?`** inside Replay for the 2-column cheat sheet): `Space/K` Play/Pause, `,` **instant `-1F` step-back (`< 1ms`)** & `.` `+1F`, `←/→` `±5s`, `Ctrl+←/→` `±1s`, `J/L` `±30s`, **Hold `Z` for `0.25X` Slow-Mo**, `1..7` speed, `[/]/\` `A–B` loop, `PgUp/PgDn` Chapters, `M` Bookmark, **`I` P1/P2 Input History**, `H` Clean HUD-off mode.
  - Auto-indexes Matches / Rounds / K.O.s / Hot-Swaps (`.br2idx`) live and **background-scans** existing 30–60 min replays (cached to `.br2idx`); resizable **2-column Replay Library** with Search, Sort, custom Titles & Notes, and direct Chapter/Bookmark jump.
- **Official Server Region Updated:** Now correctly displays **`VN - TP.HCM`** for `br2.khanhdz.id.vn:47230`.

- **Responsive Full-Viewport Launcher & Flexible `Layout` Controls:**
  - Scales cleanly from `800×638` up to `1080p` with draggable column/row splitters (`↔ / ↕`) and a top-bar **`Layout`** menu (Chat placement, full-width / `1320px` centered mode, `UI Scale 90%–125%`, 1-click reset).
- **3-Tab Online Lobby (`SERVER | LOBBY & CHAT | MY ROOM`) & Lobby/Room Chat:**
  - Browse the lobby and chat while keeping your active room (with a *Keeping Room* banner, unread red dot, and `Esc` to return to lobby without leaving), plus a server browser with favorites.
  - Online Lobby & Room Chat (Online + LAN): local lobby history, scroll lock with `↓ N new` jump button, right-click menu (`@ Mention`, `Local Mute`), auto anti-spam, and 4 quick-chat buttons.
- **5.5× Lighter Mid-Match Spectating/Reconnect, Personal `CONTROLLER CONFIG.` & Smooth Long-Replay Scrubbing:**
  - Cuts mid-match state sync payload from `~1.72 MB` down to `~307 KB` using local disc assets plus delta sync.
  - Saves personal P1/P2 `CONTROLLER CONFIG.` edits made during Online/LAN `PAUSE` without overwriting the opponent's config.
  - Smooth seeking on 30–60 minute replays: non-blocking spinner + progress bar + ETA + 60 FPS live preview while dragging + `Esc` (or on-screen button) to stop seeking immediately.

- **Completely Rebuilt `F1` Settings Window (Launcher Theme):**
  - Crisp, high-contrast typography matching the Launcher's red/gold style, resizable borders + Maximize button + saved window size/position, showing all 14 Keyboard & Gamepad bindings at once without scrolling.
  - Supports binding `Backspace` (`BKSP`), `CapsLock` (`CAPS`), and `` ` ``; clear any binding to `NONE` via **Middle-Click** or the small **`×`** button next to each slot (both Keyboard & Gamepad).
- **Pre-Match Ruleset Configuration (Offline · LAN · Online) & 1:1 `CONTROLLER CONFIG.`:**
  - Click **Ruleset** in the Launcher for 3 quick presets (*Standard*, *High Damage 6 · 60s*, *Infinite Time ∞ · 4W*), 1-click *Damage (1–8)*, *Round Time (20s/40s/60s/90s/∞)*, *Rounds to Win (1–4)*, *Char Select (Normal / Fast)*, *Boot Mode (Main Menu / Direct VS / Direct Custom VS)*, and **Advanced `CUSTOM` Options**; room lists display ruleset tags and sync 100% across P1, P2, and Spectators.
  - Unlocked authentic 1:1 **`CONTROLLER CONFIG.`** inside `OPTIONS`, `PAUSE MENU`, and `PRACTICE MENU` (`P / K / B / G / P+K / P+K+B` across 8 buttons), persisted in `br2_config.ini` and synced per player in LAN/Online matches.

- **1-Click Auto-Updater (`update.bat`):** Double-click `update.bat` next to `br2_app.exe` to automatically check, download, verify, and update to the latest release while preserving your game disc image, `.ini` settings, `Save\`, and `replays\`. (Users on older versions can also download [`update.bat`](update.bat) directly and place it next to `br2_app.exe`.)
- **Host Spectating & 1-Click Tournament Referee Controls (LAN / Direct & Online):**
  - The Host can click **Move to Spectator** directly on their fighter card to let two other players battle in the same room (LAN / Direct stays on one single port `47220` with no extra port forwarding; fixed early spectators getting stuck on the waiting screen).
  - 1-click Host controls to assign spectators to open fighter seats (**Set P1** / **Set P2**), plus a **STOP MATCH** button next to **WATCH MATCH** to return everyone to the lobby without kicking anyone.
  - Online room list clearly shows an **EMPTY 0/2** badge when no fighter seats are occupied.
- **Reliable `F1` Settings Hotkey & Clear Version Update Dialog:**
  - Single press of `F1` cleanly opens Settings without auto-closing or flickering when held, both in the Launcher and in-match.
  - Automatically shows a centered update dialog on version mismatch with the Online Server or LAN Host, comparing current vs. required versions with a **Download Update & Exit** button.
  - Displays Online Server maintenance notices in-match and in the lobby; active direct P2P matches continue uninterrupted during server maintenance.

- **`NET v10` Transport Upgrade — Smart P2P & Relay:**
  - **Real-Quality P2P / Relay Selection:** continuously measures latency, jitter, and packet loss separately for direct P2P and Relay during matches, automatically switching to the smoother path when ISP routing degrades (with anti-flap protection mid-combo).
  - **Staggered Dual-Path Mode:** under weak networks or packet loss, sends inputs over both P2P and Relay staggered by 4 ms to prevent burst loss while cutting packet overhead in half for lighter WiFi usage.
  - **Compact Packets & Seamless Mobility (`NET v10`):** Delta-RLE compression shrinks input packets by `10–13%`, improves direct P2P traversal across strict NATs (4G / CGNAT), adds 0-RTT recovery on NAT rebinds/network switches, and marks game packets for WiFi WMM priority.
  - *(All `.br2rep` replays recorded on `v0.5.0` remain 100% compatible.)*

- **In-Launcher Update Notifications:** Automatically checks for newer releases on launch and displays a banner with a quick **Download Update** button.
- **5-Minute Online Match Reconnect:**
  - Brief network drops resume seamlessly; even after an accidental window close or crash, reopen the Launcher within 5 minutes and click **Rejoin Ongoing Match** to resync to the exact frame (protected by a local machine token; live spectators are not kicked).
  - The waiting player sees a `05:00` countdown and can press **`F5`** (`+1 min`, up to 3 extensions) or **`F8`** (`End Early`, unlocked after 15s) if the opponent does not return.
- **Match Recording & Replay Library (`.br2rep`):**
  - New **`04 REPLAY`** section on the Launcher home screen: filter by **Online / LAN / Offline / Pinned / Desync**, **Watch**, **Pin** permanently, **Delete**, **Open `replays/` folder**, and **Import `.br2rep`** files shared by friends.
  - Automatically records all **Online & LAN** matches (~10–15 KB/min, rotating the 30 most recent unpinned matches; pinned matches are kept forever), plus an optional **Offline Replay (`OFF/ON`)** toggle in **`F1`** settings.
  - **Interactive Replay Player:** `Space` (Play/Pause), `.` or `→` while paused (step **`+1F`** frame-by-frame), `←`/`→` seek `-5s/+5s`, scrub the timeline to any moment, speed selector `0.25x / 0.5x / 1x / 2x / 4x`, `H`/`Delete` toggle HUD controls, and **`F2` (`HD ↔ SOFT`)** live renderer switch.

- **`03 ONLINE` Mode — Official Vietnam Server (`br2.khanhdz.id.vn`):**
  - Connects automatically to the official server `br2.khanhdz.id.vn` (with a **Switch Server** option), requiring **no account registration** and **no router port forwarding**.
  - Flexible Online Rooms: create Public, Private, or Password-protected rooms; share via **6-character Room Codes**; full `P1` / `P2` / Spectator seats (pre-match & mid-match), automatic Host transfer on leave, Host Kick, and **4 Quick-Chat buttons** (*"Sẵn sàng đi!"*, *"Chờ 1 phút"*, *"Đổi ghế nhé"*, *"GG!"*).
  - **Smart Hybrid Networking + IP Protection:** Automatically prioritizes direct P2P (IPv6/IPv4) for lowest latency, falls back to Relay automatically, and runs dual paths under jitter to reduce packet loss; includes a **`Hide IP`** toggle routing 100% through Relay. Press **`Delete`** in-match to view the active route (`P2P6` / `P2P4` / `DUAL` / `RELAY`).
  - Fixed long status notifications overflowing the right side of the Launcher.

- **Direct Cross-Network Play via IPv6 & Compact `BR2-...` Invite Codes:**
  - Hosting a single room supports both **Local LAN (WiFi/LAN)** and **Internet (IPv6 / IPv4)** simultaneously on one port (`47220 TCP+UDP`) for 1v1 matches and spectators (pre-match & mid-match).
  - Automatically detects the host's **public IPv6** address and generates a compact **`BR2-...` Invite Code** (with checksum validation against truncated copies). When both sides have IPv6, players can connect directly over the Internet without router NAT port forwarding (simply allow `br2_app.exe` through Windows Firewall; if the host's router blocks inbound IPv6, swap who hosts). Falls back to public IPv4 with clear port `47220 (TCP+UDP)` guidance when IPv6 is unavailable.
  - The **Join Invite / IP** box accepts `BR2-...` codes, IPv6, IPv4, or domain names (preferring IPv6 over IPv4).
- **Streamer / Screenshot Privacy:**
  - Separate **`Copy Invite Code`** (Internet) and **`Copy LAN`** (Local) buttons in the room lobby, with the middle of addresses/codes masked by default plus an Eye toggle to Show/Hide.

- **Gamepad Support + Dual-Motor Vibration (`OPTIONS → VIBRATION`):**
  - Automatically detects Xbox, PlayStation, and USB/Bluetooth controllers on Windows 10/11, supporting mid-match hot-plugging alongside the keyboard.
  - Open `F1 → CONTROLS` and switch to **`PAD`** (next to `P1 | P2`) to pick a controller (`AUTO / PAD 1–4 / OFF`), toggle Left Stick (`L-STICK`), and remap every PS1 button (saved to `br2_gamepad.ini`).
  - Enable `VIBRATION = ON` in the in-game `OPTIONS` menu for real dual-motor rumble on toggle and during hits/K.O.s.
- **Real-Time In-Game Clock (`60 FPS = 1s`) & Complete Announcer Callouts:**
  - Round countdown (`20/40/60/90s`) and Arcade/Survival timers now run at accurate real-time speed while preserving 60 FPS combat pacing and Survival recovery rates.
  - Waits for both fighters' names to finish announcing before the round starts (both quick select and `CHARACTER SELECT = NORMAL`), and fixes frame offset/black patches when toggling `F1` rapidly.
- **`NET v9` Protocol Upgrade — Stable Internet Rooms & Mid-Match Spectating:**
  - Fixed the 10-second timeout disconnect during Internet matches that kicked spectators, cut mid-match spectator sync payload by ~30% with a `%` progress indicator, and improved disconnect notices.

- **Fixed Black Screen on Legacy Integrated GPUs & Auto `br2_diag.log`:**
  - Upgraded the Game & `F1` Settings rendering path for broad compatibility on older GPUs (e.g., Intel HD 2500 / 3000 / 4000 without DirectX 12 / Vulkan support), automatically falling back to Microsoft WARP with lightweight `SOFT 1:1` at 60 FPS and initializing the HD renderer only when HD mode is enabled.
  - Automatically writes a compact diagnostic log (`br2_diag.log`, < 2 KB) next to `br2_app.exe` for faster troubleshooting if display issues occur.

- **Reliable Room Management — Auto Ghost-Slot Cleanup & Host Kick:**
  - Periodic connection health checks in both Lobby and active matches automatically clear disconnected players after 8 seconds (freeing their slot and name for rejoin), while clients cleanly return to the LAN Lobby if the host is unreachable for 10 seconds.
  - Added a **Kick** button for the Host on both P1/P2 fighter cards and the Spectator list (usable even if a match state stalls), returning kicked users to the LAN Lobby with a clear notice.

- **Out-of-the-Box Windows 10 / 11 (64-bit) Compatibility:**
  - Fixed missing `VCRUNTIME140.dll` errors on clean Windows installs (no *Microsoft Visual C++ Redistributable* required).
  - Improved compatibility on low-end PCs, older integrated GPUs, and systems without full GPU drivers: automatic Microsoft WARP software fallback defaulting to lightweight `SOFT 1:1` for 60 FPS, plus runtime MSAA 4× capability detection.
  - Clear startup error dialogs with automatic `br2_error.log` capture on fatal errors, and `%WINDIR%\Fonts` detection for non-`C:` Windows installs.
  - *(System Requirements: officially supports **Windows 10 / Windows 11 (64-bit)**; Windows 7 / XP are not supported.)*

- **Direct LAN & Internet Play (IP / Domain / DDNS) Over a Single Port (`47220 TCP+UDP`):**
  - Direct **IP / Domain** join supports DDNS hostnames and raw IPs (defaults to `:47220` when omitted, prefers IPv4).
  - Combines **Lobby + 1v1 Match + Spectators (pre-match & mid-match)** on **one single port `47220 (TCP+UDP)`** on the host router — no extra spectator port forwarding needed.
  - Displays `v0.7.1-online` at the bottom-right of the Launcher; the official Online server requires **`v0.7.1-online`** for stable hot-swaps (run `update.bat` for a 1-click update).
  - Improved LAN discovery on multi-NIC / Wi-Fi / virtual-adapter PCs, shows the host's real LAN IP with a quick **Copy** button, and remembers player name, IP/Domain, room name, and port in `br2_launcher.ini`.
- **2P LAN / Direct Versus + Live Spectators:**
  - Ready check for both fighters, `P1 ↔ P2` side swap, Fighter ↔ Spectator seat switching, and host-as-spectator support to run matches for two other players.
  - Fixed mid-match spectator disconnects and improved connection error messages.
- **Upgraded Rollback Netcode & Full P1 / P2 Symmetry:**
  - Responsive inputs under jitter/packet loss, two-way delay consensus with automatic delay recovery during pauses, deduplicated rollback audio, **Auto** / **Manual** Rollback settings (`?`), and live network HUD via **`Delete`** (Ping, Jitter, Loss, Rollback, `KB/s`).
  - Full P1 / P2 symmetry fixes across `ARCADE` (including Red Time & simultaneous 2P select), `SURVIVAL`, `CUSTOM → ALL MEMBERS`, `Here Comes A Challenger` / `Continue`, Mirror Match alternate colors, and rollback sync across `OPTIONS` / `CUSTOM` / `SELECT`.
  - *(Note: The official Online server requires **`v0.7.1-online`** for stable live hot-swaps; run `update.bat` to upgrade in 1 click; earlier `.br2rep` replays remain 100% playable.)*
- **Integrated Single-File Launcher & Complete Offline Modes 1:1:**
  - Clean GUI launch (no black console window), automatic intro/splash skip (keeps *"BLOODY ROAR TWO!"*; toggleable via `F1` → `SKIP INTRO`), **Maximize (`□`)** on Launcher & Game windows, resizable Launcher, and 5 `4:3` presets (`800×600` to `1600×1200`).
  - Full `ARCADE` (including Stage 9 / Red Time), `VS`, `STORY`, `SURVIVAL`, `TIME ATTACK`, `WATCH`, and `CUSTOM → PRACTICE` (with COM Practice).
- **Low-End PC Optimizations & 2-Tab `F1` Window (`RENDER` + `CONTROLS`):** Live graphics presets (`LOW-END (POTATO)`, `BALANCED (DEFAULT)`, `HIGH (HD 2X)`) saved to `br2_settings.ini`, 14-button remapping saved to `br2_keymap.ini`, `9` key `500 FPS` fast-forward, `Alt + Enter` fullscreen, and high-DPI laptop support (`125%–200%`).
- **No Memory Card Required:** All 11 fighters, default audio levels, and P1/P2 combat controls work out of the box (optional `.mcr` save files next to `br2_app.exe` or inside `Save/` are still supported).

---

## 🚀 Quick Start

1. Download **`br2-reborn-v0.8.2-win64.zip`** from **[Releases](../../releases)**.
2. Extract it to any folder (e.g., `D:\BR2-Reborn\`).
3. Place your EU **`.bin`** game disc image **next to `br2_app.exe`** (or inside `CD\`).
   ```text
   BR2-Reborn/
   ├── br2_app.exe
   └── <game-disc>.bin     (or inside CD/)
   ```
4. Launch **`br2_app.exe`** to open the Launcher and jump into Offline, LAN / Direct, `03 ONLINE`, or `04 REPLAY`.
5. Whenever a new release is out, double-click **`update.bat`** next to `br2_app.exe` to update automatically without losing your disc, settings, or replays.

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
| **Network HUD** | `Delete` | Toggle Ping, Jitter, Loss, Rollback, `KB/s` (LAN/Net) |
| **Fast-Forward** | `9` | Toggle fast-forward (`500 FPS` default, Offline) |
| **Fullscreen** | `Alt + Enter` | Toggle Windowed / Fullscreen |

---

## ⭐ Support & Bug Reports

- If you enjoy the project, please leave a **Star ⭐** to support upcoming updates!
- **Issues Welcome:** If you hit a crash, visual glitch, LAN/Internet/Rollback issue, audio bug, or low-end performance problem, please open an **[Issue](../../issues)** with reproduction steps and system info.
- **Note:** This repository is binary-only (closed source) and **welcomes Issues only (no Pull Requests)**.
