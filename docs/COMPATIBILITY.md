# Forever 16001 · 0.4.0

Dennis observed the v0.1.0 ammo counter alone, a floating rigid weapon and outgoing damage despite the old switch. The new build needs a live check.

[Forever unit API](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua) and [font strings](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleFontStringAPIDocumentation.lua) document the direct display route. Restricted values are passed through UnitHealthPercent or UnitPowerPercent with CurveConstants.ScaleTo100 to SetFormattedText. The layout uses fixed widths. No arithmetic or text measurement on restricted data. Numeric warnings and full-value suppression only operate on readable data. The HUD uses WorldFrame, coalesces events and only polls for an enabled, active health pulse. Compass dragging temporarily uses a separate update script.

[Name settings](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_SettingsDefinitions_Frame/Nameplates.lua) and [CVar list](https://warcraft.wiki.gg/wiki/Console_variables/Complete_list). Visibility.lua probes versioned and legacy combat text settings, including floatingCombatTextCombatDamage_v2. Missing keys are skipped. The game can force target labels. Third-party combat text is independent. No input automation or direct mouse interpolation. Zoom restoration depends on the client and camera collision. External edits take precedence on detected conflicts. JOARecovery records pending overrides. JOAOptions holds character settings and the optional baseline. A crash before a completed save can lose data.

The author’s Just One Farm and Just 20 Minutes informed the bilingual interface. Earlier comparisons included FPWeapons (MIT, iguanoman and Radio Free Hub City), Gob Nuked 'Em 3D, DynamicCam and ForeverCasterCam. The author portrait is from Just One Farm (see THIRD_PARTY.md). Other artwork is original or referenced from client resources.

## Window return and wheel

[Forever bindings](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_FrameXML/Bindings_Camelot.xml) distinguish ToggleBackpack and ToggleAllBags. The addon leaves both bindings intact. UIParent show/hide callbacks and optional post-hooks observe the default panels. A brief detection interval follows an interface reveal. The watcher only continues when it detects a supported window. No reparenting or hiding individual Blizzard frames. Game menus, prompts and third-party bags may require manual return. The selection wheel uses a WorldFrame child and reads cursor position only while open. Opening panels from addon code requires available unprotected functions outside combat. No automated pet actions.

The original 0.2.0 HUD, combat text switch and Standard return were observed by Dennis. The new navigation features are mock-tested only.

## Language and personal loot

GetLocale selects deDE, enUS, esES, esMX, frFR, itIT, ptBR, ruRU, koKR, zhCN or zhTW. enGB and ptPT map to enUS and ptBR. Spanish variants share translations. English is the fallback. Some fonts may lack glyphs when manually choosing a different script. Client-specific strings, item names, commands, proper names and profile names are preserved. Automated coverage does not verify translation quality or client rendering.

Loot.lua subscribes via Events.lua only in Cinematic with personal loot enabled. CHAT_MSG_LOOT and CHAT_MSG_MONEY are matched against client self templates. No persistent loot log, item use, inventory polling or UI visibility calls. Three non-interactive WorldFrame rows are reused. Restricted messages, alternate formats and unrecognized receipts are skipped. A receipt is not a source identifier. The native loot window and other addons are outside this module's control.
