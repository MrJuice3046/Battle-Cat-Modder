# Battle Cats Modder — How to run

A short guide for players. You only need one file: `BattleCatsModder.exe`.

## What you need

- A Windows PC (Windows 10 or 11).
- Your own copy of The Battle Cats, either on an Android phone/emulator, or as
  an APK / XAPK / APKS file. The app never includes the game — you supply it.
- Nothing else. No Python, no Java, no setup.

## 1. Start the app

1. Put `BattleCatsModder.exe` in a folder of its own, for example
   `C:\BattleCatsModder`. It makes `work`, `output` and `mods` folders next to
   itself the first time it runs, so don't put it on your Desktop or in
   Documents.
2. Double-click it.
3. **If Windows shows a blue "Windows protected your PC" box:** click
   **More info**, then **Run anyway**. This appears because the app is not
   signed by a big company, not because anything is wrong.
4. A dark window opens, with a short welcome. Read it and press **I understand**.

## 2. Load the game

Open the **Settings** tab and get the game one of two ways:

**From a phone or emulator (best):**
1. Connect an Android phone with USB debugging on, or start an emulator like
   BlueStacks with ADB turned on, that has The Battle Cats installed.
2. Press **Find devices**, then **Pull game from device**.
3. Wait one to two minutes. The copy will fit that exact device.

**From a file:**
1. Press **Select a file**.
2. Pick your `.apk`, `.xapk` or `.apks` of the original game.

When it says **"Loaded N cats and N enemies"**, the game is ready. Next time you
open the app it reloads this game by itself.

## 3. Make your changes

- **Cats** — HP, damage, speed, range, cost, abilities, name, and more, per form.
- **Enemies** — HP, damage, speed, money dropped, name.
- **Stages** — difficulty, rewards, which enemies appear, add or remove enemies.
- **Presets** — one-click changes like x10 damage, cost 0, easy or hard mode.
- **New content** — add a new stage or a new enemy copied from an existing one.
- **Changes** tab — everything your mod will change, each with a Remove button.

A changed value shows its original next to it, and edited entries get a `*`.

## 4. Build

1. Press **Build**.
2. It takes one to two minutes. When it finishes, a folder opens with the built
   game files inside.

**Tip — install beside the original:** in Settings, tick
**"Install beside the original game"** and give it a name. The mod then installs
as a *separate* app, so your real game and its save are left alone. Without this,
the mod replaces the original and Android deletes the original's save.

## 5. Put the mod on your device

**On an emulator (such as BlueStacks):** with the device connected, press the
install button in the app. The modded game appears on the device.

**On a phone:** copy the built files to the phone and install them with a split
APK installer app such as SAI (Split APKs Installer) from the Play Store, since
the game comes in several APK files.

## Things to know

- **Keep the `work` folder.** It holds the key your mods are signed with. If you
  move the .exe to another folder, copy `work` with it. Without the same key you
  can't update a mod you already installed without uninstalling it first (which
  deletes that copy's save).
- **The modded game is offline-ish.** In a renamed "install beside" copy,
  purchases, sign-in, ads and sharing may not work. That is expected.
- **Only your own copy.** You provide the game; you are responsible for how you
  use a modded copy. This is an unofficial fan tool, not made or supported by
  PONOS.

## If something goes wrong

- The app writes a log to `work\logs` next to the .exe. If it won't start or a
  build fails, that file says why.
- "No devices found" means ADB is not set up: open **Settings** >
  **Set up helper tools** and get ADB (an emulator like BlueStacks brings its
  own).
