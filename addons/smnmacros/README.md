# SMNMacros

Load an English-language Summoner page on demand. This addon uses the
individual action files in the matching helixhamin/scripts checkout.
It does not edit macro books, monitor pet changes or manage unbind keys.

## Installation

1. Copy the smnmacros directory into Windower/addons. Keep the Lua file directly inside that directory.
2. Install the updated Abilities/SMN and Macros/SMN folders under Windower/scripts. Keep Macros/Nothing.txt and your existing Ctrl+= and Alt+= bindings in init.txt.
3. In game, enter `//lua load smnmacros`. If updating a loaded copy, use `//lua reload smnmacros`.
4. Enter the commands below on the Ctrl row for SMN main and the Alt row wherever you use /SMN. Keep slots 1 and 3 for abilities and spirits. Clear the previous elemental avatar selector on 8. Update each client set you use.

| Slot | Client macro |
|---|---|
| 4 | `/console smnmacros avatars` |
| 5 | `/console smnmacros rage` |
| 6 | `/console smnmacros ward` |
| 7 | `/console smnmacros pet` |

## Playing

Open slot 4. With the appropriate modifier, keys 1–6 summon Titan,
Leviathan, Garuda, Ifrit, Shiva and Ramuh. Keys 7–0 summon Carbuncle,
Fenrir, Diabolos and Cait Sith. Backtick summons Siren.

Clear that row with Ctrl+= or Alt+=. After the avatar appears, open slot 5
or 6 for its Blood Pacts. Press the same modifier with minus for the active
page's keys. On the pet page, 1 attacks, 2 retreats, 5 releases and 7 uses
Avatar's Favor. While a page is bound, use the permanent unbind key before
selecting another client macro on that row.

Rage and Ward check the current avatar when opened. If it changes, old
pact keys refuse to execute until you request the appropriate page again.
No pet, unsupported summons and missing scripts leave your current page
alone. Spirits and one-shot summons have no selectable pact page.
Unbind before unloading the addon. A page is a fixed list for the avatar,
so it can include actions you have not learned or your server omits.
Astral Flow pacts use 0 where applicable. The addon never activates Astral
Flow for you.
