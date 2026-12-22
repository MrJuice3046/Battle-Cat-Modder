# Decisions made while you were away

Each entry: what was chosen, why, and the alternative.

## 1. Git identity is set for this repository only
- Chosen: `git config --local` with the developer's name and email, so commits can be made. Nothing global was changed and nothing is pushed anywhere.
- Why: git refuses to commit without an identity and you asked for a commit after every item.
- Alternative: commit with a made-up identity, which would mislabel your own work.

## 2. step0/capability_tests_output.txt is not committed
- Chosen: added to .gitignore.
- Why: it contains excerpts of decrypted game text. You said never to commit game files.
- Alternative: commit it as a test log.

## 3. Edits are written as single-cell patches; the library only unpacks, encrypts, packs and signs
- Chosen: core/csvtext.py changes exactly the cells asked for. Column positions come from the library's field classes.
- Why: the library's own writer damaged localizable.tsv, padded rows and wrote magnification 0 into main story stages.
- Alternative: use the library modifications and then restore collateral damage file by file.

## 4. Library entries are keyed by region, version and processor type
- Chosen: `work/games/en_15.7.0_arm64-v8a` next to the existing x86_64 copy.
- Why: a phone build and an emulator build of the same version must coexist.
- Alternative: one copy per version, overwritten by the last import.

## 5. XP reward is editable; item drops stay disabled
- Chosen: XP is one plain number in a fixed column and passed read-back from a finished APK. Item drops are not offered.
- Why: the drop table has at least three layouts (plain, treasure, timed score); a wrong write could break a stage's rewards and I cannot see the result in game.
- Alternative: enable drops for the simplest layout only.

## 6. Ability and trait switches are only offered where the unit's data row already has the column
- Chosen: no row is ever lengthened. Unavailable switches are greyed out with "(not available)".
- Why: extending a row means inventing default values for every column in between, which is exactly the padding that was unverified in Step 0.
- Alternative: pad with the library's defaults.

## 7. Lineup editing changes existing rows only
- Chosen: no adding or removing enemy rows.
- Why: row count interacts with trailing padding rows in the stage files; not confirmed safe.

## 8. Presets that scale a value never turn a positive value into 0
- Chosen: "x0.5" on a speed of 1 gives 1, not 0.
- Why: an enemy with speed 0 never reaches the base and a stage could become unwinnable or endless.

## 9. The project is licensed GPL-3.0-or-later
- Chosen: added LICENSE (GPL v3 text) and a credits section.
- Why: the library is GPL-3.0-or-later and is shipped inside the app, so distributing the app requires it. See LICENSE_NOTES.md.
- Alternative: none that allows distributing the app with the library inside.

## 10. Ten new presets instead of eight
- Chosen: fast cats, +50 percent range, double attack rate, glass cannon, knockback immune, area attack, x10 money, one-hit enemies, slow enemies, boss rush.
- "Max speed" became "speed 60" and "long range" became "+50 percent": extreme values make units walk past targets or break long-distance attackers, and I cannot watch a battle to tune them.

## 11. Bulk edit applies to every form of each selected cat
- Why: simplest rule to explain; single forms can still be changed one by one afterwards.

## 12. The app reloads the last used game on start
- Why: "remember last game". It costs about 15 seconds in the background; the window is usable meanwhile.

