# Last Horizon — PortMaster Port for Anbernic RG34XXSP (cbepx-me StockOS MOD)

PortMaster package for **Last Horizon** (v1.2.0, by Pixeljam / Noodlecake Studios), tailored for the **Anbernic RG34XXSP** (Allwinner H700 `aarch64`, 720×480 3:2 display) running **cbepx-me Modified Stock OS** (`Anbernic-H700-RG-xx-StockOS-Modification`).

## Prerequisite (StockOS MOD Version)

- **Recommended:** **StockOS MOD v3.9.8 or newer** (e.g. v3.9.8 / v4.0.x) with PortMaster installed. Starting with v3.9.8, StockOS MOD includes the updated SDL2 (`2.28.5` with haptic support) and `GLIBC 2.38` required by `gmloadernext`.
- If you are on an **older StockOS MOD (< v3.9.8)** and `log.txt` reports `SDL not built with haptic (force feedback) support`, either update StockOS MOD to v3.9.8+ or apply kai4man's StockOS MOD PortMaster patch (linked in `kai4man/PortMaster-for-StockOS-MOD` issue #16).

## Creating `lasthorizon.port` from your own APK

**No game files are included.** You need your own Last Horizon Android APK (v1.2.0, arm64-v8a).
On a PC with [Python 3](https://www.python.org/downloads/), run:

```sh
python lasthorizon/tools/make_port_file.py LastHorizon.apk
```

It takes the game data and arm64 libraries from the APK, sets the screen to landscape and writes `lasthorizon.port`
into the `lasthorizon` folder. If your copy is split into several APKs, list them all. Do not share the file.

## Installation on RG34XXSP (cbepx-me StockOS MOD)

### Direct SD card copy

First create `lasthorizon.port` (see above), then copy these items onto your **TF2** SD card (or **TF1** ROMs partition if you only use one card) inside **`Roms\PORTS\`**:

1. `Last Horizon.sh` → `<SD>:\Roms\PORTS\Last Horizon.sh`
2. `lasthorizon\` folder → `<SD>:\Roms\PORTS\lasthorizon\`

Then insert the SD card into your RG34XXSP and launch **Last Horizon** from **RA Game → PORTS** (or **Game Room → PORTS**).

## Technical Details

- **Runner:** Official PortMaster `gmloadernext.aarch64` (`GLIBC >= 2.27`, statically linked `libzip`, SDL2 audio/video) — self-contained with zero extra runtime downloads required.
- **StockOS MOD Integration:** Sources `/roms/ports/PortMaster/control.txt` and `mod_Ubuntu.txt` automatically (enabling `RG34xxSP` `ANBERNIC-keys` mapping, `SDL_MALI_FORCE_STRETCH=1`, `LD_PRELOAD` for `/roms/lib64/libSDL2-2.0.so.0.2800.6`, and `/dev/dri/card0`), and resolves `GAMEDIR` cleanly across TF1 (`/mnt/mmc/Roms/PORTS`), TF2 (`/mnt/sdcard/Roms/PORTS`), FAT32, exFAT, and ext4.
- **Landscape Handheld Mode:** Configured with `"force_platform": "os_linux"` in `gmloader.json` and landscape orientation in `assets/options.ini`, unlocking Last Horizon's built-in desktop landscape renderer, full keyboard-navigable menus, and clean HUD without mobile touch overlays or Google Play Services popups.
- **Saves:** Stored in `Roms/PORTS/lasthorizon/saves/save.ini`.

## Controls (Anbernic RG34XXSP)

| RG34XXSP Input | In Flight | Title / Menus / Story |
| --- | --- | --- |
| **D-Pad / Left Stick / Right Stick** | Left/Right: Rotate ship, Up: Thrust | Navigate missions & options |
| **L1 / R1** | Rotate ship Left (CCW) / Right (CW) | — |
| **A / B / L2 / R2** | Main Thruster | Confirm / Start / Advance |
| **Start** | Pause / Resume | Confirm / Advance |
| **Y** | Return to Title Screen *(when paused)* | — |
| **X** | Toggle Mute (All On → Music Off → All Mute) | Toggle Mute |
| **Select** | Pause | Quit to PortMaster |
| **Select + Start** (or **Menu + Start**) | Exit to StockOS MOD | Exit to StockOS MOD |

## Troubleshooting

- **Check Logs:** Every launch writes a full log to `Roms/PORTS/lasthorizon/log.txt`.
- **If `SDL not built with haptic` appears in `log.txt`:** Upgrade cbepx-me StockOS MOD to v3.9.8+ (or install kai4man's StockOS MOD SDL2/GLIBC patch).
- **Customizing Controls:** Edit `Roms/PORTS/lasthorizon/lasthorizon.gptk` to remap any RG34XXSP button.
