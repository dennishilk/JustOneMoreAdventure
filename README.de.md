**Deutsch** · [English](README.md)

<div align="center">
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/releases/tag/v0.4.0"><img src="docs/assets/logo.webp" width="190" alt="Just One More Adventure — JOA logo"></a>
  <h1>Just One More Adventure</h1>
  <p><strong><em>Weniger Interface. Mehr Spielwelt.</em></strong></p>
  <p>Mit Hinnerk und Kluntje durchs Eschental.</p>
</div>

[![Release](https://img.shields.io/badge/Release-v0.4.0-D4A64A?style=flat-square)](https://github.com/dennishilk/JustOneMoreAdventure/releases/tag/v0.4.0)
[![WoW Forever](https://img.shields.io/badge/WoW-Forever-8A2BE2?style=flat-square)](https://github.com/dennishilk/JustOneMoreAdventure)
![Interface](https://img.shields.io/badge/Interface-16001-F59E0B?style=flat-square)
![Lua](https://img.shields.io/badge/Lua-5.1-2C2D72?style=flat-square&logo=lua&logoColor=white)
[![CI](https://img.shields.io/github/actions/workflow/status/dennishilk/JustOneMoreAdventure/release.yml?branch=main&style=flat-square&label=CI%20%2F%20Tests)](https://github.com/dennishilk/JustOneMoreAdventure/actions/workflows/release.yml)
[![MIT](https://img.shields.io/badge/License-MIT-22A06B?style=flat-square)](LICENSE)
![Languages](https://img.shields.io/badge/Languages-11%20locales-38BDF8?style=flat-square)
![Local Only](https://img.shields.io/badge/Privacy-Local%20Only-22A06B?style=flat-square)
![Arch Linux](https://img.shields.io/badge/Arch-Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white)

<p align="center">
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/releases/download/v0.4.0/JustOneMoreAdventure-v0.4.0.zip"><strong>Download v0.4.0</strong></a> ·
  <a href="https://www.curseforge.com/wow/addons/just-one-more-adventure"><strong>CurseForge</strong></a> ·
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/releases/tag/v0.4.0">Versionshinweise</a> ·
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/issues">Fehler melden</a> ·
  <a href="https://youtu.be/647FkDkOqoc"><strong>Addon-Vorstellung ansehen</strong></a> ·
  <a href="https://youtu.be/zeDIl9EBjvQ">Ingame-Video ansehen</a>
</p>

**Just One More Adventure** lässt dich das WoW-Interface ausblenden und trotzdem sehen, wie es deinem Begleiter geht und wie viele Pfeile noch im Köcher sind. Die Idee entstand beim Farmen im Eschental. Ich wollte mit Hinnerk und seinem weißen Bären Kluntje durch den Wald ziehen, ohne ständig das Interface ein- und auszuschalten.

[![Hinnerk und Kluntje im Eschental mit vier kleinen HUD-Symbolen](docs/screenshots/Ashenvale.webp)](docs/screenshots/Ashenvale.webp)

*Leben, Mana, Begleiter und 4.546 Pfeile. Für eine Aufnahme ohne Anzeigen lässt sich auch der letzte Rest des HUD abschalten.*

## Dein Streifzug

| Funktion | Im Spiel |
| --- | --- |
| 🧭 Zwei Modi | **Standard** beim Login. **Cinematic** für Erkundung, Angeln, Farmen und Videoaufnahmen. Ein Rechtsklick auf den Kompass wechselt zurück. |
| 🎥 Kamera | Egoansicht oder dritte Person, Dreh- und Zoomtempo, automatische Nachführung, drei Kameraprofile und eigene Kopien. |
| 🌲 Freie Sicht | Namen und Plaketten getrennt von Schadens- und Heilzahlen ausblenden. |
| ❤️ Mini-HUD | Symbole einzeln wählen, HUD verschieben und skalieren. Deckkraft je Symbol, Kompaktansicht, Fadenkreuz und optionale Warnungen. |
| 🎒 Eigene Beute | Bis zu drei Meldungen mit Gegenstand, Menge oder erkannten Münzen für je vier Sekunden. Standardmäßig aus, unabhängig vom HUD. |
| 🗺️ Automatische Rückkehr | Nach dem letzten unterstützten Fenster verschwindet das zuvor versteckte Interface wieder. WoW kann es beim Öffnen kurz einblenden. |

## Adventure Wheel

[![Radialmenü mit sechs Zielen](docs/screenshots/Wheel.webp)](docs/screenshots/Wheel.webp)

Aktiviere das Wheel unter **Abenteuer** und belege **Adventure Wheel (halten)** in der WoW-Tastaturbelegung unter **Weitere**. Im Bild ist F6 ein persönliches Beispiel. Halte die Taste außerhalb des Kampfes, zeige auf Karte, Taschen, Questlog, Einstellungen, Tierfähigkeiten oder Charakter und lass los. In der Mitte brichst du ab. Für die Klickbedienung gibt es `/joa wheel`.

## Installation und erste Runde

1. Installiere das Addon über [CurseForge](https://www.curseforge.com/wow/addons/just-one-more-adventure) oder lade die **Installations-ZIP** oben herunter. Bei manueller Installation: Entpacke den Ordner `JustOneMoreAdventure` nach `_forever_/Interface/AddOns/`. Direkt im Ordner muss `JustOneMoreAdventure.toc` liegen.
2. Öffne mit Linksklick auf den Minimap-Kompass oder `/joa` das Menü. Wähle **Cinematic**. Für die Ansicht im Titelbild deaktiviere den Ego-Zoom und verwende dein WoW-Kürzel zum Ausblenden des Interfaces.
3. Belege vor der ersten Aufnahme **Zurück mit Interface**. Alternativ bringt dich `/joa back` zum Standard mit sichtbarem Interface zurück.

**Update** – Außerhalb des Kampfes `/joa restore` ausführen, WoW beenden und den Addon-Ordner ersetzen. Deine Einstellungen bleiben in den SavedVariables erhalten.

## Einblicke in den Client

Klicke auf ein Bild für die volle Auflösung.

| Abenteuer | Kamera |
| --- | --- |
| [![Abenteuer](docs/screenshots/Adventure.webp)](docs/screenshots/Adventure.webp) | [![Kamera](docs/screenshots/Camera.webp)](docs/screenshots/Camera.webp) |

| HUD | Symbole |
| --- | --- |
| [![HUD](docs/screenshots/HUD.webp)](docs/screenshots/HUD.webp) | [![Symbole](docs/screenshots/Symbols.webp)](docs/screenshots/Symbols.webp) |

| Warnungen | Profile |
| --- | --- |
| [![Warnungen](docs/screenshots/Warnings.webp)](docs/screenshots/Warnings.webp) | [![Profile](docs/screenshots/Profiles.webp)](docs/screenshots/Profiles.webp) |

| Tasten | Sprache |
| --- | --- |
| [![Tasten](docs/screenshots/Keys.webp)](docs/screenshots/Keys.webp) | [![Sprache](docs/screenshots/Language.webp)](docs/screenshots/Language.webp) |

| Über | WoW-Tastaturbelegung |
| --- | --- |
| [![Über](docs/screenshots/About.webp)](docs/screenshots/About.webp) | [![WoW-Tastaturbelegung](docs/screenshots/Bindings.webp)](docs/screenshots/Bindings.webp) |

[Zweite Ansicht der Symbole](docs/screenshots/Symbols-alt.webp)

[![Eschental ohne HUD – zum Video](docs/screenshots/Landscape.webp)](https://youtu.be/zeDIl9EBjvQ)

## Sprachen und Datenschutz

Automatische Client-Erkennung oder manuelle Auswahl unter **Erweitert → Sprachauswahl**. Elf Sprachvarianten, darunter zwei spanische Regionen mit gemeinsamen Texten.

Einstellungen bleiben lokal. Keine Telemetrie, keine externen Anfragen aus dem Addon und keine automatisierten Spielaktionen. Keine zusätzlichen Addons erforderlich.

## Grenzen und Hilfe

Geschützte Prozentwerte kann WoW anzeigen, auch wenn Warnschwellen dafür nicht verfügbar sind. Der Beutehinweis verwendet lesbare eigene Meldungen. Deren Quelle ist nicht immer erkennbar. Kamera und Namen hängen von den verfügbaren Client-Optionen ab. Die direkte Mausbewegung bleibt unverändert. Änderungen können bis zum Kampfende warten.

[Anleitung und Befehle](docs/Guide.de.md) · [Client-Tests](docs/LIVE.md) · [Technik](docs/COMPATIBILITY.md) · [Änderungen](CHANGELOG.md) · [Mitmachen](CONTRIBUTING.md)

`deDE` · `enUS` · `esES` · `esMX` · `frFR` · `itIT` · `koKR` · `ptBR` · `ruRU` · `zhCN` · `zhTW`

---

## Entwickelt von Dennis Hilk

**Dennis Hilk (nebu)** — Open-Source-Entwickler aus Ostfriesland.

**WoW Forever · EU Normal PvE · Horde · Ostfriesen Raid**

[Website](https://www.dennishilk.com/) · [GitHub](https://github.com/dennishilk) · [YouTube](https://www.youtube.com/@dennis_hilk) · [Freiwillig unterstützen](https://buymeacoffee.com/dennishilk)

### Weitere Addons

[Just One Farm](https://github.com/dennishilk/JustOneFarm) — Überblick über Beute und Erträge deiner Farmrunde.

[Just 20 Minutes](https://github.com/dennishilk/Just20Minutes) — Ein freundlicher Spielzeit-Timer.

**Für die Horde!** · *I use Arch btw.*

<sub>MIT © 2026 Dennis Hilk (nebu) · [Credits](THIRD_PARTY.md) · World of Warcraft © Blizzard Entertainment.</sub>
