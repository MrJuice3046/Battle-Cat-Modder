# Progress

Resume with "continue from PROGRESS.md". Last updated 2026-11-14.
Decisions made on your behalf are in DECISIONS.md (entries 23 onward are this run).
Checklists are in TESTING.md. The verification table is in VERIFICATION.md.

## Run of 2026-11-14

### Part 1: finish version 1 - DONE
- The .exe launch failure was fixed on 2026-11-13 and the .exe self-tested from an outside folder then.
  It was rebuilt again in Part 6 below.
- All presets and edit types are now covered by read-back (verify_all: 191 of 191 rows).

### Part 2: install beside the original - DONE, seen on the emulator
- core/axml.py edits the binary manifest of every split: package, provider authorities, the one
  permission, optional app name. No resources, dex or native code touched.
- Seen on BlueStacks: two app IDs installed together, both start, the existing copy's install record
  unchanged, the new copy starts at the language screen with its own data, no crash lines.
- Settings has the checkbox, app name and app ID ending. The "replaces the original" warning is hidden
  while it is on.
- Not shown: next to a genuine Play Store original (BlueStacks holds a modded copy under the original ID
  and I did not delete your save to put the original back); a real phone.

### Part 3: game update safety - DONE
- Compatibility check (core/compat.py) in the Changes tab: ok / name changed / no longer fits, with
  "Remove the ones that no longer fit". Checked with a 15.7.0 mod against the real 13.4.0 game.
- `python -m modmaker.verify_all [game_id] [--record]`: builds a mod covering every edit type, reads the
  APK back, prints a table, flags regressions. English 15.7.0: 191 of 191.
- Tested versions are in modmaker/data/tested_versions.json.

### Part 4: other regions - DONE as far as possible without the files
- Language code is read from the game's own localizable.tsv; separators and app IDs per region.
- Unit-tested with made-up Japanese, Korean and Taiwanese files. Marked UNTESTED REGION in the app.

### Part 5: mod sharing, local only - DONE
- .bcmod format, import button, drag and drop (real WM_DROPFILES messages), validation and clamping,
  refusal of bad files, combine with a conflict screen.

### Part 6: repackage and docs - DONE
- dist/BattleCatsModder.exe rebuilt (53.1 MB). Self-test from a temp folder with a bare PATH: fetched Java
  and build-tools, loaded the game, two dropped mods combined with a conflict, install beside, build
  (6596 values, read back: 0 missing, 0 unexpected), installed to BlueStacks as a second app.
  Evidence: output/exe_test/part6_full_run_result.json.
- README, CAPABILITIES.md and TESTING.md updated.

### Parts 7 to 11: task list (from the 2026-11-14 instructions)
Rule: start only after Parts 1-6 (done). Each part ends with `python -m modmaker.verify_all en_15.7.0`;
any row that passed before and fails now must be fixed first.

Part 7, full editing of what exists - DONE 2026-11-17 (read-back; one build seen starting on BlueStacks)
- [x] Stage settings: width, enemies on screen, spawn waits, background, time limit, music, boss music.
- [x] Rewards: XP and the first item-drop slot (chance, item, amount). Other drop slots left untouched.
- [x] Add and remove enemy rows, using the free rows each stage file ships with.
- [x] Unit values: max levels, unlock stage and chapter, purchase cost, upgrade costs.
- [x] Talents: each existing talent's max level and value ranges. The kind of talent is not editable.
- [x] Abilities on units without a data slot: the row is lengthened with the game's own per-column defaults.
- [x] Main story energy/XP/music/drop (stageNormal*.csv) and Zombie Outbreaks (stageZ*, stageNormal*_Z).
      Empire of Cats enemy strength: not stored in the APK data; stays disabled.
