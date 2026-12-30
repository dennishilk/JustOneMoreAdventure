[Deutsch](Guide.de.md) · [Live checks](LIVE.md) · [Technical notes](COMPATIBILITY.md)

<p align="center"><img src="assets/Logo.png" width="160" alt="Bow and white bear"></p>

# Just One More Adventure

**v0.4.0 · WoW Forever 1.60.1 · Interface 16001**

## Loot and language

**Compass → Adventure → Show personal loot** defaults off. In Cinematic up to three receipts appear near the lower right for four seconds each, independently of the mini HUD. Readable personal loot messages supply item names, quantities and coins. The display never opens the game UI or loot window. Native loot behavior stays unchanged. Some non-creature sources send identical receipts.

**Compass → Advanced → Language** follows the client by default. A manual selection takes precedence, including a previous English or German choice. Pick Automatic (WoW) to follow the client again. Apply and reload outside combat to start in Standard. Item names stay in the game language.

## Controls

- **Automatic return** is on by default in Cinematic. Hide the UI, use your normal map or bag key, then close the last detected window. An initially visible interface stays visible. WoW can show the full UI while a window is open. Disable this feature separately under Adventure.
- **Adventure Wheel** is opt-in. Enable it under Adventure, then assign a free key in Key Bindings → Other → Just One More Adventure. Hold in Cinematic, point at a symbol and release. Cancel in the center, far outside or with right click. Use /joa wheel for click selection.
- Clockwise from the top are map, bags, quests, settings, pet spells and character. Pet spells require an active pet. Combat or a 15-second timeout closes the wheel.
- B keeps your own binding. A separate optional binding and /joa bags toggle all bags. Use native controls during combat. Pending return waits until combat ends. Dialogs and text input can leave the UI visible.
- **Advanced → About** includes the Just One Farm portrait. Click a link and press Ctrl+C to copy. [YouTube](https://www.youtube.com/@dennis_hilk)
- New configurations use 50% HUD opacity. Saved values are preserved.


Run /joa restore out of combat before updating. Quit WoW and replace JustOneMoreAdventure inside `_forever_/Interface/AddOns/` with the folder in the archive. Keep WTF. Camera profiles, HUD styling, language and backups carry over. The two visibility switches and mini HUD start enabled for Cinematic when migrating from 0.1.0. The item model has been removed.

Left-click the minimap compass for settings. Right-click to switch modes. Drag to reposition. Use Options → AddOns → Just One More Adventure for the same quick controls.

- **Standard** starts at login. It releases camera and visibility overrides and hides the addon HUD.
- **Cinematic** offers separate switches for hiding names and plates, hiding combat numbers, showing the mini HUD and entering first person. Unchecked visibility groups follow your own settings. Use Toggle UI for the game interface.
- **Advanced** includes symbols, warnings, camera profiles, key bindings and language. Protected percentages go directly to the display. Thresholds, pulse and hiding full values require readable numbers. A dash means display unavailable.

Use /joa for settings, /joa standard or /joa restore to return, /joa cinematic to enter, /joa toggle to switch, /joa hud or /joa pov for Cinematic preferences, /joa back to also show the UI and /joa debug for local diagnostics. Bind a return key before hiding the UI. No automatic key assignments.

Camera and visibility writes wait until combat ends. Before testing save a baseline in Standard with /joa backup and complete /reload. After a crash, use /joa recover twice within five seconds only if needed. This overwrites later changes to captured settings. An incomplete reload may lose the backup.

Dennis Hilk · [Website](https://www.dennishilk.com/) · [GitHub](https://github.com/dennishilk) · [MIT](../LICENSE)
