# Contributing

Issues in English and German are welcome. Include the addon version, Forever build, client language, mode, UI visibility, steps to reproduce and the first Lua error. Please remove player chat and account data from screenshots. Keep SavedVariables private.

Run the following from the repository root with Lua 5.1, Lua 5.4 and Python 3 installed.

```sh
python3 tools/package.py
(cd JustOneMoreAdventure && lua5.1 tests/spec.lua && lua5.4 tests/spec.lua)
```

[Client checks](docs/LIVE.md) cover the behavior a mock cannot confirm. Please include the locale code for translation corrections.

Fehlerberichte sind auf Deutsch willkommen. Bitte nenne Version, Client-Build, Sprache, Modus, sichtbares oder verstecktes Interface und die Schritte zum Nachstellen. Den ersten Lua-Fehler gern beilegen. Bitte keine privaten Chatverläufe oder SavedVariables veröffentlichen.