- verify_all en_15.7.0: 563 of 563 rows pass (was 191), 0 missing, 0 unexpected, no regression.
- Scenario part7 through the window: every check passed; the build installed beside the original as
  jp.co.ponos.battlecatsen.parts and started (stopped at PONOS's licence screen, which I did not accept).
- Seen in game: none of the Part 7 edits yet. See "Needs your check".
Part 8, new content - DONE 2026-11-17 (read-back; one build seen starting on BlueStacks)
- [x] New enemies: copy of an enemy whose art is inside the APK, new name and stats; usable in lineups.
- [x] New stages: appended to event-style maps (copy of a stage in the same map).
- [x] Player icons: replace an icon that is inside the APK with a same-size PNG; checked and refused otherwise.
- [x] New cats: built and unit-tested, but DISABLED for English 15.7.0: no cat has art for all its forms
      inside the APK (DECISIONS 44). How a player would obtain a new cat is also unsolved.
- [x] BCU import: researched, NOT built (stages do not convert; BCU has no licence). LICENSE_NOTES.md.
- verify_all en_15.7.0: 568 of 568 rows pass (new enemy, new stage, art copies, icon), no regression.
- Scenario part8 through the window passed; the build installed beside the original as
  jp.co.ponos.battlecatsen.parteight and started.
Part 9, no setup for players - DONE 2026-11-17 except the pack reader/writer (see below)
- [x] Own APK signing in pure Python (core/apksign.py): v1 (SHA-1 or SHA-256 as Android needs), v2, v3,
      written from Android's published specs. Own signature checker used when Google's tools are absent.
- [x] Own zip alignment (4 bytes, native libraries 4096), checked with Google's zipalign -c.
- [x] 20 different builds made on the built-in toolchain, every APK passing Google's apksigner and
      zipalign (`python -m modmaker.signer_check`). The built-in toolchain is now the DEFAULT; Java with
      apktool/apksigner is the fallback and an optional second check.
- [x] Java-free builds: the library's own zip unpack/pack (no apktool); app ID, version and certificate read
      without aapt or apksigner. A Java-free build was installed on BlueStacks and runs.
- [ ] NOT DONE: own game-pack reader/writer replacing the library's. Reason: the library's pack code is pure Python
      and needs no tools, so it adds nothing to install; an independent rewrite would need the encryption
      keys recovered from the game's native library (DECISIONS 53).
- Java: NOT required any more for building. Still needed only if you want Google's tools as a second check.
  ADB is still needed to pull from or install to a phone or emulator (BlueStacks brings its own).
- verify_all on the built-in toolchain: 568 of 568 rows pass; the arm64 phone build also verifies.
Part 10, research only - DONE 2026-11-17
- IOS_RESEARCH.md: feasible with heavy limits, not for most players (no legitimate decrypted IPA; 7-day
  re-signing with a free Apple ID).
- ANDROID_APP_RESEARCH.md: feasible with limits now that building needs no Java; new UI needed;
  about a 25 to 40 MB app plus 1.5 to 2 GB free space while building; 4 to 8 weeks.
Part 11, final repackage - DONE 2026-11-17
- dist/BattleCatsModder.exe rebuilt (53.2 MB). Self-test from %LOCALAPPDATA%\Temp\bcm_exe_part11 with
  PATH = System32 only and no JAVA_HOME: no Java and no build-tools found (java None, build_tools None),
  toolchain built-in. Game file imported; two dropped .bcmod files combined with a conflict; install
  beside ("Cats Exe Combo", jp.co.ponos.battlecatsen.exe); one new stage (Stories of Legend map 0
  stage 9 "Exe New Stage") and one new enemy (792 "Exe New Enemy"); New cat disabled with its reason
  shown (DECISIONS 44). Build: 6596 values, 899 files, 65 s. All 5 APKs pass Google's apksigner (v2+v3,
  v1 on InstallPack) and zipalign -c afterwards. Installed to BlueStacks and running (pid seen, no crash).
  Evidence: output/exe_test/part11_full_run_result.json.
- First install attempt was refused: the old .exe test copy had been signed with another key (new folder,
  new key). That old test copy was uninstalled and the run repeated. See DECISIONS 54.
- README, CAPABILITIES.md, TESTING.md and tested_versions.json updated.
- Found: the old .exe test copy (Part 6, custom app name) logged one crash in the game's background alarm
  receiver at 20:33 ("String resource ID #0x0"). Not seen in the new copy so far. Listed under Needs your check.

### Release 2.0.0 - 2026-11-18
- release/BattleCatsModder.exe (53.1 MB), the only file in release/. Built by build_exe.ps1 (tests, module
  checks, no developer modules, no UPX, Windows file details 2.0.0).
