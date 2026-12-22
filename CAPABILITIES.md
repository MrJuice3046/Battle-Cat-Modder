# Game-file library capabilities for Battle Cats Modder

Tested 2026-11-12 against The Battle Cats **en 15.7.0** (XAPK split bundle),
the game-file library 2.0.0, Windows 11, Python 3.12, Temurin 21,
Android build-tools 35.0.0. Server pack download was off for every test.

## Status update, 2026-11-14

This file was written during Step 0 and describes the library as found then. Since
then the app stopped using the library's own writer and its package rename. What
changed:

- **Edits** are written as single-cell changes to the original game text
  (core/csvtext.py). Problems 2, 3 and 4 below no longer apply to builds made
  by the app.
- **Install beside the original now works** for split bundles and single
  APKs. The app edits the binary manifest of every split directly
  (core/axml.py): the package attribute, the eight provider authorities and
  the one permission that carry the app ID, and optionally the app name.
  Resources, dex files and native libraries are not touched. Seen on
  BlueStacks: two copies with different app IDs installed together, both
  start, the existing copy's install record unchanged, the new copy starts
  with its own fresh data. Not yet seen: against a Play Store original, or on
  a real phone. In the renamed copy, purchases, ads, sign-in and sharing may
  not work, because the original app ID is also written into the game's code
  next to its purchase and "presents" server addresses, and that is left alone.
- **Every supported edit type is verified by a command**,
  `python -m modmaker.verify_all`, which builds a mod touching each type,
  reads the finished APK back and writes VERIFICATION.md. English 15.7.0:
  191 of 191 rows pass.
- **XP reward** is editable. Item drops are still disabled.
- **Japanese, Korean and Taiwanese** file names, separators and app IDs are
  implemented and unit-tested against made-up files, but have never been run
  against a real copy. They are marked untested in the app.
- **Tested versions** are listed in modmaker/data/tested_versions.json.

## Status update, 2026-11-17 (Parts 7 to 11)

- **Full editing of what exists** (Part 7): all stage settings, rewards (XP,
  first item drop), adding and removing enemy rows, abilities on rows that
  had to be lengthened, unit levels and costs, talents, main story energy,
  Zombie Outbreak stages. Every type is in the verification table.
- **New content** (Part 8): new enemies and new stages copied from existing
  ones, icon replacement with a player-supplied PNG. New cats are disabled
  for English 15.7.0 (no cat has art for all forms in the APK). No Battle
  Cats Ultimate importer (see LICENSE_NOTES.md).
- **No Java** (Part 9): the app now packs with the library's own zip code (no
  apktool), and aligns and signs with its own code (APK Signature Scheme v1,
  v2 and v3; core/apksign.py). It reads app IDs and certificates itself
  (no aapt, no apksigner). This became the default after 20 different builds
  passed Google's apksigner and zipalign. Java and Google's tools are now
  optional, used only as a second check. ADB is still needed for devices.
- **Verification:** `python -m modmaker.verify_all en_15.7.0`: 568 of 568
  rows pass on the Java-free toolchain.
- The sections below are the original Step 0 findings and are kept for the
  record; where they disagree with the updates above, the updates are current.

## What the status words mean

- **Builds**: the edit was applied, packed into signed split APKs, and read
  back out of the packed game files with the new value. Not yet seen in game.
- **Applies**: the edit was applied in memory and the changed cells were
  checked against the original files. Not packed, not seen in game.
- **Broken** / **Not supported**: ran and failed, or the library has no code for it.

Nothing is marked "works" yet. That word is reserved for edits confirmed on a
phone, and no build has been installed so far.

## Build pipeline

| Item | Status | The library used | Notes |
|---|---|---|---|
| Download APK by version and region | Builds | `Apk.get_latest_version`, `Apk.download` | Sources are APKPure, Uptodown and a GitHub URL list, not the game's servers. en latest came down as an XAPK. |
| Extract XAPK | Builds | `ModLoader.initialize_apk` | Only after redirecting the library's working folder (see Problems 1). |
| Read game data without server packs | Builds | `download_server_files=False` | All stats, names and stage data needed for version 1 are in the APK. |
| Pack and sign split APKs | Builds | `ModLoader.apply` | 5 split APKs, all pass `apksigner verify`, one shared certificate. |
| Round trip with no edits | Builds | `ModLoader.apply([])` | Signed build produced; cat 0 reads back unchanged. Not installed yet. |
| Custom package name | **Broken for XAPK** | `Apk.set_package_name` | Only the base APK is renamed; the other 4 splits keep the old package, so Android will refuse the set. |
| Custom app name | Not verified | `Apk.set_app_name` | Call returned True in the same build as the broken package rename. Not checked separately. |
| Single-file `modded.apk` output | Not supported for this version | | 15.7.0 only exists as a split bundle. Output is 5 APKs (or one `.apks` file holding them). |

