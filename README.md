<div align="center">

<img src="banner.png" alt="PIXODO — a pixel-art todo for people who procrastinate" width="100%">

<a href="https://quinnmono.github.io/pixodo/"><img src="https://img.shields.io/badge/%E2%96%B6%20play%20in%20the%20browser-quinnmono.github.io%2Fpixodo-7aa2f7?style=for-the-badge" alt="Play in the browser"></a>
<a href="https://github.com/QuinnMono/pixodo/releases/latest"><img src="https://img.shields.io/github/v/release/QuinnMono/pixodo?style=for-the-badge&amp;label=release&amp;color=ff9e64" alt="Latest release"></a>
<img src="https://img.shields.io/github/stars/QuinnMono/pixodo?style=for-the-badge&amp;color=ff9e64" alt="GitHub stars">

<br>

<img src="https://img.shields.io/badge/platform-Android%20%C2%B7%20Web-7dcfff?style=for-the-badge" alt="Platform: Android and Web">
<img src="https://img.shields.io/badge/UI-Flutter%20%2F%20Dart-02569B?style=for-the-badge&amp;logo=flutter&amp;logoColor=white" alt="Flutter">
<img src="https://img.shields.io/badge/core-Rust%20%C2%B7%20FFI-000000?style=for-the-badge&amp;logo=rust&amp;logoColor=white" alt="Rust core">
<img src="https://img.shields.io/badge/license-MIT-bb9af7?style=for-the-badge" alt="MIT licence">

</div>

<br>

> **A pixel-art todo for people who procrastinate.**
> Procrastination is an emotion problem, not a time-management problem. PIXODO never asks you to finish the thing — it asks for **two minutes**. Effort you did spend turns into a coin, coins drop into a glass jar, and the jar buys furniture for a **3D voxel room** you literally build out of the effort you spent.

