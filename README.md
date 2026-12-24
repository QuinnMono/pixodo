---
AIGC:
  Label: "1"
  ContentProducer: 001191340100MA8QP9WJ5400000
  ProduceID: 847a374f-6e4f-4343-be1f-cf3a823983d8:f723c025-87d2-40c8-a179-17cd11313212
  ReservedCode1: ""
  ContentPropagator: 001191340100MA8QP9WJ5400000
  PropagateID: 847a374f-6e4f-4343-be1f-cf3a823983d8:f723c025-87d2-40c8-a179-17cd11313212
  ReservedCode2: ""
---
# PIXODO

A pixel-art todo for people who procrastinate — built around the psychology of starting.
v7: a **3D voxel room** with **4 lighting scenes**, **20 recolourable furniture pieces**, **11 themes**, **8-bit sounds**, reminders, a **farm-and-harvest focus page**, a **square glass coin jar** with a stable coin mound, **4 animated pixel landscapes**, **WebDAV multi-device sync** and a **centred strong-focus screen** — an Android app written in **Dart (Flutter) with a Rust core**.

**Play in the browser** — https://quinnmono.github.io/pixodo/  
**GitHub** — https://github.com/QuinnMono/pixodo  
**Promo video (33 s, music only)** — `pixodo-16x9.mp4` (Bilibili) / `pixodo-9x16.mp4` (Xiaohongshu)  
**Promo covers** — `cover-bilibili-16x9.png` / `cover-xhs-3x4.png`

![app](preview-app-today.png)

![preview](preview.png)

![room](preview-room.png)

## What is in the box

| Path | What it is |
| --- | --- |
| `index.html` | The web app — Windows / macOS / Linux, any browser. PWA-ready (`manifest.webmanifest`, `sw.js`). Add `?demo=1` for a sample state. |
| `android-flutter/` | The Android app: **Flutter (Dart) UI**, **Rust** rules + room model over FFI. |
| `android-flutter/rust/pixodo_core/` | Rust crate `pixodo_core` (cdylib): state, coins, calm settlement, recall schedule, catalog of 20 items and 11 themes, sound/haptics prefs, task reminder time (`at`) + due date, `onboarded` flag, room scene, furniture tints, `keepAlive` flag, 15 unit tests. |
| `android-flutter/lib/core.dart` | `dart:ffi` binding: `pixodo_new`, `pixodo_dispatch`, `pixodo_catalog`, `pixodo_demo`, `pixodo_free`. |
| `android-flutter/lib/room3d.dart` | Isometric voxel renderer in pure Dart (`CustomPainter`, anti-alias off → crisp pixels). |
| `android-flutter/lib/scene.dart` | Animated pixel landscape (`LandscapePainter`), the glass coin jar (`JarPainter` + block coin), the focus tree (`TreePainter`). |
| `android-flutter/android/.../PixodoNotify.kt`, `ReminderReceiver.kt` | Local notifications: task alarms via AlarmManager, the persistent calm countdown (chronometer), calm-end alarm. |
| `android-flutter/android/.../KeepAliveService.kt`, `HeartbeatReceiver.kt`, `BootReceiver.kt`, `PixodoReplan.kt` | Background keep-alive: foreground service, 4-hour heartbeat, boot / update re-arm, and the native reminder replan that reads the state Flutter saved. |
| `android-flutter/lib/palettes.dart` | The 11 palettes (same colours as the web CSS). |
| `android-flutter/lib/main.dart` | App shell: welcome screen (first run), `Scaffold` + `AppBar` (brand, coin chip, settings), `NavigationBar` with TODAY / ROOM / CALM / FOCUS, `AnimatedSwitcher` page changes, FAB → new-task sheet (with a time wheel), settings page (theme grid, sound, haptics, language, data, stats, why), task sheet, swipe-to-dismiss queue. |
| `android-flutter/test/` | Widget tests that drive the real UI against the real Rust library + a render-preview test + a screenshot test (`preview-app-*.png`). |
| `pixodo-android.apk` | Universal APK: arm64-v8a + armeabi-v7a + x86_64 (51 MB). |
| `pixodo-android-arm64.apk` | arm64-only APK (19 MB) for most phones. |
| `windows-launch.bat`, `linux-launch.sh` | Desktop launchers for the web app (Edge/Chrome `--app` window). |

