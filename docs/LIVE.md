# Cthulhu · v0.4.0

## Beute und Sprache / Loot and language

1. Cinematic und Alt+Y. Zunächst mit ausgeschalteter Beuteanzeige looten. Kein zusätzlicher Eintrag. Dann „Eigene Beute anzeigen“ am Kompass aktivieren und das Interface wieder ausblenden.
2. Gegner mit der üblichen Methode plündern. Eigene Beute und Stapelmenge rechts unten mit den Taschen abgleichen. Nach vier Sekunden soll die Anzeige verschwinden. Ohne Mini-HUD wiederholen. Fremde Beute in einer Gruppe sollte fehlen. Standard muss alle Einträge sofort entfernen.
3. Erweitert → Sprachauswahl. Englisch wählen, UI neu laden. Unter Advanced → Language auf Automatic (WoW) zurückstellen und erneut laden. Auch Wheel und Über prüfen.
4. Bei Problemen Client-Sprache, Auto-Loot-Status, sichtbare Fenster und ein Beispiel der eigenen Beutemeldung notieren.

Test personal drops with Toggle UI active, first with the option off, then on. Compare stack counts with inventory, check expiry and Standard, and repeat without mini HUD. Verify manual language and automatic detection after reload.

## Fenstertest mit Hinnerk

1. Cinematic → Alt+Y → M → M. Das Interface sollte nach dem Schließen wieder verschwinden. Dasselbe mit B. Falls B nur den Rucksack öffnet, die neue Belegung „Taschen öffnen oder schließen“ für alle Taschen prüfen.
2. Karte und Taschen gleichzeitig öffnen. Nach Schließen eines Fensters muss das andere bedienbar bleiben. Auch C, L und Esc prüfen. Dann Alt+Y bewusst zum Einblenden verwenden. Das Interface muss nun sichtbar bleiben.
3. Wheel im Addon einschalten, freie Taste zuweisen und mit verborgenem UI halten. Oben auf die Karte zeigen, loslassen und diese schließen. Alle sechs Ziele testen. In der Mitte abbrechen. Bei deaktiviertem Wheel nur mit den normalen Tasten spielen.
4. Bei sichtbarem UI die automatische Rückkehr deaktivieren und separat testen. Auf Standard zurückstellen. Keine Einblendung darf von JOA automatisch rückgängig gemacht werden.
5. Erweitert → Über → YouTube → Strg+C. In einem lokalen Texteditor muss https://www.youtube.com/@dennis_hilk stehen.

**English** — Test map, bags, character and quests from a hidden and a visible interface. Check stacked panels, manual toggle, optional wheel with all six destinations, cancel, opt-out and Standard. Verify the copied YouTube URL.

## HUD und Wiederherstellung

Live-Abnahme von 0.4.0 offen. Vorab andere Kamera- und Kampftext-Addons für einen Vergleich pausieren.

1. Mit Hinnerk und Kluntje in Standard einloggen. Namen, eigene Trefferzahlen und Zoom merken. Am Kompass links klicken. /joa backup, dann /reload.
2. Rechtsklick am Kompass. Cinematic sollte ohne zusätzliche Waffe starten. Mit aktivem Mini-HUD müssen Herz, Mana, Pfote und Pfeile auch bei vollen Werten erscheinen. Alt+Y drücken, Mana verbrauchen und Kluntjes Leben beobachten. Wieder Alt+Y.
3. Am Ebenenschreiter außerhalb des Kampfes beide Ausblendoptionen aktivieren. Dann je einen eigenen Treffer und einen Treffer von Kluntje prüfen. Über dem Mob sollte keine neue Zahl erscheinen. Prüfen, ob ein anvisierter oder überfahrener Gegner trotzdem beschriftet wird.
4. Nach Kampfende nur die Zahlenoption abwählen. Die vorherige WoW-Anzeige sollte wieder gelten. Danach umgekehrt nur Namen zulassen. Rechtsklick am Kompass sollte die Werte aus Schritt 1 zurückholen.
5. Bei Abweichungen /joa debug in Cinematic aufrufen. Relevant sind hp, mana, pet, ammo und floatingCombatTextCombatDamage_v2. % bedeutet direkte Übergabe an WoW, OK bedeutet lesbar, ? fehlt oder unbestätigt, ! extern geändert. Ein Wert 0 beim Schadensschalter bestätigt nur die Einstellung. Bitte ersten Lua-Fehler und Screenshot ohne privaten Chat festhalten.

## English

Start in Standard with a pet, record original zoom and labels and save a baseline before reloading. Right-click the compass. Check all four HUD items at full and reduced values with the game UI hidden. Test separate hunter and pet hits with both visibility switches enabled. Release one switch at a time outside combat. Verify Standard restores the original values. Record /joa debug and the first error if applicable. A readback of zero alone does not establish a visual result.
