# Contributing

Thanks for your interest in Battle Cats Modder!

## How to Contribute

### Reporting Bugs
- Open an issue with what you did, what you expected, and what happened
- Include your game version and region (e.g. English 15.7.0)
- If the build failed, include the relevant lines from `work/logs/modmaker.log`

### Adding Field Support
The easiest way to contribute is mapping more CSV columns. The game's data files have hundreds of columns, and only a fraction are currently editable. To add a new field:

1. Find the column index in the game's CSV file
2. Add a field definition in `modmaker/core/fields.py`
3. Add the schema mapping in `modmaker/core/schema.py`
4. Test with `python -m modmaker.verify_all`

### Adding Presets
Presets are JSON files in `modmaker/presets/`. Copy an existing one and change the values. See `modmaker/core/builders/presets.py` for the format.

### Code Changes
- Keep edits minimal. The cell-patching approach is intentional: do not rewrite whole CSV files.
- Never contact the game's servers. This is a hard rule.
- Never commit game files (APKs, .pack, .list, etc.)
- Run the tests: `python -m pytest modmaker/tests/`

## Rules

1. **No game files in the repo.** Ever.
2. **No server contact.** The app never reaches out to PONOS or any game server.
3. **No save editing.** This is an APK modder. Save editing is a separate thing with different risks.

## License

By contributing, you agree that your contributions are licensed under GPL-3.0-or-later.