- Library name removed from code, UI, logs and player docs (DECISIONS 56); signing key moved (57).
- Checked with packaging/check_release.ps1 from a fresh outside folder, bare PATH, no JAVA_HOME: java None,
  build_tools None, all 12 steps pass (game load, drop/combine with conflict, install beside, new stage, new enemy,
  build 6596 values). Its APKs pass apksigner and zipalign. 0 library mentions in that run's log.
  Evidence: output/exe_test/release_2.0.0_check.json.
- Key migration checked in the older test folder: old folders renamed, same key carried over.
- Not done: install of the release build (BlueStacks was not running, ADB refused). Themida not run (DECISIONS 59).
  Clean-PC test still needs a second PC (TESTING.md part A).

## What is on BlueStacks now
- jp.co.ponos.battlecatsen: NOT original. Checked 2026-11-17: signed with this project's key (3ac9fabc...), replaced by a mod build on 2026-11-13 19:10 (before install beside existed). Pulling it is correctly refused; an original bundle is at %LOCALAPPDATA%Tempbcm_exe_part11game_en_15.7.0.apks and in work/games/en_15.7.0.
- jp.co.ponos.battlecatsen.exe: "Cats Exe Combo", the build made by the .exe in Part 6.

## Needs your check
| What | How |
|---|---|
| Part 7 copy "Cats Part 7" opens (accept the game's licence yourself) | BlueStacks home screen |
| In it: Earthshaker (Stories of Legend 1) wider, 12 enemies at once, XP 31337, drop = 4444 XP 100% | Play the stage |
| In it: Earthshaker's last enemy row is gone and a new enemy (ID 3) appears 2 times at 250% | Play the stage |
| In it: Actress Cat max level 77, first upgrade costs 1 XP, first talent max level 15 | Upgrade menu, talents |
| In it: Cat (first unit) targets Aku | Unit description / fight an Aku enemy |
| Part 8 copy "Cats Part 8": a new enemy "Scenario Brute" (HP 123456) appears in Stories of Legend 1 stage 2 | Play the stage |
| In it: Stories of Legend map 1 has an extra stage "Scenario Stage" (energy 2), name picture missing | Map screen |
| In it: one icon is a solid pink square | Wherever that icon shows |
| Main story energy values look right (Empire of Cats file says 5, which may be scaled) | Stage select |
| "Cats Exe Combo" (rebuilt 2026-11-17 by the Java-free .exe) icon exists next to the game and opens | BlueStacks home screen |
| In it: Stories of Legend map 1 has a new stage "Exe New Stage" (energy 7, base HP 123456) | Map screen, play it |
| In it, after leaving it closed a while: no "has stopped" message from the background alarm | Watch for a crash popup; if it appears, the custom app name is the likely cause |
| In it: first cat is "Combo Cat", HP x10 on every cat (first cat 5000 at level 1), speed 33 | Upgrade menu / first battle |
| In it: enemies drop x10 money | Kill any enemy |
| In it: Earthshaker (Stories of Legend) gives 2468 XP | Clear the stage |
| Your original copy still has its progress | Open the normal Battle Cats |
| Whether purchases, sign-in, ads and sharing work in the renamed copy | Optional; expected to fail |

## What you need to supply for things only you can do
- Real phone: an Android phone (any 64-bit, ideally with the game installed from the Play Store) and a USB
  cable; follow TESTING.md part B. Best is to pull the game from that phone so the build fits it.
- Second PC: copy dist/BattleCatsModder.exe only; follow TESTING.md part A.
- Other regions: for each of jp, kr, tw, either a phone/emulator with that region's game installed from the
  Play Store (pull it in Settings), or an original APK/XAPK file of it. Then run
  `python -m modmaker.verify_all <game_id> --record`.
- Licence: the new terms you mentioned, so the README and Settings can state them.
- Play Store original next to a renamed mod: install the real game on BlueStacks again (this deletes the
  modded copy's save there) and install a beside build.

## Known problems
- BlueStacks ADB can hang; installs time out after 8 minutes, reconnect and retry once.
- Two different adb versions on one PC fight; the emulator's own adb is now preferred.
- The PC is short on memory; one build at a time.