**Jump to** · [Screenshots](#screenshots) · [The loop](#the-loop) · [Features](#features) · [Install](#install) · [Build from source](#build-from-source) · [Architecture](#architecture) · [Themes](#themes) · [The psychology](#the-psychology)

---

## Screenshots

| TODAY | ROOM | CALM · JAR | FOCUS · FARM |
| :---: | :---: | :---: | :---: |
| <img src="preview-app-today.png" width="200" alt="TODAY: effort blocks, a NOW card, the queue"> | <img src="preview-app-room.png" width="200" alt="ROOM: 3D voxel room and the shop"> | <img src="preview-app-calm-live.png" width="200" alt="CALM: square glass jar with coins"> | <img src="preview-app-focus-active.png" width="200" alt="FOCUS: 4x3 farm, 24:59 wheat growing"> |
| **one NOW card** — not a 40-item list | **20 items · 6 colourways · 4 lighting scenes** | **a square glass jar** that fills coin by coin | **a 4×3 farm** — 10 / 25 / 45 / 60 min crops |

| STRONG FOCUS | THEMES | ROOM · DROP | SETTINGS · CLOUD |
| :---: | :---: | :---: | :---: |
| <img src="preview-app-strong.png" width="200" alt="STRONG FOCUS: centred countdown and hold-to-unlock bar"> | <img src="preview-app-themes.png" width="200" alt="Theme grid, 11 palettes"> | <img src="preview-app-room-drop.png" width="200" alt="A newly bought item dropping into the room"> | <img src="preview-app-settings-sync.png" width="200" alt="Settings: WebDAV sync, keep-alive, data"> |
| **the screen is held** — long-press the bar to leave | **11 palettes**, one tap recolours everything | **bought → drops → bounces → settles** | **WebDAV / sync code / export / stats** |

<details>
<summary><b>More screenshots</b> (welcome · new task · burst · why it works · settings · light themes · calm setup)</summary>

| | | | |
| :---: | :---: | :---: | :---: |
| <img src="preview-app-welcome.png" width="180" alt="Welcome screen"> | <img src="preview-app-add-sheet.png" width="180" alt="New task bottom sheet with time wheel"> | <img src="preview-app-burst.png" width="180" alt="Pixel confetti on completing a task"> | <img src="preview-app-why.png" width="180" alt="WHY IT WORKS page"> |
| <img src="preview-app-settings.png" width="180" alt="Settings"> | <img src="preview-app-today-sakura.png" width="180" alt="SAKURA palette"> | <img src="preview-app-focus.png" width="180" alt="Focus tab, pick a crop"> | <img src="preview-app-calm.png" width="180" alt="Calm setup"> |

</details>

---

## The loop

1. **Write it down.** One line, one task. A `WHY` and a `WHEN / WHERE` if you feel like it.
2. **Start for two minutes.** Press `START 2:00`. Two minutes is enough to count as effort.
3. **Break it down.** Steps of one minute or less; tick them off one by one.
4. **Earn coins.** Finish a task → **1 coin** drops into the jar. 10 calm minutes → **1 coin**. A harvest pays `⌊minutes / 10⌋` coins.
5. **Build the room.** Spend coins in the shop — rug, poster, plant, lamp, window, bookshelf, bed, desk, cat … 20 items. Pick one of 6 colourways. Set the light: **NIGHT · DUSK · DAWN · DAY**.

---

## Features

### Start

- **2-minute start** — the `START 2:00` button on the NOW card; a finished 2-minute block is logged as effort even if the task is not done (the app counts `EFFORT BLOCKS`, never a streak).
- **Micro-steps** — break a task into 1-minute steps and tick them off; adding a step is one tap (`addStep` / `toggleStep` in the Rust core).
- **If-then plans** — every task can carry a `WHEN / WHERE` line (“after lunch, at my desk”).
- **Remember why** — every task can carry a `WHY` line, shown on the NOW card.
- **Recall cards** — a tiny spaced-repetition deck: 1 → 3 → 7 → 14 → 30 days; a wrong answer goes back to day 1.

### Be kind to yourself

- **No red marks, no streaks.** Unfinished tasks roll over quietly.
- **`carried N days — still fine`** — old tasks say so, on purpose.
- **Let go without guilt** — swipe a queue row to the left (`LET GO`), no reason asked.
- **Undo** — finishing, letting go or buying shows a snackbar with `UNDO` that restores the snapshot taken before the command.

### Earn & build

- **Effort coins** — 1 finished task = 1 coin; 10 calm minutes = 1 coin.
- **The glass jar** — a square glass tank on a 32×40 block grid. Coins are square pixel coins heaped into a mound of 35 fixed slots: coin *i* always lands in slot *i*, so adding a coin never moves the others. Each new coin spins down into the top slot.
- **3D voxel room** — a 12×12×7 diorama: two back walls with wallpaper dots and rim light, a checkerboard floor, and 20 furniture items as real 3D boxes. Drag to turn (25°–65°), double-tap to reset.
- **Recolour** — every owned item shows 6 colourway swatches in the shop. The room, the drop-in animation and the shop thumbnail all use the chosen colourway.
- **Lighting scenes** — NIGHT / DUSK / DAWN / DAY chips above the room recolour walls and floor.
- **Drop-in animation** — a bought item drops from above, bounces, flashes an accent outline, then settles.

### Focus

- **Calm session** — a breathing square (in / hold / out / rest) and a breathing round; 10–90 minutes; coins drop one by one into the jar as you go (already-dropped coins stay if you stop early).
- **Farm** — a 4×3 field of plots: 10 min sprout, 25 min wheat, 45 min carrot, 60 min sunflower. Leaving the tab or giving up **withers** the crop. When the field is full the next crop auto-harvests the field first. Coins are paid by harvest.
- **Strong focus** — locks the phone to a full-screen view (Android lock task / screen pinning): countdown, the growing crop and a `HOLD TO FORCE UNLOCK` bar on the centre of the screen. Back and tab switching are blocked; calls and messages still come through.
- **Reminders** — a time wheel (24 h) stores a reminder time (`at`) and an optional due date; a native AlarmManager notification fires even when the app is closed. Completing or deleting a task cancels its alarm.
- **Calm and focus notifications** — an ongoing Android notification with a live countdown (chronometer), plus an end-of-session alarm.
- **Background keep-alive** — a low-priority foreground service (you can hide its notification in Settings) keeps the alarms armed; a 4-hour heartbeat re-arms every reminder from the saved state; a boot / app-update receiver restores everything without Dart running.
- **WebDAV sync** — Settings → CLOUD SYNC: address, user and app password (kept in prefs, never in the synced state) → `SYNC NOW` pulls a newer copy or pushes ours. Also syncs quietly on pause / resume. The clipboard sync code stays as the offline fallback.

### Look & feel

- **11 themes** — `night` TOKYO NIGHT, `day` TOKYO DAY, `gb` GAME BOY, `amber` AMBER CRT, `arcade` NEON ARCADE, `sakura` SAKURA, `moss` MOSS, `matcha` MATCHA LATTE, `fubuki` SAKURA FUBUKI, `cinnabar` INK & CINNABAR, `dosblue` DOS BLUE. One palette recolours the chrome, the dot grid and the 3D room.
- **4 animated pixel landscapes** behind every page: **HILLS**, **SEA** (lantern boat, moon reflection, waves), **CITY** (moving cars, windows switching on and off, a blinking drone), **DESERT** (tumbleweed, camel caravan, dust devil, pulsing sun). Picked in Settings, stored in the Rust `bg` field, recoloured by the theme.
- **8-bit sound** — six tiny WAVs (`done`, `coin`, `calm`, `buy`, `drop`, `start`) through an Android `SoundPool`; sound and haptics each have a switch.
- **Pixel font** — Fusion Pixel 12px, crisp pixels everywhere (anti-aliasing off in the painters).
- **English / 中文** — the whole UI and the notifications, switched from the top bar or Settings.

### Yours

- **Local by default** — state lives in one JSON document (the Rust state machine); no account, no telemetry, no server.
- **Export / Import** — a JSON document on the clipboard; `DEMO` loads a sample day; `RESET` clears it.
- **WebDAV or a sync code** — cross-device sync without an account.

---

## Install

### Web — any OS, nothing to build

<https://quinnmono.github.io/pixodo/>

- One file: [`index.html`](index.html). Open it from disk or serve it — it works the same.
- PWA-ready: `manifest.webmanifest` + `sw.js` cache the shell for offline use; “Add to Home Screen” gives it an app window.
- `?demo=1` fills it with a sample state to look around.
- Desktop launchers: `windows-launch.bat` (Edge `--app`), `linux-launch.sh` (Chromium `--app`).

### Android

Grab an APK from the **[latest release](https://github.com/QuinnMono/pixodo/releases/latest)**:

| file | for |
| --- | --- |
| `pixodo-android.apk` | universal — arm64-v8a + armeabi-v7a + x86_64 |
| `pixodo-android-arm64.apk` | arm64-only — most phones, a third of the size |

Android 7.0+ (minSdk 24, targetSdk 36), package `com.quinnmono.pixodo`. Allow notifications once, and on phones with aggressive battery savers also tap **Settings → IGNORE BATTERY OPTIMISATION** (and *Allow exact alarms*) so reminders stay on time.

### Web shortcuts

| key | action |
| :---: | --- |
| <kbd>/</kbd> | focus the add box |
| <kbd>s</kbd> | start a 2:00 block |
| <kbd>d</kbd> | complete the NOW task |
| <kbd>Enter</kbd> | add the task |
| drag the room | turn it 25°–65° |
| double-click the room | reset the camera |

---

## Build from source

Needs: Rust + `cargo-ndk` + the Android NDK, Flutter 3.50.4 / Dart 3.14.4, Android SDK 36.

```bash
# 1. the Rust core
cd android-flutter/rust/pixodo_core
cargo test
cargo ndk -t arm64-v8a -t armeabi-v7a -t x86_64 \
          -o ../../android/app/src/main/jniLibs build --release

# 2. the Flutter app
cd ../..
flutter pub get
cp rust/pixodo_core/target/release/pixodo_core.dll libpixodo_core.so   # host lib for the widget tests
flutter test
flutter build apk --release --split-per-abi
```

The APKs bundle `libpixodo_core.so` for the three ABIs; the Dart side opens it with `DynamicLibrary.open('libpixodo_core.so')`. The web app needs no build step at all.

**Tests** — 15 Rust unit tests for the rules, 28 Flutter tests (widget tests driving the real UI against the real Rust library, a WebDAV round-trip against a local `HttpServer`, a micro-benchmark `test/perf_bench_test.dart` and a screenshot run that writes `preview-app-*.png`).

---

## Architecture

```mermaid
flowchart LR
    subgraph app["android-flutter/ — the Android app"]
        ui["Flutter UI<br/>main.dart · room3d.dart · scene.dart · palettes.dart"]
        nat["Kotlin native layer<br/>PixodoNotify · KeepAliveService · PixodoReplan<br/>SoundPool audio"]
    end
    core["pixodo_core — Rust cdylib<br/>state · coins · calm · recall · catalog"]
    web["index.html — web PWA<br/>single file, same rules"]

    ui -->|"dart:ffi · core.dart"| core
    ui -->|"MethodChannel pixodo/audio · pixodo/notify · pixodo/system"| nat
```

| path | what it is |
| --- | --- |
| `index.html` | the web app — one self-contained file, PWA-ready (`manifest.webmanifest`, `sw.js`), `?demo=1` |
| `android-flutter/rust/pixodo_core/src/lib.rs` | the rules in Rust: state, coins, calm settlement, recall schedule, catalog of 20 items and 11 themes, reminders, room scenes, tints, `keepAlive`; the 15 unit tests live at the bottom of the file |
| `android-flutter/lib/core.dart` | `dart:ffi` binding: `pixodo_new`, `pixodo_dispatch`, `pixodo_catalog`, `pixodo_demo`, `pixodo_free` |
| `android-flutter/lib/main.dart` | the app shell: welcome, TODAY / ROOM / CALM / FOCUS, settings, task sheet |
| `android-flutter/lib/room3d.dart` | isometric voxel renderer in pure Dart — every face as triangles in one `drawVertices` call |
| `android-flutter/lib/scene.dart` | `LandscapePainter` (4 landscapes), `JarPainter` (glass jar + block coin), `TreePainter` |
| `android-flutter/lib/sync.dart` | a small `dart:io` WebDAV client (`PUT` / `GET`, Basic auth) |
| `android-flutter/android/.../kotlin/com/quinnmono/pixodo/` | `PixodoNotify`, `ReminderReceiver`, `KeepAliveService`, `HeartbeatReceiver`, `BootReceiver`, `PixodoReplan`, `MainActivity` |
| `android-flutter/android/.../res/` | adaptive pixel launcher icon, splash, dark values |
| `android-flutter/test/` | widget tests, WebDAV test, perf bench, screenshot run |
| `PSYCHOLOGY.md` | the research notes behind every feature — in Chinese (section 6: why the coin economy is shaped the way it is) |

---

## Themes

<img src="themes.png" alt="11 PIXODO themes: TOKYO NIGHT, TOKYO DAY, GAME BOY, AMBER CRT, NEON ARCADE, SAKURA, MOSS, MATCHA LATTE, SAKURA FUBUKI, INK &amp; CINNABAR, DOS BLUE" width="100%">

`night` TOKYO NIGHT · `day` TOKYO DAY · `gb` GAME BOY · `amber` AMBER CRT · `arcade` NEON ARCADE · `sakura` SAKURA · `moss` MOSS · `matcha` MATCHA LATTE · `fubuki` SAKURA FUBUKI · `cinnabar` INK &amp; CINNABAR · `dosblue` DOS BLUE

---

## The psychology

Ten notes, all built into the UI (`WHY IT WORKS` is a page inside the app too):

1. **2-minute start** — starting is the hard part; two minutes is a promise small enough to keep.
2. **Temporal Motivation Theory** — motivation = expectancy × value / (impulsiveness × delay). PIXODO turns those four knobs directly.
3. **If-then plans** — a `WHEN / WHERE` line turns “I should” into “after lunch, at my desk”.
4. **Zeigarnik** — the NOW card shows exactly one next step, not forty.
5. **Effort counts** — effort blocks are logged even when a task is not finished.
6. **No red marks** — no streaks, no guilt: unfinished tasks roll over quietly.
7. **Coins** — earned right when the effort happens, not at the end of the month.
8. **Room as a progress bar** — the Progress Principle: you can see what you did.
9. **Calm bundling** — a boring habit bundled with a pleasant one.
10. **Spaced recall** — 1 → 3 → 7 → 14 → 30 days.

Read [`PSYCHOLOGY.md`](PSYCHOLOGY.md) for the research notes, the numbers and the references.

---

## Promo

The 33-second promo video is music only (*Bit Shift* — Kevin MacLeod, CC BY 4.0):

| file | |
| --- | --- |
| `pixodo-16x9.mp4` | 1920×1080 — [Bilibili](https://www.bilibili.com/video/BV1xcSszpEUU/) |
| `pixodo-9x16.mp4` | 1080×1920 — Xiaohongshu |
| `cover-bilibili-16x9.png` · `cover-xhs-3x4.png` | posters |

---

## Credits

- **Fusion Pixel Font** — TakWolf, SIL OFL 1.1 — the pixel font in the app and on the web ([`fonts/LICENSE-OFL.txt`](fonts/LICENSE-OFL.txt))
- **Tokyo Night** — enkia — the palette the default theme is named after
- **Game Boy DMG** — the four classic LCD greens
- **“Bit Shift”** — Kevin MacLeod (incompetech.com), CC BY 4.0 — the promo soundtrack

## License

MIT — see [`LICENSE`](LICENSE). The bundled font keeps its own SIL OFL 1.1 licence.

---

<details>
<summary><b>AIGC declaration</b></summary>

```yaml
AIGC:
  Label: "1"
  ContentProducer: 001191340100MA8QP9WJ5400000
  ProduceID: 847a374f-6e4f-4343-be1f-cf3a823983d8:f723c025-87d2-40c8-a179-17cd11313212
  ReservedCode1: ""
  ContentPropagator: 001191340100MA8QP9WJ5400000
  PropagateID: 847a374f-6e4f-4343-be1f-cf3a823983d8:f723c025-87d2-40c8-a179-17cd11313212
  ReservedCode2: ""
```

</details>