## Cats

| Edit | Status | The library used | Notes |
|---|---|---|---|
| List all cats, names, forms | Builds | `Cat.get_total_cats`, `Cat.read(read_anim=False)` | 882 cats; every one has a stats file and a name file in the APK. |
| Name | Builds | `CatForm.name` | "Cat" to "Modder Cat" in the test build. |
| Cost | Builds | `FormStats.cost` | 50 to 5 in the test build. |
| HP, attack, speed, range, recharge, knockbacks, attack frequency | Applies | `FormStats.hp`, `attack_1_damage`, `speed`, `attack_range`, `recharge_time`, `kbs`, `attack_interval` | Exactly the 8 intended cells changed, plus row padding (see Problems 3). |
| Description | Applies | `CatForm.description` (list of 3 lines) | |
| Per-form edits (2nd, 3rd form) | Applies | `Cat.get_form_create(CatFormType.X)` | Other forms' values untouched. 4th (ultra) form not tested. |
| Trait targeting | Applies | `FormStats.target_red`, `target_alien`, `target_aku`, ... | |
| Abilities | Applies | `FormStats.strong`, `area_attack`, `crit_prob`, `freeze_*`, `wave_*`, `surge_*`, `knockback_immunity`, ... | Only this sample was run; about 100 ability fields exist. |
| Multi-hit damage (2nd and 3rd hit) | Not tested | `attack_2_damage`, `attack_3_damage` | A "x10 damage" preset must scale all three. |
| Talents, unlock cost, max level, evolve text | Not tested | `CatTalents`, `UnitBuy`, `CatEvolveText` | Out of scope for version 1. |

## Enemies

| Edit | Status | The library used | Notes |
|---|---|---|---|
| List enemies and names | Applies | `Enemy.read_name`, `Enemy.read_stats` | Stats in `t_unit.csv`, names in `Enemyname.tsv`, both in the APK. |
| HP, damage, speed, range, money drop | Applies | `EnemyStats.hp`, `attack_1_damage`, `speed`, `attack_range`, `money_drop` | Exactly the 5 intended cells changed. |
| Name | Applies | `Enemy.name` | Side effect: trailing spaces stripped from about 150 other enemy names. |

## Stages

| Edit | Status | The library used | Notes |
|---|---|---|---|
| Browse maps and stages | Applies | `Map.read` | 21 of 22 map types read (see table below). |
| Base HP | Applies | `Stage.base_health` | |
| Energy cost | Applies, except main story | `MapStageDataStage.energy` | Empire of Cats, Into the Future and Cats of the Cosmos have no energy value the library can read. |
| Enemy lineup (enemy, magnification, spawn time, count) | Applies | `StageEnemyData.enemy_id`, `magnification`, `start_frame`, `max_enemy_count` | Highest risk item, see Problems 4. |
| XP reward, item drops | Applies | `MapStageDataStage.xp`, `drop_items` | Only the first drop slot was tested. |
| Stage names | Not usable | `Stage.name` | In-game stage names are images, the text is only used for sharing. |

Map types readable with map index 0 (stages found):
Empire of Cats 53, Into the Future 48, Cats of the Cosmos 48, Stories of
Legend 8, Regular Event 3, Collab 8, Extra 3, Dojo Ranking 1, Dojo Catclaw 1,
Tower 50, Challenge 1, Uncanny Legends 1, Drink 3, Gauntlet 20, Enigma 1,
Collab Gauntlet 20, Behemoth 20, Aku 49, Labyrinth 113, Zero Legends 1.
**Outbreaks: 0 stages (not readable). Legend Quest: 48 stages but no enemy
lineups.**

## What is inside the APK and what is not