Sound: the app ships six tiny 8-bit WAVs (`android-flutter/assets/sounds/`: `done`, `coin`, `calm`, `buy`, `drop`, `start`) and plays them through a Kotlin `SoundPool` channel (`MethodChannel('pixodo/audio')`); sound + haptics each have a switch in Settings. The web app has a small WebAudio blip with a SOUND ON/OFF toggle in its footer. |

Both APKs are signed with the Android debug key (minSdk 24, targetSdk 36, `com.quinnmono.pixodo`).


## App UI (Android)

The Flutter app is a real app shell, not a page: top `AppBar` (brand, coin chip → jumps to ROOM,
theme and settings icons), Material 3 `NavigationBar` with three destinations, swipeable
`PageView`, a `+` FAB that opens a modal bottom sheet for the new task (title / why / when),
a modal theme sheet with 11 colour swatches + language switch, a task-detail bottom sheet
(steps, add-step, DONE / LET GO), swipe-left-to-let-go queue rows, haptics, snackbars,
an adaptive pixel launcher icon and a dark `#16161e` splash screen (Android 12+ splash API too).

**v4 feedback & motion**

- **Settings page** (`Icons.settings_outlined`): `Sound effects` and `Haptic feedback` switches
  (stored in the Rust state as `sfx` / `haptics`, commands `setSfx` / `setHaptics`), language,
  `EXPORT` / `IMPORT` (clipboard JSON), `DEMO`, `RESET`, and a link to the **WHY IT WORKS** page
  (the ten psychology notes: 2-minute start, TMT, if-then plans, Zeigarnik, effort counts, no red
  marks, coins, room as progress bar, calm bundling, spaced recall).
- **Sound design**: `done` (rising arpeggio) on completing a task, `coin` + a coin dropping into the
  jar on a calm tick, `buy` when furniture lands, `drop` on let go, `start` when a calm session begins,
  `calm` bell when a timed block ends. All respect the sound switch.
- **Animations**: a bought item **drops from above, bounces (bounceOut) and flashes** an accent
  outline before settling (`RoomPainter.anim` / `animT`); completing a task bursts pixel confetti
  (`BurstPainter`); a coin visibly falls into the jar on each calm tick.
- **Undo**: completing, letting go or buying shows a snackbar with `UNDO` that restores the state
  snapshot taken before the command.
- **Done today** list, `carried N days — still fine` line on old tasks, and a form to add a recall
  card (`+ ADD CARD` → question / answer → spaced review).

| Screen | |
| --- | --- |
| `preview-app-today.png` | TODAY (AppBar, effort blocks, NOW card, queue, FAB, bottom nav) |
| `preview-app-room.png` | ROOM (3D voxel room + shop) |
| `preview-app-calm.png` | CALM (meditation setup) |
| `preview-app-themes.png` | Theme sheet (11 palettes + language) |
| `preview-app-add-sheet.png` | New-task bottom sheet |
| `preview-app-today-sakura.png` | App repainted in the SAKURA palette |
| `preview-app-room-drop.png` | A newly bought plant dropping into the room (mid-animation) |
| `preview-app-settings.png` | Settings: sound/haptics switches, language, data, WHY IT WORKS |
| `preview-app-why.png` | WHY IT WORKS page (10 notes) |
| `preview-app-burst.png` | Pixel burst while completing a task |

## Themes (11)

| id | EN name | 中文名 | feel |
| --- | --- | --- | --- |
| `night` | TOKYO NIGHT | 东京夜 | deep blue-black, neon blue accent, orange numbers |
| `day` | TOKYO DAY | 东京夜·日 | paper-white light theme |
| `gb` | GAME BOY | Game Boy 绿磷 | 4-shade green LCD |
| `amber` | AMBER CRT | 琥珀终端 | amber mono terminal |
| `arcade` | NEON ARCADE | 霓虹街机 | yellow / magenta / cyan arcade |
| `sakura` | SAKURA | 樱花粉 | soft pink light theme |
| `moss` | MOSS | 苔藓绿 | forest green dark theme |
| `matcha` | MATCHA LATTE | 抹茶拿铁 | cream + matcha green, light |
| `fubuki` | SAKURA FUBUKI | 樱吹雪 | dark plum night, pink petals |
| `cinnabar` | INK & CINNABAR | 纸墨朱砂 | rice paper + ink + cinnabar red |
| `dosblue` | DOS BLUE | DOS 蓝 | classic blue-screen DOS palette |

