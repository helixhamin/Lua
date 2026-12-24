# WSMacros

Install the wsmacros folder under Windower/addons and the matching WeaponSkills
folder under Windower/scripts. The ZIP also contains updated client templates.
Back up personal script changes before merging. Keep the existing Ctrl+=
binding to Macros/UnbindCtrl.txt. Use English Windower resources.

1. Load with `//lua load wsmacros`. For automatic startup, add `lua load wsmacros` to scripts/init.txt.
2. Put `/console wsmacros` in Ctrl+2 of each main job book you use. Alt+2 stays free. If you already use a personal Ctrl+2 macro, another free client slot works.
3. Clear the Ctrl row with Ctrl+= and open the client macro. You can also type `//wsmacros`.

| Keys | Action |
|---|---|
| Ctrl+1 through Ctrl+0 | Execute the listed individual weapon skill script |
| Ctrl+backtick | Cycle to the next available page, including ranged pages |
| Ctrl+minus | List current skills and keys |
| Ctrl+= | Clear the row before switching to another client macro or unloading |

[Fixed key chart](Slots.md) lists every page. Slots follow the order of the
[BG Wiki weapon tables](https://www.bg-wiki.com/ffxi/Category:Weapon_Skills)
with extra weapon-specific [Windower IDs](https://github.com/Windower/Resources/blob/master/resources_data/weapon_skills.lua)
appended. The chart covers 225 IDs across 14 weapon types. Automaton and
uncategorized monster actions are excluded. The old dedicated weapon pages
retain their own layouts.

Unavailable keys do nothing. Empty pages are skipped, so the number of
backtick presses can change. Savage Blade always uses Sword 2, key 1.
The addon checks Windower's available weapon skills again on every keypress.
After a weapon swap, clear the row and reopen for the new weapon. If no
skills are available when requested, existing bindings remain unchanged.
The game checks TP, range, targets and server restrictions. No equipment,
TP or job event creates bindings. Missing scripts are flagged in the list.

For an offline check from the addon directory, run
`lua5.1 test.lua /path/to/res/weapon_skills.lua /path/to/scripts/`.