Inside the APK (moddable under the no-server rule), 15,617 files:

- Cat stats for all 882 cats (`unitNNN.csv`), unlock data, talents data
- Cat names and descriptions for all 882 cats
- Enemy stats, names and descriptions
- 6,357 stage files, 1,279 map data files, map and stage options, drop data
- UI text (`localizable.tsv`)

Not in the APK:

- Cat sprite sheets: 868 of 882 cats have no sprite image in the APK. The
  game downloads these itself after install.
- The APK holds only 361 images in total, so most art is server-side. Audio
  was not checked.

I cannot list the server packs' contents without downloading them from the
game's servers, which the project rules forbid. So this is unconfirmed: if a
server pack carries its own copy of a stats or stage file, the game might
prefer it over the modded one. The phone test will show this (the cost change
would not appear).

## Device requirements of this XAPK

Read from the APK manifests (with `aapt` at the time; the app now reads them itself):

- CPU: **arm64-v8a only**. The single native-code split is
  `config.arm64_v8a`; there are no x86, x86_64 or 32-bit ARM libraries.
- Android: **minSdkVersion 32** (Android 12L) or newer. This is probably the
  device variant APKPure captured rather than the game's true minimum, but
  this bundle will not install on anything older.
- OpenGL ES 3.0 required.

A PC emulator therefore needs Android 12L or newer plus ARM64 translation.

## Emulator test (BlueStacks 5.22, Android 9, x86_64)

- The downloaded arm64 bundle was refused: `INSTALL_FAILED_OLDER_SDK`
  (needs SDK 32, instance is SDK 28).
- The Play Store copy already installed in the instance was 15.7.0 in a
  different variant: x86_64, minSdk 24, hdpi. Its five APK files were pulled
  with `adb pull` (app files only) and used as the input instead. Base APK
  carries the genuine PONOS signature.
- First build from it was refused: `INSTALL_PARSE_FAILED_MANIFEST_MALFORMED`
  (see Problems 7). Rebuilt with `decode_resources=False`.
- Second build **installed and starts**: no crash in the log, game reaches
  the language selection screen. The cat name and cost have not been looked
  at in game yet.

## Problems found

7. **Decoding resources breaks split bundles.** apktool decodes the base APK
   on its own and cannot resolve resources stored in other splits (here the
   notification icon in the density split). It writes `@null`, and Android
   refuses the install. Builds must use `decode_resources=False`. With that
   setting the manifest is left alone, so problem 6 goes away, but the app
   name and package name cannot be changed through the library at all.

1. **Windows Controlled Folder Access blocks the library.** The library hardcodes
   `Documents\tbcml` for temp files and the signing keystore. This PC blocks
   Python from writing there, and the error is a misleading "file not found".
   Workaround in use: point the library at `work\library` inside the project.
   The app must do the same, since many players will have this setting on.
2. **the library damages `localizable.tsv` on every build that has a mod.** Any
   value containing `//` is cut short, so all 30-plus URLs in the game text
   become `https:`. Workaround in use: put the original file back after
   applying mods.
3. **the library rewrites more than the edited cells.** Editing one cat pads its
   row from 52 to 111 columns with default values and strips comments.
   Editing one stage rewrites every stage in that map, plus `Stage_option.csv`
   and the stage name file. The values I checked look like harmless padding,
   but only an in-game test can confirm that.
4. **Main story stages get a magnification of 0 written into every enemy
   row**, where the original has an empty cell. If the game reads 0 literally,
   enemies in the whole chapter could break. Needs a phone test before the
   Stages tab is built.
5. **Package rename does not cover split APKs** (see Build pipeline).
6. **the library always sets `debuggable=true` and `allowBackup=true`** in the
   built app. There is no switch for it.

## Consequences for the plan

- Output is a set of split APKs, not one `modded.apk`. The install message in
  the app has to explain a split installer.
- "Install alongside the original" does not work yet. Until the package
  rename is fixed for all splits, the modded game replaces the original.
- The engine needs a "restore untouched files" step after the library applies mods.
- The Stages tab should wait for an in-game check of problem 4.
- Players need Java plus `apksigner` and `zipalign`. Google's SDK licence
  does not allow redistributing the SDK, so the app cannot simply bundle the
  build-tools folder.