The last four are the Chinese-named options proposed earlier (抹茶拿铁 / 樱吹雪 / 纸墨朱砂 / DOS 蓝).
Each palette recolours the whole app: chrome, dots, the 3D room (walls, floor tiles, rim light) and preview images.

## Language (EN / 中文)

- **Web**: the `中文` button in the top bar toggles `state.lang` between `en` and `zh` (button then reads `EN`).
  Dates, tabs, buttons, hints, toasts, the shop, the calm page, item names and the 7 → 11 theme names are all translated.
- **App (Flutter)**: language lives in the Rust state (`lang` + the `setLang` command, values `en` / `zh`),
  and the top bar has the same `中文` / `EN` toggle. `lib/main.dart` uses `tr(en, zh)`; `lib/palettes.dart`
  has `kZhNames` + `paletteLabel(pal, zh)`; item names come from `_itemZh`.
- Default is English; the choice is saved with the rest of the state.

## The 3D room

- A 12 × 12 × 7 voxel diorama: two back walls with wallpaper dots and rim light, a checkerboard floor, skirting, and **nine furniture items as real 3D boxes** (rug, poster, plant, lamp, window, bookshelf, bed, desk, cat).
- Orthographic camera: yaw around Y + 31° tilt, fit-to-frame, painter's ordering (floor decals first, then far → near), per-face shading (top 1.0, +z 0.84, +x 0.62).
- **Drag to turn** the room (25°–65°), double-tap to reset. Web: pointer events on the canvas. App: `GestureDetector` pan.
- The voxel model comes from Rust (`pixodo_catalog`) — the app only projects it. The web app has its own copy of the same boxes.

## Rules live in Rust (`pixodo_core`)

- 1 finished task = 1 coin; 10 calm minutes = 1 coin (dropped one by one into the jar, already-dropped coins are kept if you stop early)
- `buyItem` checks cost & duplicates; `addStep` / `toggleStep`; recall intervals 1 → 3 → 7 → 14 → 30 days
- 7-theme guard, calm minutes clamp 10–90, date maths for due dates (no chrono)
- C ABI: `pixodo_new`, `pixodo_demo(day)`, `pixodo_dispatch(state, cmd)`, `pixodo_catalog`, `pixodo_free`

```bash
cd android-flutter/rust/pixodo_core
cargo test                       # 8 tests, host
cargo ndk -t arm64-v8a -t armeabi-v7a -t x86_64   -o ../../android/app/src/main/jniLibs build --release
```

## Build the Android app

Needs: Rust + `cargo-ndk` + Android NDK, Flutter (tested with Flutter 3.50.4 / Dart 3.14.4), Android SDK 36.

```bash
cd android-flutter
flutter pub get
flutter test          # widget tests need the host lib: cp rust/pixodo_core/target/release/pixodo_core.dll libpixodo_core.so
flutter build apk --release
flutter build apk --release --split-per-abi
```

The APK bundles `libpixodo_core.so` for the three ABIs; the Dart side opens it with `DynamicLibrary.open('libpixodo_core.so')`.

## Web shortcuts

- `/` focus add box · `s` start 2:00 · `d` done · `Enter` add
- the room canvas: drag to turn, double-click to reset
- theme dropdown: 7 palettes

See `PSYCHOLOGY.md` for the research notes behind every feature (and section 6 for why the coin economy is designed the way it is).

## v5 — this pass

