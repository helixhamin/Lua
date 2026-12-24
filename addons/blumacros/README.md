# BLUMacros

Extract BLUMacros.zip into your Windower folder. It includes the two addon
files, BLU ability scripts, main and subjob maps, help and the blank key
script. Back up personal changes before merging. Keep the Ctrl+= and Alt+=
unbind shortcuts from your current init.txt. Load with `//lua load blumacros`.
No other addon is required. Use English Windower resources.

## Client book

Enter one command per slot on Ctrl for BLU main. For /BLU use Alt, change
slot 1 to `/console exec Macros/BLU/SJBLUAbilities.txt` and skip 2 and 7. Only
use affinity pages when your server grants the corresponding abilities.

| Slot | Command |
|---|---|
| 1 | `/console exec Macros/BLU/BLUAbilities.txt` |
| 2 | `/console wsmacros` (separate optional addon) |
| 3 | `/console blumacros physical` |
| 4 | `/console blumacros magic` |
| 5 | `/console blumacros support` |
| 6 | `/console blumacros enfeeble` |
| 7 | `/console blumacros ul` |
| 8 | `/console blumacros chain` |
| 9 | `/console blumacros combo` |
| 0 | `/console blumacros burst` |

Opening a page binds 1–0 on that modifier. Minus repeats the list and
backtick cycles groups of ten. Clear the row with modifier + equals before
opening another client page or unloading. Reopen after changing set or weapon.
An empty request leaves existing bindings alone. The addon never sets spells.
The UL page lists learned special spells. Activate Unbridled Learning or
Wisdom separately. Open a chain page while the buff is active for UL closers.

## Solo use

Set Disseverment and Regurgitation, wait for the spell lockout to expire,
equip a sword with Savage Blade available and engage with at least 1000 TP.
Open slot 9 and press the listed key for Savage Blade > Disseverment =
Distortion + Regurgitation once. Each eligible burst has a separate choice.
Check AoE labels around nearby enemies. The physical page and slot 8 include
Final Sting if set, which sacrifices the caster. Slot 9 excludes Final Sting.

The addon issues the WS, waits 2 seconds, uses Chain Affinity and waits
2 seconds (1 for Bloodrake or Tourbillion) before casting the closer. These
timings and 212 routes come from the nested L1–L3 scripts. The catalog is
a snapshot. It uses Windower names directly, correcting the Chant du Cynge
path typo for Tourbillion. No root-level multibox scripts are called.

With no matching listed nuke, or insufficient MP or cooldown availability
for the burst at launch, the chain runs alone. After a compatible skillchain
message from your closer on the original target, the addon waits 1.5 seconds,
uses Burst Affinity, waits 2 seconds and casts. Without confirmation within
6 seconds it skips the burst. Slot 0 starts directly at Burst Affinity.
The burst list uses selected damaging spells and excludes breath attacks.
Actual results depend on server rules, latency, cast time and action locks.
The timed opening steps can continue after a WS miss or failed ability.
Use `//blumacros cancel` to stop pending steps. Clearing keys alone does
not cancel a running sequence. No actions are sent to other characters.
