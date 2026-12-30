**English** · [Deutsch](README.de.md)

<div align="center">
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/releases/tag/v0.4.0"><img src="docs/assets/logo.webp" width="190" alt="Just One More Adventure — JOA logo"></a>
  <h1>Just One More Adventure</h1>
  <p><strong><em>Less interface. More world.</em></strong></p>
  <p>A walk through Ashenvale with Hinnerk and Kluntje.</p>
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
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/releases/tag/v0.4.0">Release notes</a> ·
  <a href="https://github.com/dennishilk/JustOneMoreAdventure/issues">Report an issue</a> ·
  <a href="https://youtu.be/647FkDkOqoc"><strong>Watch the addon showcase</strong></a> ·
  <a href="https://youtu.be/zeDIl9EBjvQ">Watch the in-game video</a>
</p>

**Just One More Adventure** lets you hide the WoW interface and still see how your pet is doing and how many arrows you have left. I built it while farming in Ashenvale. I wanted to follow Hinnerk and his white bear Kluntje through the forest without constantly switching the interface back on.

[![Hinnerk and Kluntje in Ashenvale with four small HUD icons](docs/screenshots/Ashenvale.webp)](docs/screenshots/Ashenvale.webp)

*Health, mana, pet health and 4,546 arrows. For a clean recording, you can turn off the last four icons too.*

## Out on the trail

| Feature | In game |
| --- | --- |
| 🧭 Two modes | Start in **Standard**. Choose **Cinematic** for exploring, fishing, farming or recording. Right-click the compass to switch back. |
| 🎥 Camera | First or third person, turn and zoom speeds, automatic follow, three camera presets and custom copies. |
| 🌲 Clear view | Hide names and plates independently of damage and healing numbers. |
| ❤️ Mini HUD | Pick individual symbols, position and scale the HUD, adjust opacity per icon and choose compact mode, a crosshair or optional alerts. |
| 🎒 Personal loot | Up to three item, quantity or coin receipts for four seconds each. Off by default and independent of the HUD. |
| 🗺️ Automatic return | Close the last supported panel to hide a previously hidden interface again. WoW can show the full UI while a panel is open. |

## Adventure Wheel

[![Six shortcuts on the Adventure Wheel](docs/screenshots/Wheel.webp)](docs/screenshots/Wheel.webp)

Enable the wheel under **Adventure** and bind **Adventure Wheel (hold)** under **Other** in WoW Key Bindings. F6 in the screenshot is a personal choice. Outside combat, hold the key, point at the map, bags, quests, settings, pet spells or character, then release. Return to the center to cancel. Prefer clicking? Use `/joa wheel`.

## Install and start exploring

1. Install the addon via [CurseForge](https://www.curseforge.com/wow/addons/just-one-more-adventure) or download the **install ZIP** above. For manual installation: extract `JustOneMoreAdventure` into `_forever_/Interface/AddOns/`. The folder should directly contain `JustOneMoreAdventure.toc`.
2. Left-click the minimap compass or type `/joa`. Choose **Cinematic**. For the view in the opening screenshot, turn off first-person zoom and use your WoW Toggle UI key.
3. Bind **Return and show interface** before recording. You can also use `/joa back` to return to Standard with the interface visible.

**Updating** – Use `/joa restore` outside combat, quit WoW and replace the addon folder. Your settings stay in SavedVariables.

## Inside the real client

Click any screenshot to view it at full size.

| Adventure | Camera |
| --- | --- |
| [![Adventure](docs/screenshots/Adventure.webp)](docs/screenshots/Adventure.webp) | [![Camera](docs/screenshots/Camera.webp)](docs/screenshots/Camera.webp) |

| HUD | Symbols |
| --- | --- |
| [![HUD](docs/screenshots/HUD.webp)](docs/screenshots/HUD.webp) | [![Symbols](docs/screenshots/Symbols.webp)](docs/screenshots/Symbols.webp) |

| Warnings | Profiles |
| --- | --- |
| [![Warnings](docs/screenshots/Warnings.webp)](docs/screenshots/Warnings.webp) | [![Profiles](docs/screenshots/Profiles.webp)](docs/screenshots/Profiles.webp) |

| Keys | Language |
| --- | --- |
| [![Keys](docs/screenshots/Keys.webp)](docs/screenshots/Keys.webp) | [![Language](docs/screenshots/Language.webp)](docs/screenshots/Language.webp) |

| About | Bindings |
| --- | --- |
| [![About](docs/screenshots/About.webp)](docs/screenshots/About.webp) | [![Bindings](docs/screenshots/Bindings.webp)](docs/screenshots/Bindings.webp) |

[Alternate icon settings](docs/screenshots/Symbols-alt.webp)

[![Ashenvale without the HUD – watch the video](docs/screenshots/Landscape.webp)](https://youtu.be/zeDIl9EBjvQ)

## Languages and privacy

Follow the client or choose a language under **Advanced → Language**. Eleven locale options include two Spanish regions sharing a translation.

Settings stay local. No telemetry, external network requests from the addon, automated gameplay or required dependencies.

## Limits and help

WoW can display protected percentages even when threshold alerts are unavailable. Loot receipts require readable personal messages and may include other sources. Camera and name controls depend on available client settings. Direct mouse movement is unchanged. Some changes wait until combat ends.

[Guide and commands](docs/Guide.md) · [Live checks](docs/LIVE.md) · [Compatibility](docs/COMPATIBILITY.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)

`deDE` · `enUS` · `esES` · `esMX` · `frFR` · `itIT` · `koKR` · `ptBR` · `ruRU` · `zhCN` · `zhTW`

---

## Made by Dennis Hilk

**Dennis Hilk (nebu)** — open-source developer from East Frisia, Germany.

**WoW Forever · EU Normal PvE · Horde · Ostfriesen Raid**

[Website](https://www.dennishilk.com/) · [GitHub](https://github.com/dennishilk) · [YouTube](https://www.youtube.com/@dennis_hilk) · [Voluntary support](https://buymeacoffee.com/dennishilk)

### Sister projects

[Just One Farm](https://github.com/dennishilk/JustOneFarm) — Track the loot and earnings from a farming session.

[Just 20 Minutes](https://github.com/dennishilk/Just20Minutes) — A friendly session timer.

**For the Horde!** · *I use Arch btw.*

<sub>MIT © 2026 Dennis Hilk (nebu) · [Credits](THIRD_PARTY.md) · World of Warcraft © Blizzard Entertainment.</sub>
