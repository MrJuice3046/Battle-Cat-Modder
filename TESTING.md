# Testing checklists

Two checklists for someone who does not code. Tick each line. If a line does
not match what you see, write down the line number and the last few lines of
the log box at the bottom of the app window.

## A. Clean PC test

Goal: show the app works on a Windows PC that has never had it, with nothing
pre-installed.

### What to copy

- `BattleCatsModder.exe` (from the `dist` folder). Nothing else.
- Optional, to skip pulling from a device: one original Battle Cats file
  (APK, XAPK or APKS) that you obtained yourself.

### Steps

1. [ ] On the other PC (or a fresh Windows user account), make a new folder
   `C:\BCMTest` and put `BattleCatsModder.exe` in it. Do not use Documents or
   Desktop.
2. [ ] Double-click the .exe. If Windows SmartScreen appears, choose "More
   info" then "Run anyway" (the .exe is not code-signed).
   **Pass:** a dark window titled "Battle Cats Modder" opens within about 20
   seconds, and a "Welcome" box with five numbered lines is on top.
3. [ ] Press "I understand".
   **Pass:** no "Helper tools" window opens by itself: building needs no
   helper tools. The log may say ADB is not installed. Open Settings and
   press "Set up helper tools" to continue with steps 4 to 7 (all optional;
   Java and Android SDK Build-Tools are marked optional).
4. [ ] Press a greyed-out Download button.
   **Pass:** nothing happens.
5. [ ] For Java: press "Read licence" (a web page opens), tick "I have read
   and accept the licence", press Download.
   **Pass:** the progress bar in the main window moves, the log says
   "Downloading Java runtime...", and after it finishes the row turns green
   with "Found:".
6. [ ] Do the same for Android SDK Build-Tools, and for Platform-Tools (adb)
   if you want to use a phone or emulator.
   **Pass:** every row you downloaded is green. A `tools` folder now exists in
   `C:\BCMTest`.
7. [ ] Close the helper-tools window. Open the Settings tab and scroll down.
   **Pass:** the Tools section lists a path for Java and for Android tools,
   both inside `C:\BCMTest\tools`.
8. [ ] Get the game: either connect a phone/emulator that has the game, press
   "Find devices" then "Pull game from device"; or press "Select a file" and
   pick your game file.
   **Pass:** after one to two minutes the log says "Loaded 882 cats and 792
   enemies" (numbers vary by version) and Settings shows "Loaded: English ...".
9. [ ] Cats tab: click "Cat" in the list, change Cost to 5, press Enter.
   **Pass:** "original 50" appears next to the box and the list entry gets a `*`.
10. [ ] Presets tab: tick "Enemies drop x10 money".
11. [ ] Changes tab.
    **Pass:** two lines: the preset, and "Cat (cat 0, Normal): Cost 50 -> 5".
12. [ ] Press Build.
    **Pass:** the progress bar fills over one to two minutes, a "Build
    finished" window opens, and a folder opens containing `modded.apks`,
    several `.apk` files and `build_report.txt`.
12a. [ ] Settings tab: tick "Install beside the original game", leave the name
    "Battle Cats Modded", press Build again.
    **Pass:** the Build finished window says the build has its own app ID
    ending in `.mod` and does not show the orange "replaces the original" text.
12b. [ ] My Mods tab: press "Save to My Mods" (give it a title first), then in
    Windows Explorer drag the saved `.bcmod` file from the `mods` folder onto
    the app window.
    **Pass:** a second copy appears in the list and the log says "Imported".
12c. [ ] Drag any other file (a picture, a text file) onto the window.
    **Pass:** a message says it is not a mod file; nothing is added.
13. [ ] Close the app and start it again.
    **Pass:** no welcome box this time, and the log says "Reloading the game
    you used last time".
14. [ ] My Mods tab: type a title, press "Save to My Mods", close and reopen
    the app.
    **Pass:** the mod is in the My Mods list; selecting it and pressing Load
    brings the two changes back.

If steps 2 to 8 pass, the app is self-sufficient on a clean PC. If steps 9 to
12 pass, it can build there. To prove builds need no Java, skip steps 5 and 6
and do steps 8 to 12 with "Select a file".

12d. [ ] New content tab: under "New stage", pick Stories of Legend, the first
    map, stage 01, type a name, press Add. Then Build.
    **Pass:** the log says "New stage 9 in Stories of Legend map 0" (the
    number depends on the version), and the build finishes.

## B. Real phone test

Goal: show a build made for a phone installs and the edits appear in game.

**Read first.** The modded game replaces the real one and its save on that
phone. Use a spare phone, or back up your save in the real game first. The
phone must be 64-bit ARM (nearly all are).

### Which files to send

Best: build on the PC from that phone's own copy of the game (Settings > Pull
game from device with the phone connected by USB, USB debugging on), then send
`modded.apks` from the output folder.

Safest: tick "Install beside the original game" in Settings before building.
Then skip step 3 below (do not uninstall anything): the mod installs as a
second app called "Battle Cats Modded" and the real game keeps its save. This
has been seen on an emulator but not yet on a phone, so it is itself one of
the things this test checks. A pass for it: both icons are on the phone, both
games start, and the real game still has your progress.

Ready-made alternative (Android 12L or newer only): the arm64 test build in
`output\verify\en_15.7.0_arm64-v8a\BattleCats_en_15.7.0_modded\modded.apks`.

### Steps

1. [ ] On the phone, install "SAI (Split APKs Installer)" from the Play Store.
2. [ ] Copy `modded.apks` to the phone (USB, cloud drive or chat app).
3. [ ] Uninstall the original Battle Cats from the phone.
4. [ ] Open SAI, tap "Install APKs", choose the system file picker, select
   `modded.apks`. Allow "install unknown apps" for SAI when asked.
   **Pass:** SAI says the app was installed.
   **Fail and what it means:** "App not installed as package conflicts" - the
   original is still installed. "not compatible with your phone" or a parse
   error - the build was made from a copy for a different kind of device.
5. [ ] Open The Battle Cats. Let it download its data and play to the first
   battle.
   **Pass:** the game starts and reaches the Cat Base without crashing.
6. [ ] Check the edits. For the ready-made arm64 test build these are:

   | Where to look | What a pass looks like |
   |---|---|
   | First battle, the cat buttons at the bottom | Every cat costs 0 |
   | First battle, watch the first cat walk | It moves about four times faster than normal |
   | Upgrade menu, first cat | Its name is "Build Test Cat" |
   | First battle (Korea), enemy base HP bar at the top | It shows 50, not 500 |
   | First battle, kill one Doge | Your money jumps to the wallet limit |
   | Enemy Guide, first entry | Its name is "Test Doge" |

7. [ ] Play two more stages.
   **Pass:** no crash, no error box about data.

Write down the phone model and Android version with the result.
