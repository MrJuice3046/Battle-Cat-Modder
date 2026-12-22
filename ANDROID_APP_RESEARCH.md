# Android app research

Research only; nothing was built. Written 2026-11-17. The question: could the
builder run on the phone itself, so no PC is needed?

## Verdict: feasible, with limits

Since Part 9 the build needs no Java, apktool, zipalign or apksigner: unpacking,
patching, packing, aligning and signing are all Python (this app's code plus
The library's Python pack code). That removes the biggest obstacle. What remains is
packaging Python for Android, getting the original game files on the phone, and
installing split APKs, each of which has a known solution.

## What it would take

| Piece | How | Difficulty |
|---|---|---|
| Run the Python code on Android | Package with BeeWare Briefcase or Chaquopy (Python inside an Android app), or Kivy / python-for-android | Medium. `cryptography` and `pycryptodomex` have Android builds; `Pillow` too. CustomTkinter does not run on Android, so the whole UI must be rewritten |
| User interface | New UI in Kivy, BeeWare Toga or a native Android front end calling the Python core | Large: the window code (`modmaker/ui`) cannot be reused; the core (`modmaker/core`) can |
| Get the original game | Android does not let one app read another app's APK files freely. Options: the player shares the installed game's APKs with a file manager (Android 11+ restricts this), or uses Android's PackageManager to locate the game's own APK files, which any app can read for installed apps (`ApplicationInfo.sourceDir`, `splitSourceDirs`) | Medium. Reading installed APKs is allowed without root |
| Memory and storage | A build of English 15.7.0 needs about 1.5 GB of working space and, today, 1 to 2 GB of RAM | Medium; low-end phones may run out of memory. The pack handling would need to stream instead of loading whole packs |
| Install the result | Android's PackageInstaller session API installs split APKs directly (what SAI does). Needs the "install unknown apps" permission | Small to medium |
| Install beside the original | Already works (binary manifest editing is Python) | None |
| Signing key | Stored in the app's private storage | Small |

## Size estimate

- Python runtime and the core with its libraries (cryptography, pycryptodomex,
  Pillow, the library): about 35 to 50 MB installed.
- A new Android UI: no large assets.
- An APK of roughly 25 to 40 MB, plus 1.5 to 2 GB free space while building.

Work estimate: 4 to 8 weeks for a working first version, mostly the new UI and
the memory work, then testing on several real phones (none available to this
project).

## Risks

- Google Play does not accept apps whose purpose is modifying other apps, so it
  would be distributed as an APK file.
- Android may warn about or block apps that install other apps.
- Low-memory phones may fail to build.
