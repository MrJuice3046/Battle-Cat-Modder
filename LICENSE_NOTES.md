# Licence notes

The earlier notes about this app's own licence were removed on the owner's
instruction on 2026-11-13; the new terms have not been supplied yet, so this
file says nothing about them. It covers only the Battle Cats Ultimate research
asked for in Part 8 (2026-11-17). Written by an AI assistant; not legal advice.

## Battle Cats Ultimate (BCU)

### Licence of BCU itself
- Checked the official repositories through GitHub's licence API on
  2026-11-17: `battlecatsultimate/BCU_java_util_common` and
  `battlecatsultimate/BCU-java-PC`. Neither has a licence file; GitHub reports
  no licence for either.
- With no licence, the default is "all rights reserved": nobody is given
  permission to copy, change or redistribute BCU's code. This app therefore
  must not copy BCU code. Reading a file format to understand it is a
  different thing from copying code, but see the next point.

### Terms of pack creators
- No written terms were found. Community sources say BCU content must not be
  sold or traded for money (reported on the Korean namu wiki page about BCU).
- The library's own BCU example says: "You should always have permission from the
  original pack author to use their work in your mod if you plan to
  distribute it."
- Each pack is the work of its creator. Importing someone's pack into a mod
  that is shared would need that creator's permission.

### Pack format
- A BCU pack (`.pack.bcuzip`) is an AES-encrypted archive holding a
  `pack.json` description plus the units' images and animations. The key is
  stored inside the file itself (the library's `BCUZip` reads it), so a pack is
  readable, but that is a technical fact, not a permission.

### What could be converted
| Content | Converts? | Why |
|---|---|---|
| Cats | Partly | The library maps BCU stats and many BCU abilities onto the game's own. It writes over an existing cat; BCU-only abilities have no game equivalent and are dropped. |
| Enemies | Partly | Same as cats. |
| Unit art (sprites, animations) | Yes, technically | BCU uses the game's own art formats. Needs art importing, which this app does not do yet. |
| Stages | No | The library has no BCU stage reader. BCU stages also use BCU-only features (custom castles, music, enemy groups). |
| Custom castles, backgrounds, music | No | Not converted by anything available. |

### Decision
The instruction was to build an importer only if units and stages convert
cleanly. Stages do not convert at all and units only partly, so no importer
was built. See DECISIONS.md entry 46.

Sources:
- https://github.com/battlecatsultimate/BCU_java_util_common (no licence file)
- https://namu.moe/w/Battle%20Cats%20Ultimate (community rule against selling content)
- vendor/tbcml/examples/bcu/import_bcu_pack_cat.py and vendor/tbcml/src/tbcml/game_data/bcu.py
