[English](Guide.md) · [Praxistest](LIVE.md) · [Technik](COMPATIBILITY.md)

<p align="center"><img src="assets/Logo.png" width="160" alt="Bogen und weißer Bär"></p>

# Just One More Adventure

**v0.4.0 · WoW Forever 1.60.1 · Interface 16001**

## Beute und Sprache

**Kompass → Abenteuer → Eigene Beute anzeigen** ist standardmäßig aus. In Cinematic erscheinen nach Aktivierung bis zu drei eigene Beutemeldungen mit Symbol und Menge für je vier Sekunden rechts unten. Münzen werden bei erkannten Meldungen ebenfalls angezeigt. Das funktioniert unabhängig vom Mini-HUD. Der Zusatz öffnet weder ein Beutefenster noch das WoW-Interface. Das Verhalten des Spiels beim Beuteöffnen bleibt unverändert. Ohne lesbare eigene Meldung gibt es keine Anzeige. Auch Beute von anderen Quellen als Gegnern kann denselben Meldungstyp verwenden.

**Kompass → Erweitert → Sprachauswahl** erkennt automatisch die WoW-Sprache. Eine manuelle Auswahl hat Vorrang, auch eine zuvor eingestellte Sprache. „Automatisch (WoW)“ schaltet zurück. Zum Anwenden außerhalb des Kampfes „Übernehmen und UI neu laden“ drücken. Danach startet Standard. Die Namen der Beutestücke bleiben in der Sprache des Spiels.

## Bedienung

- **Automatische Rückkehr** ist in Cinematic voreingestellt. Mit Alt+Y das Interface verstecken. M oder B wie gewohnt nutzen. Nach dem letzten erkannten Fenster wird das UI wieder ausgeblendet. War es zuvor sichtbar, bleibt es sichtbar. Unter Abenteuer separat abschaltbar. Die normalen WoW-Elemente können währenddessen sichtbar sein.
- **Adventure Wheel** ist freiwillig. Im Addon unter Abenteuer einschalten und unter Tastaturbelegung → Weitere → Just One More Adventure eine freie Taste für „Adventure Wheel (halten)“ wählen. In Cinematic halten, den Mauszeiger zum gewünschten Symbol führen und loslassen. Die Mitte, Rechtsklick oder eine Auswahl weit außerhalb bricht ab. Für Klickbedienung /joa wheel verwenden.
- Im Uhrzeigersinn ab oben liegen Weltkarte, Taschen, Questlog, Einstellungen, Tierfähigkeiten und Charakter. Ohne aktives Tier ist das Tierzauberbuch eventuell nicht verfügbar. Das Wheel schließt beim Kampfbeginn sowie nach 15 Sekunden.
- Deine Belegung für B bleibt bestehen. Für alle Taschen gibt es zusätzlich /joa bags und eine frei belegbare Taste. Im Kampf bleiben die WoW-Tasten maßgeblich. Eine ausstehende Rückkehr wartet auf das Kampfende. Bei Dialogen oder Texteingaben kann das Interface offen bleiben.
- **Erweitert → Über** enthält das Porträt aus Just One Farm. Einen Link anklicken und mit Strg+C kopieren. [YouTube](https://www.youtube.com/@dennis_hilk)
- Die HUD-Deckkraft beträgt für neue Charakterkonfigurationen 50 %. Gespeicherte Werte bleiben erhalten.


## Aktualisieren

Vor dem Update außerhalb des Kampfes /joa restore ausführen, WoW beenden und den Ordner JustOneMoreAdventure in `_forever_/Interface/AddOns/` durch den aus dem Archiv ersetzen. Die TOC-Datei gehört direkt in diesen Ordner. WTF bleibt erhalten. Kamera-Profile, HUD-Stil, Sprache und Sicherungen bleiben bestehen. Nur beim Wechsel von v0.1.0 gilt Folgendes. Die frühere Einzelwahl der Ausblendgruppen wird durch zwei aktivierte Schalter ersetzt. Das Mini-HUD startet in Cinematic eingeschaltet. Das zusätzliche Waffenmodell entfällt vollständig.

## Am Kompass

- Linksklick öffnet das Menü. Rechtsklick wechselt zwischen Standard und Cinematic. Ziehen verschiebt den Kompass am Kartenrand.
- **Standard** ist nach dem Login aktiv. Das Addon gibt Kamera, Namen und Zahlen an deine WoW-Einstellungen zurück. Das Mini-HUD ist aus.
- **Cinematic** kann alle Namen und Plaketten sowie Schadens- und Heilzahlen ausblenden. Ohne Haken gelten für die entsprechende Gruppe deine eigenen Einstellungen. Ego-Zoom und Mini-HUD lassen sich getrennt wählen. Alt+Y schaltet auf Dennis’ Belegung das normale Interface um.
- Unter Optionen → AddOns → Just One More Adventure findest du dieselbe Kurzauswahl. Im eigenen Menü zeigt „Erweitert“ Symbole, Warnungen, Kameraprofile, Tasten, Sprachauswahl und Version. Wer das Minimap-Symbol ausblendet, kann es mit /joa wieder einschalten.

## Befehle

| Eingabe | Wirkung |
| --- | --- |
| /joa | Menü |
| /joa standard oder /joa restore | Eigene WoW-Einstellungen |
| /joa cinematic | Aufnahmemodus |
| /joa toggle | Modus wechseln |
| /joa hud oder /joa pov | Mini-HUD oder Ego-Zoom für Cinematic umschalten |
| /joa back | Standard und WoW-Interface einblenden |
| /joa debug | Status im Chat |

Unter Tastaturbelegung eine Rückkehrtaste wählen, falls die Minimap mit dem Interface ausgeblendet ist. Keine Taste wird ungefragt belegt. Bei Kampfende werden zurückgestellte Änderungen ausgeführt. Vor dem ersten Test in Standard mit /joa backup den Istzustand sichern und /reload ausführen. Nach einem Absturz bei Bedarf dieselbe Sicherung mit zweimal /joa recover binnen fünf Sekunden laden. Sie überschreibt zwischenzeitliche Änderungen. Ohne abgeschlossenen Reload kann die Sicherung fehlen.

Geschützte Prozente werden direkt durch den Client dargestellt. Dafür gelten Warnschwellen, Puls und automatisches Ausblenden bei 100 % nur bei frei lesbaren Werten. Ein Strich signalisiert einen fehlenden Anzeigeweg. Andere Addons und erzwungene Zielanzeigen können sichtbar bleiben.

Dennis Hilk · [Website](https://www.dennishilk.com/) · [GitHub](https://github.com/dennishilk) · [MIT](../LICENSE)
