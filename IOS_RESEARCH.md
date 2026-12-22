# iPhone research

Research only; nothing was built for iOS. Written 2026-11-17 from the library's
source in `vendor/tbcml` and general knowledge of how iOS installs apps. Not
tested on any iPhone. Not legal advice.

## Verdict: feasible with heavy limits, and not for most players

The game data could be modded the same way as on Android, but getting a
modded game onto a normal (not jailbroken) iPhone needs the player to sign it
themselves with an Apple account, renew it every 7 days on a free account,
and obtain a decrypted copy of the game, which is the hardest part. It cannot
be made as simple as the Android version.

## 1. Can the engine load, mod and repack an IPA?

Partly, on paper:
- The library has an `Ipa` class (`vendor/tbcml/src/tbcml/io/ipa.py`) and the
  ModLoader has `initialize_ipa`. Its changelog calls iOS support "basic".
- The game data inside an IPA is the same kind of encrypted `.pack`/`.list`
  files as on Android, so the app's edits (cell patches) would work the same
  way once the packs are unpacked.
- Nothing about it has been run in this project. There is no iOS copy of the
  game to test with.

What the app would need that it does not have:
- Unpacking and repacking an IPA (a zip with `Payload/<App>.app/`).
- Re-signing is not something the app can do: iOS apps must be signed with an
  Apple-issued certificate and a provisioning profile tied to the player's
  device. Only Apple's tools or a third-party signer using the player's own
  Apple ID can do that.

## 2. Where would a player legitimately get an IPA?

This is the main blocker.
- Apps downloaded from the App Store are encrypted with Apple's FairPlay DRM,
  tied to the account. The game's code cannot run if repacked from an
  encrypted copy.
- Getting a decrypted copy means decrypting it on a jailbroken device. That
  is a DRM circumvention step; it is not something this app should do or
  explain, and in many countries it raises legal problems (for example under
  the US DMCA section 1201 or the EU copyright directive).
- Some players use IPA download sites. Those copies are redistributed game
  files, which conflicts with this project's rule never to bundle, host or
  rely on redistributed game files.
- Conclusion: there is no clean, legitimate route for a normal player to get
  a moddable IPA of The Battle Cats.

## 3. Installing on a non-jailbroken iPhone

Possible routes, all needing the player's own Apple ID:
| Route | What it takes | Limits |
|---|---|---|
| Free Apple ID sideloading (Xcode on a Mac, or AltStore / Sideloadly on Windows) | Sign the IPA with the player's free developer certificate | App expires after 7 days and must be re-signed; at most 3 sideloaded apps; needs a PC or Mac regularly |
| Paid Apple Developer account (99 USD a year) | Same, with a paid certificate | Expires after 1 year |
| EU alternative app marketplaces (Digital Markets Act, iOS 17.4 and later) | A marketplace would have to accept and notarise the app | Apple notarisation of a modified commercial game is unlikely; EU only |
| TrollStore and similar | Relies on specific iOS security bugs | Only certain old iOS versions; not a stable route |

"Install beside the original" would need a new bundle ID; free accounts can do
that, but the game's online features (sign-in, purchases) would be tied to the
original bundle ID, the same limitation as on Android.

## 4. What it would cost to build

If the decryption question were solved by the player outside this app:
IPA unpack/repack (small), wiring the library's Ipa class into the engine (medium,
untested), and documentation for AltStore or Sideloadly signing (no code).
Rough size: 2 to 4 weeks of work plus testing on a real iPhone, which this
project does not have.

## Recommendation

Do not build iOS support now. Revisit only if a legitimate source of decrypted
copies exists (for example, if PONOS ever offered one) or Apple's rules change.
