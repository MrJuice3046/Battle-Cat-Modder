# Battle Cats Modder

A Windows desktop app for modding The Battle Cats. Pick your changes in a GUI, press Build, and get modded APK files to install on Android.

This is an **APK modder**, not a save editor. It modifies game data files (cat stats, enemy stats, stages, etc.) inside the APK. It never reads or changes save files, never touches accounts or transfer codes, and **never contacts the game's servers**.

**The game is never included.** You supply your own APK.

> This project is an unofficial fan tool and is not made or endorsed by PONOS.

---

## What You Can Mod

| Category | What's Editable |
|----------|----------------|
| **Cats** | HP, attack damage, speed, range, cost, recharge time, knockbacks, attack frequency, name, description, trait targeting, abilities (per form) |
| **Enemies** | HP, damage, speed, range, money drop, name |
| **Stages** | Base HP, width, enemy limit, time limit, background, music, energy cost, XP reward, item drop, enemy lineup (add/remove/edit rows) |
| **Cat Levels** | Max level, max plus level, unlock cost, upgrade costs, talents (levels and values) |
| **New Content** | New enemies and stages cloned from existing ones, icon replacement |
| **Presets** | 17 one-click mods (x10 damage, cost 0, easy mode, hard mode, slow enemies, etc.) |
| **Bulk Edit** | Select multiple cats/enemies, multiply or set a stat across all of them |
| **.bcmod Files** | Save, load, export, import, combine, and share mods as small portable files |
| **Install Beside** | Give the mod its own app ID so it installs next to the original game |

---

## How It Works

1. **Get the game**: Pull the APK from a connected phone/emulator, or select an APK/XAPK/APKS file
2. **Make changes**: Use the Cats, Enemies, Stages, and Presets tabs
3. **Build**: Press Build. The app decrypts the game packs, applies your cell-level edits, re-encrypts, repacks the APK, and signs it
4. **Install**: Copy the output APK to your phone or install directly to an emulator

The app handles everything internally: unpacking, decryption/encryption of game packs (via TBCML), cell-patching CSV data, APK repacking, alignment, and signing. Java is not required.

---

## Setup

### Using the .exe (Recommended)

1. Put `BattleCatsModder.exe` in its own folder (e.g. `C:\BattleCatsModder`). It creates `work/`, `tools/`, `output/`, and `mods/` folders next to itself.
2. Start it. Nothing else is needed to build.
3. (Optional) Set up ADB for pulling the game from a device or installing directly. Settings tab has a one-click setup.

### Running from Source

```
git clone <this repo>
cd BattleCatsModder
pip install tbcml
python -m modmaker.main
```

Requires Python 3.10+. See `packaging/BUILDING.md` for building the exe.

---

## Sharing Mods

Mods are saved as `.bcmod` files, which are small JSON files containing only your changes (never game data). Send the file to someone, they drop it on the app window or use Import. Values are validated and clamped to safe ranges on import.

---

## After a Game Update

The app auto-upgrades TBCML (the game-file library) in the background on startup, so new game versions are supported as soon as the library is updated. After a successful build on a new version, it is automatically recorded as compatible so the untested-version warning won't appear again.

If a major update changes the game's encryption or pack format, you may need to wait for a TBCML update. Check the TBCML Discord or GitHub.

---

## Technical Overview

For modders and developers who want to understand how it works:

- **Game data lives in encrypted .pack/.list archives** inside the APK's `assets/` folder. TBCML handles the decryption.
- **All game stats are CSV/TSV files** inside those packs. Cat stats are in `unitXXX.csv` (one per cat), enemy stats in `t_unit.csv`, stage data in `stageXX_YY.csv`.
- **Cell-patching**: The app edits individual cells in CSV files rather than rewriting whole files. This preserves the original file's formatting, comments, and whitespace byte-for-byte.
- **TBCML** handles pack decryption/encryption. The app handles everything else: CSV parsing, cell patching, APK signing, install-beside, and the GUI.
- **No server contact**: The app never reaches out to PONOS's servers. It only reads and writes local files.

For the full deep-dive, see **The TBC Modding Bible** (linked below).

---

## Documentation

- **[The TBC Modding Bible](https://docs.google.com/document/d/1XQbS56i0adfMg5T1AE04wFzHdpxaRAPWlaw-YU9vRRs/edit)** -- A comprehensive 19-chapter guide covering everything about Battle Cats modding: how the game stores data, the build pipeline, cat/enemy/stage data formats, cell-patching, presets, the .bcmod format, APK signing, regions, field references, practical recipes, troubleshooting, and how to build your own mod tool.
- `HOW_TO_RUN.md` -- Quick start guide for the exe
- `CAPABILITIES.md` -- Detailed feature list and known limits
- `DECISIONS.md` -- Architecture decisions and why things are built the way they are

---

## Known Limits

- **Tested with English 15.7.0** (seen in game) and English 13.4.0 (build verified). Japanese, Korean, and Taiwanese regions are implemented but untested.
- **New cats** are disabled in English 15.7.0 (no cat has all art forms bundled in the APK).
- **Item drops**: Only the first drop slot is editable.
- **Talents**: Existing talents only; the kind of talent cannot be changed.
- **Art, animations, and sounds** downloaded by the game after install cannot be modded (they are not in the APK).
- See `CAPABILITIES.md` for the full list.

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| "No game is loaded yet" | Open Settings, pull the game from a device or select an APK file |
| No device found | Enable USB debugging on phone, or enable ADB in emulator settings |
| "Different signature" on install | The installed mod was signed with a different key. Copy your `work/` folder, or uninstall the old mod first |
| Build fails | Check the message for which stage failed. Full details in `work/logs/modmaker.log` |
| Values changed by themselves | Numbers are clamped to safe ranges automatically |

---

## Credits and Thank You

**Built on [TBCML](https://github.com/fieryhenry/tbcml) by fieryhenry.** TBCML reverse-engineered the game's encryption, mapped out hundreds of data files, and built a usable Python API on top of all of it. Battle Cats Modder uses TBCML for pack decryption and game data reading. Without fieryhenry's work, this project would not exist.

**Thank you to the TBCML Discord community** for help with data formats, testing, and figuring out the weird edge cases.

---

## License

Open source under the **GNU General Public License v3.0 or later** (see `LICENSE`).

Battle Cats Modder is built on TBCML by fieryhenry (GPL-3.0), so the whole project is GPL-3.0-or-later. The game itself is never included; you supply your own copy.