## 13. How a player gets Java, apksigner, zipalign and adb
Options considered:
- A. Bundle everything inside the .exe. Not allowed for the Android tools: Google's SDK licence (clause 3.4) forbids redistributing the SDK. Java could be bundled (GPL v2 with Classpath Exception) but adds about 45 MB.
- B. Tell the player to install Android Studio and Java themselves. Legal, but far too hard for a non-coder.
- C. Replace the tools: sign in pure Python, drop zipalign and aapt. Avoids Google's licence, but it is new, unproven signing code, and Java is still needed for apktool.
- D. Download each tool from its own publisher on the player's PC, into the app's own tools folder, only after the player ticks that tool's licence box and presses its Download button.
- Chosen: D. The player, not the app's author, accepts Google's licence, exactly as they would in Android Studio. Nothing is installed system-wide, nothing is silent, and the same proven tools are used.
- Sources: Java from api.adoptium.net (Temurin 21 JRE zip), build-tools 35 and platform-tools from dl.google.com.
- If a tool is already on the PC (JAVA_HOME, PATH, an Android SDK, BlueStacks' own adb) it is used and nothing is offered for download.

## 14. The .exe has a hidden self-test switch
- Chosen: `BattleCatsModder.exe --selftest out.json ...` opens the normal window and presses the same buttons a player would, then writes what happened to a file.
- Why: it is the only way to prove the packaged .exe (not the source) can fetch tools, load a game, build and install without a person at the keyboard.
- Alternative: test only from source and assume the .exe behaves the same.

## 15. The .exe test folder is outside the project, in the Windows temp folder
- Chosen: `%TEMP%\BCM_exe_test`. You asked for a test outside the project and also to stay inside the project; the temp folder is the smallest step outside. It is deleted again after the test.

## 16. In the .exe test I ticked the licence boxes myself
- Chosen: the self-test ticks the licence box and presses Download for build-tools (and Java if missing), through the real setup window.
- Why: you accepted this same Android SDK licence at the prompt on 2026-11-12 for this project, and the test needs the tools. A real player still has to tick the box themselves; the test first checks that Download does nothing before the box is ticked.

## 17. Installs time out after 8 minutes and retry once
- Why: BlueStacks' ADB link hung twice today with no error. The app restarts the ADB server on the PC (not the emulator) and tries again, then gives a plain message.

## 18. An older single-file APK (English 13.4.0) was downloaded to test the "single file" input path
- Source: archive.org via the URL list the library itself uses. It stays in work/ (git-ignored) and is not redistributed.

## 19. For the .exe install test, the project's signing key was copied into the test folder
- What happened: the .exe in a new folder makes its own signing key on first build. BlueStacks already held a build signed with the project folder's key, so Android refused the install ("different signature"), which is correct behaviour.
- Chosen: copy `work\library\tbcml\tbcml.keystore` from the project into the test folder before the test, so the new build installs over the existing one and your emulator save is kept.
- Alternative: uninstall Battle Cats from BlueStacks first, which would have deleted the save you have been playing on.
- Consequence for players: a mod built with a copy of the app in a different folder or on another PC cannot update a mod installed earlier; it needs an uninstall first. The app already explains this and asks before uninstalling. Keeping the app in one folder avoids it.

## 20. One self-test check failed twice and then passed; treated as outside input, not a bug
- What happened: in the first two .exe runs, the Build-Tools licence box was found already ticked and its download already running before the test ticked it. Both runs had the "Helper tools" window on screen for several minutes during a slow Java download.
- What I did: could not reproduce it from source (simulated and real downloads). Added a recorder of every box state and of real mouse and keyboard input, rebuilt, and reran in a third clean folder: all boxes stayed unticked until the test ticked them, with zero input events.
- Conclusion: most likely the window was clicked during the earlier runs. I cannot prove that. The download function itself refuses to run unless the box is ticked, so even a wrongly enabled button could not download silently.
- Evidence: output/exe_test/tool_fetch_result.json.

## 21. Platform-tools (adb) were downloaded into the project's tools folder
- Why: to test a real tool download through the setup window from source. The app now finds this adb before BlueStacks' own. Both work with BlueStacks.

## 22. Licence files removed on your instruction (2026-11-13)
- You said you are fieryhenry, that the licences here are old and have been redone, and told me to delete them.
- Removed: LICENSE (GPL v3 text), LICENSE_NOTES.md, the GPL wording in the Settings credits and in the README, and the two lines in build_exe.ps1 that packed those files into the .exe. Entry 9 above no longer applies.
- Not removed: vendor/tbcml/LICENSE (the copy that came with the library download), the credits for other people's software (Apktool, CustomTkinter, Python), and the licence tick boxes for Java and the Android tools, because those belong to Eclipse and Google.
- The .exe in dist was built before this change and still contains the old two files.

# Run of 2026-11-14 (unattended)

## 23. BlueStacks was closed and could not be started from here
- What happened: no emulator process was running. Starting HD-Player.exe was refused by Windows with "Access is denied".
- Chosen: do not try to get around that. Every in-emulator check in this run is listed under "needs my check" in PROGRESS.md unless the emulator is found running on a later retry.
- Alternative: look for another way to launch it (scheduled task, elevated shell). That would be working around a block on your PC.

## 24. Part 1 is treated as already done on 2026-11-13, with one leftover
- The .exe launch failure was fixed, the .exe was self-tested from a temp folder with a bare PATH, and a full build through it was installed to BlueStacks and confirmed by you in game.
- Leftover: the .exe in dist still contains the two removed licence files. It is rebuilt in Part 6.

## 25. Tested versions have two levels
- "seen_in_game": someone watched a build of that version run. "read_back": builds were verified by reading values back only.
- Why: you asked that nothing be called working that has not been seen. English 15.7.0 is seen_in_game; English 13.4.0 is read_back.

## 26. Configs now remember the names of what they edit
- Chosen: when a config is exported or saved, it stores the name of each edited cat, enemy and stage. On load against another game version the app compares names and flags IDs that now point at something else.
- Why: without this, "cat 643" silently becoming a different unit after a game update cannot be detected.
- Alternative: check only that the ID still exists.

## 27. Install beside the original: done by editing the binary manifests directly
- Chosen: a small binary-XML editor (core/axml.py) changes, in every split: the package attribute, provider authorities and permission names that start with the old app ID, and optionally turns the app label into a literal name. It appends new strings and repoints single attributes; no existing string is altered, so class names are never touched (this matters for the Japanese version, whose app ID is a prefix of its class names).
- Why this works without touching native code: the game's native library asks Android for its data folder at run time. The app ID does appear once in the native library and once in the Java code, next to purchase-receipt and "presents" server addresses; those are left alone.
- Not changed: resources.arsc, the dex files, the native libraries.
- Alternative: the library's rename, which decodes resources (breaks split bundles) and only renames the base APK.

## 28. Proof of install-beside used the copy already on BlueStacks, not a Play Store original
- BlueStacks holds a modded build under the original app ID (your test save). Putting the true original back would mean uninstalling that copy and losing its save, so I did not.
- What was shown: both app IDs installed together, both start, the existing copy's install and update times unchanged, the new copy starts at the language screen with its own fresh data, no crash lines in the log.
- The existing copy's manifest is byte-identical to the original's, so provider and permission conflicts behave the same as with a Play Store original. A check against a genuine Play Store install is listed under "needs my check".

## 29. With install-beside on, the default app name is "Battle Cats Modded" and the app ID ends in ".mod"
- Both can be changed in Settings. The ending is limited to lower-case letters, digits and underscores so it is always a legal Android package segment.

## 30. The emulator's own adb is preferred over a downloaded one
- What happened: the platform-tools adb downloaded yesterday (version 41) and BlueStacks' adb (version 36) kept killing each other's background server.
- Chosen: when BlueStacks is installed its adb is used; the downloaded one is the fallback for PCs without an emulator.

## 31. A mod file (.bcmod) is plain JSON, not an archive
- Chosen: one UTF-8 JSON file with a small wrapper (format version, title, author, description, game version, region) around the normal config.
- Why: nothing to unpack means no archive tricks (path traversal, zip bombs), and a player can open it in Notepad to see what it does. Size is capped at 8 MB and nesting depth at 12.
- Alternative: a zip with a manifest, which would only be needed if mods ever carry images.

## 32. Importing a mod always writes a fresh validated copy
- Chosen: the incoming file is read as data, validated and clamped, and the app writes its own copy into the mods folder, named from the mod's cleaned title. The incoming file's own name and any path-like text inside it are never used.
- Unknown preset names in a file are kept as names only and are skipped at build time with a note.

## 33. Combining mods: the later mod wins unless the player chooses otherwise
- Conflicts shown: the same value set differently by two mods, presets from different mods that change the same stat of the same kind of unit, and different install-beside settings.
- For a preset overlap the winner's presets are applied last.

## 34. Drag and drop is done with the Windows shell directly, no extra library
- Chosen: register the window for WM_DROPFILES with ctypes. The callback only records the paths; the app handles them from its normal timer.
- Why: the first version called Tk from inside the callback and crashed Python (Tk does not allow that). The usual alternative, the tkinterdnd2 package, adds native binaries to bundle.
- Tested with real WM_DROPFILES messages posted to the window, not with a hand moving a mouse.

## 35. Dropped game files (.apk, .xapk, .apks) are passed to Settings > Select a file
- Why: it is what a player would expect, and it uses the same checks as the file picker.

# Part 7 (worked on 2026-11-14 and finished 2026-11-17)

## 36. Abilities on units with no data slot: the row is lengthened with the game's own defaults
- Chosen: when a unit's data row stops before the needed column, the app lengthens that one row. Every new column in between gets the value an unused column has in this game, learned from all 882 units' rows (the most common value per column), with the five columns the library documents as defaulting to -1 or 1 pinned to those values. A column beyond anything any unit uses is refused.
- Presets and bulk edit never lengthen rows; only a deliberate edit of one unit does.
- Read-back: the snapshot records only real columns and treats a lengthened column holding its usual default as unchanged, so a build is checked for exactly the wanted change.
- Not seen in game. Marked "new slot, not seen in game" next to every such switch.

## 37. Adding and removing enemies uses the free rows each stage file ships with
- Every stage file has several unused enemy rows (enemy 0, all zeros). Adding fills one; removing turns a row back into that unused form. The number of rows in a file never changes.
- A new row is stored in the mod with all of its values, modelled on the stage's first enemy, so nothing is guessed at build time. A new row is only given values for columns that row has (Empire of Cats rows get no strength).

## 38. Item drops: only the first reward slot is editable
- Chosen: chance, item number and amount of the first reward slot (columns 5 to 7 of the map's stage table). Further slots, treasure and timed-score layouts are left untouched.
- Why: the first slot has the same position in every layout; the rest varies by reward type.

## 39. Main story energy is edited in stageNormal*.csv, read-back only
- Found: Empire of Cats, Into the Future and Cats of the Cosmos keep energy, XP, music and the first drop in stageNormal0.csv and stageNormal1_N.csv / stageNormal2_N.csv, in the same column order as the other maps' tables. Empire of Cats values look small (for example 5): the game may scale them. Needs an in-game check before anyone relies on the numbers.
- Enemy strength in Empire of Cats: there is no strength column in those stage files at all. It is not in the APK data this app can see, so it stays disabled. Native libraries were not touched.

## 40. Zombie Outbreaks are read from their own files
- Found: stage files stageZ00..stageZ09 (there is no stageZ03) and tables stageNormalS_C_Z.csv. Map order: 1-3 Empire of Cats chapters, 4-6 Into the Future, 7-9 Cats of the Cosmos. Stage names reuse the main story names.
- The library's own Map class cannot read these; the app maps them itself.

## 41. Talents: only existing talents' max level and value ranges
- Which talent a slot gives is not editable: the library documents talent codes 42 and 43 as crashing the game's talent menu, and other codes are untested.
- Talent "cost" (NP) is not in this table and is not editable.

## 42. Unit values: max levels, unlock stage and chapter, purchase cost, upgrade costs
- From unitbuy.csv, using the library's column definitions. Read-back only.

# Part 8 (2026-11-17)

## 43. New units copy an existing unit's art, and only units whose complete art is inside the APK
- A unit's art is its image, cut file, model and four animations. Most units' art is downloaded by the game at run time; a new ID has nothing to download, so only units with all of it inside the APK can be copied (English 15.7.0: dozens of enemies, no cats).
- The cut file names its own image; that one line is changed for the new ID. Everything else is copied byte for byte.

## 44. New cats: strict rule kept, so none can be made in English 15.7.0
- Cats 866 to 877 have art for their first two forms but not their true form. A copy without true-form art could break when evolved, and the unlock and evolution columns of unitbuy.csv are not understood well enough to switch evolution off safely.
- So "New cat" is built and unit-tested, but disabled in the app for this game version with the reason shown. How a player would obtain a new cat is also unsolved.
- Alternative not taken: copy only the forms that have art and drop the true form.

## 45. New stages: event-style maps only, appended after the map's last stage
- The map's stage table, stage file and stage-name list are extended. Main story and Zombie Outbreak maps have a fixed number of stages and are not offered.
- The new stage's in-game name picture is downloaded by the game and will be missing. Whether the game shows the extra stage in its menu needs an in-game check.

## 46. No Battle Cats Ultimate importer
- Stages do not convert at all and units only partly; the instruction was to build it only if both convert cleanly. BCU has no licence file, and pack creators' work needs their permission. Details in LICENSE_NOTES.md.

## 47. Player icons only replace icons that are inside the APK, at exactly the same size
- PNG only, at most 2 MB, checked by decoding it. The picture is stored in the mod file (base64), so a mod with icons is self-contained. No art ships with the app.

## 48. A stage in the same mod may use a new enemy's ID
- Enemy IDs up to the game's count plus the mod's new enemies are accepted.

## 49. LICENSE_NOTES.md was re-created for the BCU research only
- It states that the app's own licence terms are still pending from you and says nothing about them.

# Part 9 (2026-11-17)

## 50. How the built-in signer and aligner were written
- From Android's published specifications (APK Signature Scheme v2 and v3 pages on source.android.com) and the JAR file specification, not from apksigner, zipalign or the library code. The PKCS #7 block for v1 is written by hand (a fixed DER layout from RFC 2315) because the crypto library refuses SHA-1, which the old v1 scheme needs for APKs that declare no minimum Android version.
- Same choices as Google's tools where it matters for compatibility: v1 only when the APK can run below Android 7.0, SHA-1 in v1 below Android 4.3, v2 with the anti-stripping attribute, v3 from Android 9, the signing block padded to 4096 bytes, stored data aligned to 4 bytes and native libraries to 4096.
- Checked by Google's apksigner and zipalign in the unit tests (when installed) and by `python -m modmaker.signer_check` on full builds. The app's own checker (`verify_apk`) is used when Google's tools are not installed.

## 51. Java-free builds use the library's own zip unpacking and packing
- The library can unpack and pack without apktool because the app no longer decodes resources. The built-in toolchain uses that, then this app's aligner and signer. Unpacked copies for the two toolchains are kept in separate folders.
- App ID, version and minimum Android are read from the binary manifest (axml.manifest_info) instead of aapt; the certificate is read from the signing block instead of apksigner.

## 52. When Java is missing the built-in toolchain is used even before 20 matches
- Your rule was: keep apksigner as the default until the built-in signer has matched it on 20 builds. Read as: while Java and the Android tools are installed and fewer than 20 builds have matched, use them; once 20 have matched, built-in is the default and apksigner is not needed. On a PC without Java there is no apksigner to prefer, so built-in is the only option and is used.
- "Matched" means: every APK of the build passes apksigner verify with v2 and v3 (and v1 where Google's tools also used it), carries the expected certificate, and passes zipalign -c. Byte-for-byte identity with apksigner's output was not required: the two tools lay out the signed files differently.
- work/signer_choice.txt can force "java" or "builtin".

## 53. The game-pack reader and writer were NOT rewritten
- The library's pack code is pure Python and needs no external tools, so replacing it would not remove anything a player has to install.
- Writing it independently would mean recovering the packs' encryption keys from the game's native library, which is reverse engineering beyond analysing the data files. Not done; recorded in PROGRESS.md.

# Part 11 (2026-11-17)

## 54. The signing key stays in the work folder next to the .exe
- Choice: keep the key where it was (work\library\tbcml\tbcml.keystore next to the .exe) and document
  in README that the work folder must be kept or copied when moving the .exe.
- Reason: found in the Part 11 run: a fresh folder made a new key, and the install over a copy signed with the
  old key was refused. Keeping everything beside the .exe matches the "nothing installed in Windows" promise.
- Alternative: keep the key in the Windows user profile (%APPDATA%) so every folder shares it. Not done
  because it puts app data outside the app's folder; can be added if you prefer it.

## 55. New cat stays disabled in the final run
- The Part 11 instructions asked for one new cat in the final build. English 15.7.0 has no cat whose art is
  complete in the APK (DECISIONS 44), so the button is disabled; the final run checks that it is disabled
  with its reason and adds a new enemy instead. No art was faked or borrowed.

# Release 2.0.0 (2026-11-18)

## 56. Library name removed from the app, the library itself kept
- On your instruction: no mention of the game-file library in the app's code comments, names, interface, log
  messages, Windows file details or player documentation. Its code is still used unchanged; the `import` lines
  keep its module name because the code cannot run otherwise, and vendor/tbcml keeps its own LICENSE file.
- Old folder names (work/tbcml_home, games/<id>/tbcml) appear only in the code that moves them to the new names
  (work/library, games/<id>/unpacked) the first time the new version runs.
- The Settings tab still lists the other open-source components (Apktool, CustomTkinter, cryptography,
  PyCryptodome, Pillow, Python). Their licences (Apache 2.0, MIT, BSD, PSF) require the notice to travel with
  the program.

## 57. Signing key moved to work/signing/signing.keystore, both toolchains sign with it
- The library's own signing step is no longer used at all, so the key no longer lives in its folder or uses its
  password. A key from an earlier version is carried over automatically (checked: same certificate), so builds
  can still update copies installed before.

## 58. Release is release/BattleCatsModder.exe only; developer commands left out
- verify_all, signer_check and cli are not inside the release .exe; the hidden --selftest switch stays because
  packaging/check_release.ps1 uses it to check a finished (or Themida-protected) .exe.
- No UPX compression, so a protector can be applied. Windows file details version 2.0.0.

## 59. Themida was not run
- The copy in Downloads carries another person's licence file and settings from another PC, so it is not
  treated as a licensed install. packaging/THEMIDA.md has the settings to use with a licensed copy and the
  check to run afterwards.

## 60. step0/ removed from the repository
- The Step 0 research scripts are not needed to build or maintain the app; they stay in git history.

# Open-source direction (2026-11-18)

## 61. Dropped obfuscation and packer protection; the build is open
- PyArmor obfuscation and the Themida step were removed on your call ("make it all open source"). The build is
  plain PyInstaller again. The engine.py split (into engine.py + engine_sources.py) that was made for PyArmor's
  file-size limit is kept, because it is a clean split and all tests pass; nothing depends on it being reverted.
- The signer check, self-test and all other guarantees are unchanged.

## 62. Licence: GPL-3.0-or-later
- Added a root LICENSE (GNU GPL v3). The app bundles the game-file library, which is GPL-3.0-or-later, so the
  combined program must be GPL-3.0-or-later; open source matches that. This restores the licence that was
  recorded in decision 9 before the licence files were cleared.

## 63. Version check / retire-old-downloads (release_check.py)
- A startup and build-time check reads a small JSON from a URL you control (RELEASE_URL). Versions below its
  min_supported refuse to build and show a download link; a newer "latest" shows an update notice. It only
  contacts your own URL, never the game's servers, and is inert until you set RELEASE_URL (it ships with a
  CHANGE_ME placeholder, so nothing is contacted by default). Offline copies are never blocked.