- **Welcome screen**: first run shows a welcome page (3 idea cards + LET'S START) — the Rust state keeps an `onboarded` flag; afterwards it never shows again.
- **Themes moved into Settings** (the extra palette button in the AppBar is gone); Settings has a 3-column theme grid.
- **Task reminders**: the new-task sheet has a `REMIND ME` button that opens a **time wheel** (CupertinoDatePicker, 24h). The time is stored in the task (`at`), shown on the NOW card / task sheet, and rings a chime + toast in-app; a native **AlarmManager** notification (`pixodo/notify` → `ReminderReceiver`) fires even when the app is closed. Completing / deleting a task cancels its alarm.
- **Calm session notification**: starting a calm session posts an **ongoing Android notification with a live countdown** (chronometer count-down style) and schedules a "Calm finished" alarm; stopping hides it.
- **Calm jar redesign**: a big **glass jar** (about a third of the screen) holding **block-built gold coins** that stack up bottom-up; each new coin **spins and falls slowly** into the jar. A breathing square now shows its phase (in / hold / out / rest).
- **FOCUS tab (Forest-like)**: pick 10/25/45/60 min → plant a pixel tree that grows with the session; leaving the tab / giving up **wilts the tree**; successful sessions join the forest strip. **Strong focus mode** locks the phone to the page (Android lock task / screen pinning), blocks tab switching and the back button, and needs a **long-press** to force unlock. Calls and messages are not blocked.
- **Living background**: a slow pixel landscape (ridged hills, pine silhouettes, crescent moon, drifting clouds, fireflies) behind every page, recoloured by the active theme.
- **More furniture**: +5 items → **14** (Wall Clock, Wall Banner, Floor Cushion, Record Player, Fish Tank).
- **Settings stats**: tasks done, effort blocks, trees, furniture owned.
- **Smoother page switching**: `AnimatedSwitcher` instead of a swipe `PageView`; the landscape is a `RepaintBoundary` driven by a `ValueNotifier` (≈9 fps stepping, pixel style), so page content is not rebuilt by it. `PopScope` handles the back button during focus.
- **Launcher icon fixed**: the adaptive foreground is a chamfered pixel frame that fills the circular mask (~66% of the canvas) instead of a small square in the middle; legacy icons redrawn too.


## v6 — this pass

- **Square jar, square coins**: the calm jar is now a square glass tank on a 32x40 block grid (lid slab, corner frame, glass shine, level marks). Coins are **square pixel coins** (dark rim, gold field, square hole, shiny corner) and they are **heaped** (a mound that narrows upward, jittered, drawn bottom-up) — not stacked one-on-one. The new coin spins on its vertical axis and falls to the top of the heap.
- **Farm replaces trees**: the focus page is a **4 x 3 field of plots** with pixel crops (10 min sprout, 25 min wheat, 45 min carrot, 60 min sunflower). Leaving the tab / giving up **withers** the crop (grey stub). 12 plots: when the field is full, the next crop **auto-harvests** the field first. Coins are paid by **harvest** at the same rate as calm (`floor(minutes / 10)` — 10 minutes = 1 coin, no inflation); dead crops pay nothing but can be cleared by harvest.
- **Notifications**: starting focus posts an **ongoing countdown notification** (`showFocus`, chronometer) plus an end alarm; a withered crop posts a "Focus ended" notice and cancels the countdown.
- **Backgrounds**: 4 animated pixel scenes — **HILLS, SEA (lantern boat, moon reflection, waves), CITY (lit windows, blinking antenna), DESERT (dunes, cacti, big sun)** — picked in Settings, stored in the Rust `bg` field, recoloured by the theme.
- **Sync across devices (no server)**: Settings → DATA → **COPY SYNC CODE** (base64 JSON with an `updatedAt` timestamp) / **PASTE SYNC CODE**. Pasting a copy that is newer than the local one adopts it; an older code is ignored ("already up to date").
- **Performance**: `DotsPainter` is now a single `drawRawPoints` batch (was ~32k drawRect calls — that is what made Settings choke); the landscape batches every colour into one Path; the breathing controller only ticks during a calm session; `_onTick` only rebuilds the countdown pages. Micro-benchmark in `test/perf_bench_test.dart`: 1080x1920 landscape 0.1–0.5 ms, dots 0.3 ms, jar 0.09 ms, farm 0.16 ms per paint (144 fps budget = 6.9 ms).
- **Tests**: Rust 12 (crops/harvest/auto-harvest/updatedAt), Flutter 19 (farm harvest, background picker, sync code, focus notifications, perf bench, screenshots).

## v7 — this pass

- **Strong focus is centred**: while a strong-focus session runs the app shows its own full-screen view — the countdown, the growing crop, the note and the `HOLD TO FORCE UNLOCK` bar sit on the screen centre (`_strongFocusView`), with no app bar or bottom nav; `PopScope` still blocks back.
- **All backgrounds animate**: HILLS already did; **SEA** got a rocking lantern boat + its reflection, a far sail, bigger waves and a shooting star; **CITY** got two lanes of moving cars (head/tail lights), windows that switch on and off, a road line and a blinking drone; **DESERT** got a rolling tumbleweed, a swaying camel caravan, a dust devil and a pulsing sun glow.
- **Coin heap fixed**: the heap is a **fixed slot template** (35 slots, bottom-up, brick-wall rows that narrow upward). Coin *i* always goes to slot *i* — adding a coin never moves the ones already there. Coins get a per-slot tone (dim / light / dark) so the mound reads as many separate coins. A new coin spins down to the top slot.
- **Frame rate**: `RoomPainter` now draws every box face as triangles in **one `drawVertices` call** (was 700+ path draws), wall dots and the 144 checker tiles became 2 Paths each → room paint **1.10 ms → 0.43 ms** with 20 items (measured in `perf_bench_test.dart`); background ticker 110 ms → 200 ms steps (5 fps pixel animation, half the layer repaints); page transition 180 ms → 140 ms; pages sit in a `RepaintBoundary`.
- **Room scenes**: NIGHT / DUSK / DAWN / DAY chips above the room. A scene recolours the walls and floor (warm dusk, pink dawn, bright day), stored in Rust `roomScene`.
- **More furniture**: +6 → **20 items** — Retro TV, Wall Mirror, Toy Robot, Tiny Piano, Hanging Lantern, Tall Palm (all checked for overlap against the old layout).
- **Recolour furniture**: owned items show 6 colourway swatches in the shop tile (hue-shifted with HSL, `tints` map in Rust, `setTint`). The room, the drop-in animation and the shop thumbnail all use the chosen colourway.
- **WebDAV multi-device sync**: Settings → CLOUD SYNC — WebDAV address / user / app password (stored in prefs, never in the synced state) → `SYNC NOW` pulls a newer copy or pushes ours (`updatedAt` wins). It also syncs quietly when the app is paused / resumed. `lib/sync.dart` is a small dart:io HTTP client; tested against a real local HttpServer (PUT/GET round-trip, 404, Basic auth). The clipboard sync code stays as the offline fallback.
- **Tests**: Rust 13 (room scene + tints guards), Flutter 25 (scene switch, tint swatch, 6 new items, strong-focus centring + hold-to-unlock, WebDAV save + round-trip, perf bench, screenshots incl. `preview-app-strong.png` / `preview-app-settings-sync.png`).

## v8 — this pass

- **Reminders survive in the background**: `KeepAliveService` is a low-priority foreground service (`specialUse`, channel `pixodo_alive` at `IMPORTANCE_MIN`, `START_STICKY`) with an ongoing notification ("PIXODO · running in the background / Task reminders arrive on time") that keeps the app alive so the AlarmManager alarms stay armed. The notification is localised from the saved `lang` and can be hidden by the user (min importance).
- **Heartbeat safety net**: every 4 hours an `AlarmManager` `setInexactRepeating` broadcast (`HeartbeatReceiver`) re-arms every reminder from the saved state — in case an alarm was dropped.
- **Reboot / update**: `BootReceiver` (BOOT_COMPLETED, MY_PACKAGE_REPLACED, QUICKBOOT_POWERON) recreates the channels, restarts the keep-alive service when wanted and re-arms reminders.
- **Native replan without Dart**: `PixodoReplan` reads the state Flutter saved in SharedPreferences (`flutter.pixodo.state`), skips done tasks, uses the same notification-id hash as Dart (`PixodoNotify.notifId`), drops dated reminders already in the past, rolls time-only reminders to the next occurrence (today or +24 h, default 09:00) and localises the reminder title.
- **Settings → BACKGROUND & REMINDERS**: a `Keep running in the background` switch (`keepAliveSwitch`, default ON, stored in Rust `keepAlive`, pushed to native over `MethodChannel('pixodo/system')`), `ALLOW EXACT ALARMS`, `IGNORE BATTERY OPTIMISATION` and `APP SETTINGS (AUTOSTART)` buttons, plus a status line ("exact alarms: allowed / not allowed · battery optimisation: ignored / on") from the native `status` call.
- **Tests**: Rust 15 (`keepAlive` default + old saved state without `keepAlive` still loads), Flutter 28 (keep-alive switch calls the system channel and is remembered; due-date alarm skips past dates).
