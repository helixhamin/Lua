-- Spell page, target, burst candidate, area effect. Indexed by Windower spell ID.
local spells = {
    [718] = {'magic', '<t>', true, true}, -- Atramentous Libations
    [541] = {'magic', '<t>', true, true}, -- Blood Saber
    [604] = {'magic', '<t>', false, true}, -- Bad Breath
    [703] = {'magic', '<t>', true, true}, -- Embalming Earth
    [555] = {'magic', '<t>', false, true}, -- Magnetite Cloud
    [524] = {'magic', '<t>', true, true}, -- Sandspin
    [618] = {'magic', '<t>', true, true}, -- Blastbomb
    [626] = {'magic', '<t>', true, true}, -- Bomb Toss
    [591] = {'magic', '<t>', false, true}, -- Heat Breath
    [533] = {'magic', '<me>', false, true}, -- Self-Destruct
    [675] = {'magic', '<t>', true, true}, -- Thermal Pulse
    [535] = {'magic', '<t>', false, true}, -- Cold Wave
    [608] = {'magic', '<t>', false, true}, -- Frost Breath
    [531] = {'magic', '<t>', true, true}, -- Ice Break
    [595] = {'magic', '<t>', false, true}, -- 1000 Needles
    [713] = {'magic', '<t>', true, true}, -- Diffusion Ray
    [565] = {'magic', '<t>', false, true}, -- Radiant Breath
    [707] = {'magic', '<t>', true, true}, -- Retinal Glare
    [680] = {'magic', '<t>', true, true}, -- Charged Whisker
    [695] = {'magic', '<t>', false, true}, -- Thunder Breath
    [656] = {'magic', '<t>', true, true}, -- Acrid Stream
    [544] = {'magic', '<t>', true, true}, -- Cursed Sphere
    [705] = {'magic', '<t>', true, true}, -- Foul Waters
    [515] = {'magic', '<t>', true, true}, -- Maelstrom
    [716] = {'magic', '<t>', true, true}, -- Nectarous Deluge
    [536] = {'magic', '<t>', false, true}, -- Poison Breath
    [702] = {'magic', '<t>', true, true}, -- Rending Deluge
    [694] = {'magic', '<t>', false, true}, -- Vapor Spray
    [513] = {'magic', '<t>', false, true}, -- Venom Shell
    [687] = {'magic', '<t>', true, true}, -- Water Bomb
    [629] = {'magic', '<t>', false, true}, -- Flying Hip Press
    [563] = {'magic', '<t>', false, true}, -- Hecatomb Wave
    [663] = {'magic', '<t>', true, true}, -- Leafstorm
    [715] = {'magic', '<t>', true, true}, -- Molting Plumage
    [534] = {'magic', '<t>', true, true}, -- Mysterious Light
    [708] = {'magic', '<t>', true, true}, -- Subduction
    [701] = {'magic', '<t>', true, true}, -- Tempestuous Upheaval
    [698] = {'magic', '<t>', false, true}, -- Wind Breath
    [564] = {'physical', '<t>', false, true}, -- Body Slam
    [628] = {'physical', '<t>', false, true}, -- Frypan
    [622] = {'physical', '<t>', false, true}, -- Grand Slam
    [640] = {'physical', '<t>', false, true}, -- Tail Slap
    [620] = {'physical', '<t>', false, true}, -- Battle Dance
    [587] = {'physical', '<t>', false, true}, -- Claw Cyclone
    [677] = {'physical', '<t>', false, true}, -- Empty Thrash
    [669] = {'physical', '<t>', false, true}, -- Whirl of Rage
    [678] = {'enfeeble', '<t>', false, false}, -- Dream Flower
    [633] = {'enfeeble', '<t>', false, false}, -- Enervation
    [605] = {'enfeeble', '<t>', false, false}, -- Geist Wall
    [575] = {'enfeeble', '<t>', false, false}, -- Jettatura
    [521] = {'enfeeble', '<t>', false, false}, -- MP Drainkiss
    [686] = {'enfeeble', '<t>', false, false}, -- Mortal Ray
    [621] = {'enfeeble', '<t>', false, false}, -- Sandspray
    [598] = {'enfeeble', '<t>', false, false}, -- Soporific
    [660] = {'enfeeble', '<t>', false, false}, -- Cimicine Discharge
    [548] = {'enfeeble', '<t>', false, false}, -- Filamented Hold
    [588] = {'enfeeble', '<t>', false, false}, -- Lowing
    [572] = {'enfeeble', '<t>', false, false}, -- Sound Blast
    [610] = {'enfeeble', '<t>', false, false}, -- Infrasonics
    [612] = {'enfeeble', '<t>', false, false}, -- Actinic Burst
    [592] = {'enfeeble', '<t>', false, false}, -- Blank Gaze
    [634] = {'enfeeble', '<t>', false, false}, -- Light of Penance
    [646] = {'enfeeble', '<t>', true, false}, -- Magic Hammer
    [584] = {'enfeeble', '<t>', false, false}, -- Sheep Song
    [576] = {'enfeeble', '<t>', false, false}, -- Yawn
    [616] = {'enfeeble', '<t>', false, false}, -- Temporal Shift
    [606] = {'enfeeble', '<t>', false, false}, -- Awful Eye
    [659] = {'enfeeble', '<t>', false, false}, -- Demoralizing Roar
    [671] = {'enfeeble', '<t>', false, false}, -- Auroral Drape
    [582] = {'enfeeble', '<t>', false, false}, -- Chaotic Eye
    [573] = {'enfeeble', '<t>', false, false}, -- Feather Tickle
    [561] = {'enfeeble', '<t>', false, false}, -- Frightful Roar
    [684] = {'enfeeble', '<t>', false, false}, -- Reaving Wind
    [537] = {'enfeeble', '<t>', false, false}, -- Stinking Gas
    [579] = {'enfeeble', '<t>', false, false}, -- Voracious Trunk
    [642] = {'support', '<me>', false, false}, -- Amplification
    [661] = {'support', '<me>', false, false}, -- Animating Wail
    [685] = {'support', '<me>', false, false}, -- Barrier Tusk
    [662] = {'support', '<me>', false, false}, -- Battery Charge
    [547] = {'support', '<me>', false, false}, -- Cocoon
    [632] = {'support', '<me>', false, false}, -- Diamondhide
    [710] = {'support', '<me>', false, false}, -- Erratic Flutter
    [674] = {'support', '<me>', false, false}, -- Fantod
    [574] = {'support', '<me>', false, false}, -- Feather Barrier
    [668] = {'support', '<me>', false, false}, -- Magic Barrier
    [538] = {'support', '<me>', false, false}, -- Memento Mori
    [517] = {'support', '<me>', false, false}, -- Metallic Body
    [700] = {'support', '<me>', false, false}, -- Nature's Meditation
    [679] = {'support', '<me>', false, false}, -- Occultation
    [696] = {'support', '<me>', false, false}, -- O. Counterstance
    [615] = {'support', '<me>', false, false}, -- Plasma Charge
    [613] = {'support', '<me>', false, false}, -- Reactor Cool
    [530] = {'support', '<me>', false, false}, -- Refueling
    [664] = {'support', '<me>', false, false}, -- Regeneration
    [614] = {'support', '<me>', false, false}, -- Saline Coat
    [655] = {'support', '<me>', false, false}, -- Triumphant Roar
    [636] = {'support', '<me>', false, false}, -- Warm-Up
    [647] = {'support', '<me>', false, false}, -- Zephyr Mantle
    [645] = {'support', '<me>', false, false}, -- Exuviation
    [581] = {'support', '<me>', false, false}, -- Healing Breeze
    [593] = {'support', '<stpt>', false, false}, -- Magic Fruit
    [658] = {'support', '<stpt>', false, false}, -- Plenilune Embrace
    [549] = {'support', '<me>', false, false}, -- Pollen
    [711] = {'support', '<me>', false, false}, -- Restoral
    [690] = {'support', '<me>', false, false}, -- White Wind
    [578] = {'support', '<stpt>', false, false}, -- Wild Carrot
    [681] = {'support', '<me>', false, false}, -- Winds of Promy.
    [570] = {'magic', '<t>', true, false}, -- Blood Drain
    [689] = {'magic', '<t>', true, false}, -- Dark Orb
    [522] = {'magic', '<t>', true, false}, -- Death Ray
    [542] = {'magic', '<t>', true, false}, -- Digest
    [683] = {'magic', '<t>', true, false}, -- Evryone. Grudge
    [557] = {'magic', '<t>', true, false}, -- Eyes On Me
    [672] = {'magic', '<t>', true, false}, -- Osmosis
    [657] = {'magic', '<t>', true, false}, -- Blazing Bound
    [637] = {'magic', '<t>', true, false}, -- Firespit
    [712] = {'magic', '<t>', true, false}, -- Rail Cannon
    [532] = {'magic', '<t>', true, false}, -- Blitzstrahl
    [644] = {'magic', '<t>', true, false}, -- Mind Blast
    [651] = {'magic', '<t>', true, false}, -- Corrosive Ooze
    [648] = {'magic', '<t>', true, false}, -- Regurgitation
    [653] = {'physical', '<t>', false, false}, -- Asuran Claws
    [529] = {'physical', '<t>', false, false}, -- Bludgeon
    [643] = {'physical', '<t>', false, false}, -- Cannonball
    [589] = {'physical', '<t>', false, false}, -- Dimensional Death
    [560] = {'physical', '<t>', false, false}, -- Frenetic Rip
    [666] = {'physical', '<t>', false, false}, -- Goblin Rush
    [623] = {'physical', '<t>', false, false}, -- Head Butt
    [688] = {'physical', '<t>', false, false}, -- Heavy Strike
    [567] = {'physical', '<t>', false, false}, -- Helldive
    [631] = {'physical', '<t>', false, false}, -- Hydro Shot
    [641] = {'physical', '<t>', false, false}, -- Hysteric Barrage
    [569] = {'physical', '<t>', false, false}, -- Jet Stream
    [551] = {'physical', '<t>', false, false}, -- Power Attack
    [585] = {'physical', '<t>', false, false}, -- Ram Charge
    [545] = {'physical', '<t>', false, false}, -- Sickle Slash
    [597] = {'physical', '<t>', false, false}, -- Sprout Smack
    [654] = {'physical', '<t>', false, false}, -- Sub-zero Smash
    [539] = {'physical', '<t>', false, false}, -- Terror Touch
    [594] = {'physical', '<t>', false, false}, -- Uppercut
    [706] = {'physical', '<t>', false, false}, -- Glutinous Dart
    [704] = {'physical', '<t>', false, false}, -- Paralyzing Triad
    [697] = {'physical', '<t>', false, false}, -- Amorphic Spikes
    [670] = {'physical', '<t>', false, false}, -- Benthic Typhoon
    [611] = {'physical', '<t>', false, false}, -- Disseverment
    [638] = {'physical', '<t>', false, false}, -- Feather Storm
    [665] = {'physical', '<t>', false, false}, -- Final Sting
    [596] = {'physical', '<t>', false, false}, -- Pinecone Bomb
    [673] = {'physical', '<t>', false, false}, -- Quad. Continuum
    [599] = {'physical', '<t>', false, false}, -- Queasyshroom
    [519] = {'physical', '<t>', false, false}, -- Screwdriver
    [714] = {'physical', '<t>', false, false}, -- Sinker Drill
    [603] = {'physical', '<t>', false, false}, -- Wild Oats
    [699] = {'physical', '<t>', false, false}, -- Barbed Crescent
    [554] = {'physical', '<t>', false, false}, -- Death Scissors
    [682] = {'physical', '<t>', false, false}, -- Delta Thrust
    [577] = {'physical', '<t>', false, false}, -- Foot Kick
    [543] = {'physical', '<t>', false, false}, -- Mandibular Bite
    [693] = {'physical', '<t>', false, false}, -- Quadrastrike
    [650] = {'physical', '<t>', false, false}, -- Seedspray
    [527] = {'physical', '<t>', false, false}, -- Smite of Rage
    [540] = {'physical', '<t>', false, false}, -- Spinal Cleave
    [652] = {'physical', '<t>', false, false}, -- Spiral Spin
    [692] = {'physical', '<t>', false, false}, -- Sudden Lunge
    [709] = {'physical', '<t>', false, false}, -- Thrashing Assault
    [667] = {'physical', '<t>', false, false}, -- Vanity Dive
    [617] = {'physical', '<t>', false, false}, -- Vertical Cleave
    [717] = {'physical', '<t>', false, false}, -- Sweeping Gouge
    [719] = {'magic', '<t>', true, true},
    [720] = {'magic', '<t>', true, true},
    [721] = {'magic', '<t>', true, true},
    [722] = {'magic', '<t>', true, true},
    [723] = {'physical', '<t>', false, false},
    [724] = {'magic', '<t>', true, true},
    [725] = {'magic', '<t>', true, true},
    [726] = {'magic', '<t>', true, true},
    [727] = {'magic', '<t>', true, true},
    [728] = {'magic', '<t>', true, true},
}
-- Result, weapon skill, closer, delay after Chain Affinity.
local routes = {
    {'Darkness', 'Chant du Cygne', 697, 2},
    {'Darkness', 'Chant du Cygne', 670, 2},
    {'Darkness', 'Chant du Cygne', 'Bloodrake', 1},
    {'Darkness', 'Expiacion', 697, 2},
    {'Darkness', 'Expiacion', 670, 2},
    {'Darkness', 'Expiacion', 617, 2},
    {'Darkness', 'Requiescat', 699, 2},
    {'Darkness', 'Requiescat', 611, 2},
    {'Darkness', 'Requiescat', 673, 2},
    {'Light', 'Black Halo', 643, 2},
    {'Light', 'Black Halo', 665, 2},
    {'Light', 'Black Halo', 666, 2},
    {'Light', 'Realmrazer', 585, 2},
    {'Light', 'Realmrazer', 654, 2},
    {'Light', 'Chant du Cygne', 'Tourbillion', 1},
    {'Light', 'Glory Slash', 585, 2},
    {'Light', 'Glory Slash', 654, 2},
    {'Light', 'Savage Blade', 643, 2},
    {'Light', 'Savage Blade', 665, 2},
    {'Light', 'Savage Blade', 666, 2},
    {'Light', 'Uriel Blade', 643, 2},
    {'Light', 'Uriel Blade', 665, 2},
    {'Light', 'Uriel Blade', 666, 2},
    {'Distortion', 'Black Halo', 611, 2},
    {'Distortion', 'Black Halo', 673, 2},
    {'Distortion', 'Savage Blade', 'Bloodrake', 1},
    {'Distortion', 'Savage Blade', 611, 2},
    {'Distortion', 'Savage Blade', 673, 2},
    {'Fragmentation', 'Skullbreaker', 631, 2},
    {'Fragmentation', 'Skullbreaker', 551, 2},
    {'Fragmentation', 'Skullbreaker', 597, 2},
    {'Fragmentation', 'Skullbreaker', 640, 2},
    {'Fusion', 'Burning Blade', 620, 2},
    {'Fusion', 'Burning Blade', 564, 2},
    {'Fusion', 'Burning Blade', 589, 2},
    {'Fusion', 'Burning Blade', 628, 2},
    {'Fusion', 'Burning Blade', 623, 2},
    {'Fusion', 'Burning Blade', 569, 2},
    {'Fusion', 'Burning Blade', 594, 2},
    {'Fusion', 'Expiacion', 643, 2},
    {'Fusion', 'Red Lotus Blade', 620, 2},
    {'Fusion', 'Red Lotus Blade', 564, 2},
    {'Fusion', 'Red Lotus Blade', 589, 2},
    {'Fusion', 'Red Lotus Blade', 628, 2},
    {'Fusion', 'Red Lotus Blade', 623, 2},
    {'Fusion', 'Red Lotus Blade', 569, 2},
    {'Fusion', 'Red Lotus Blade', 594, 2},
    {'Gravitation', 'True Strike', 554, 2},
    {'Gravitation', 'True Strike', 599, 2},
    {'Gravitation', 'True Strike', 545, 2},
    {'Gravitation', 'True Strike', 539, 2},
    {'Gravitation', 'Red Lotus Blade', 554, 2},
    {'Gravitation', 'Red Lotus Blade', 599, 2},
    {'Gravitation', 'Red Lotus Blade', 545, 2},
    {'Gravitation', 'Red Lotus Blade', 539, 2},
    {'Compression', 'Flash Nova', 554, 2},
    {'Compression', 'Flash Nova', 545, 2},
    {'Compression', 'Skullbreaker', 554, 2},
    {'Compression', 'Skullbreaker', 599, 2},
    {'Compression', 'Skullbreaker', 545, 2},
    {'Compression', 'Skullbreaker', 539, 2},
    {'Detonation', 'Judgment', 577, 2},
    {'Detonation', 'Judgment', 641, 2},
    {'Detonation', 'Judgment', 527, 2},
    {'Detonation', 'Judgment', 540, 2},
    {'Detonation', 'Seraph Strike', 577, 2},
    {'Detonation', 'Seraph Strike', 641, 2},
    {'Detonation', 'Seraph Strike', 527, 2},
    {'Detonation', 'Seraph Strike', 540, 2},
    {'Detonation', 'Shining Strike', 577, 2},
    {'Detonation', 'Shining Strike', 641, 2},
    {'Detonation', 'Shining Strike', 527, 2},
    {'Detonation', 'Shining Strike', 540, 2},
    {'Detonation', 'True Strike', 577, 2},
    {'Detonation', 'True Strike', 641, 2},
    {'Detonation', 'True Strike', 527, 2},
    {'Detonation', 'True Strike', 540, 2},
    {'Detonation', 'Circle Blade', 577, 2},
    {'Detonation', 'Circle Blade', 641, 2},
    {'Detonation', 'Circle Blade', 527, 2},
    {'Detonation', 'Circle Blade', 540, 2},
    {'Detonation', 'Fast Blade', 577, 2},
    {'Detonation', 'Fast Blade', 641, 2},
    {'Detonation', 'Fast Blade', 527, 2},
    {'Detonation', 'Fast Blade', 540, 2},
    {'Detonation', 'Flat Blade', 577, 2},
    {'Detonation', 'Flat Blade', 641, 2},
    {'Detonation', 'Flat Blade', 527, 2},
    {'Detonation', 'Flat Blade', 540, 2},
    {'Detonation', 'Savage Blade', 577, 2},
    {'Detonation', 'Savage Blade', 641, 2},
    {'Detonation', 'Savage Blade', 527, 2},
    {'Detonation', 'Savage Blade', 540, 2},
    {'Detonation', 'Seraph Blade', 577, 2},
    {'Detonation', 'Seraph Blade', 641, 2},
    {'Detonation', 'Seraph Blade', 527, 2},
    {'Detonation', 'Seraph Blade', 540, 2},
    {'Detonation', 'Shining Blade', 577, 2},
    {'Detonation', 'Shining Blade', 641, 2},
    {'Detonation', 'Shining Blade', 527, 2},
    {'Detonation', 'Shining Blade', 540, 2},
    {'Detonation', 'Vorpal Blade', 577, 2},
    {'Detonation', 'Vorpal Blade', 641, 2},
    {'Detonation', 'Vorpal Blade', 527, 2},
    {'Detonation', 'Vorpal Blade', 540, 2},
    {'Impaction', 'Brainshaker', 620, 2},
    {'Impaction', 'Brainshaker', 564, 2},
    {'Impaction', 'Brainshaker', 589, 2},
    {'Impaction', 'Brainshaker', 628, 2},
    {'Impaction', 'Brainshaker', 623, 2},
    {'Impaction', 'Brainshaker', 569, 2},
    {'Impaction', 'Brainshaker', 594, 2},
    {'Impaction', 'Flash Nova', 666, 2},
    {'Impaction', 'Flash Nova', 594, 2},
    {'Impaction', 'Skullbreaker', 620, 2},
    {'Impaction', 'Skullbreaker', 564, 2},
    {'Impaction', 'Skullbreaker', 589, 2},
    {'Impaction', 'Skullbreaker', 628, 2},
    {'Impaction', 'Skullbreaker', 623, 2},
    {'Impaction', 'Skullbreaker', 569, 2},
    {'Impaction', 'Skullbreaker', 594, 2},
    {'Impaction', 'Circle Blade', 620, 2},
    {'Impaction', 'Circle Blade', 564, 2},
    {'Impaction', 'Circle Blade', 589, 2},
    {'Impaction', 'Circle Blade', 628, 2},
    {'Impaction', 'Circle Blade', 623, 2},
    {'Impaction', 'Circle Blade', 569, 2},
    {'Impaction', 'Circle Blade', 594, 2},
    {'Induration', 'Brainshaker', 560, 2},
    {'Induration', 'Brainshaker', 622, 2},
    {'Induration', 'Brainshaker', 543, 2},
    {'Induration', 'Flash Nova', 560, 2},
    {'Induration', 'Skullbreaker', 560, 2},
    {'Induration', 'Skullbreaker', 622, 2},
    {'Induration', 'Skullbreaker', 543, 2},
    {'Induration', 'Circle Blade', 560, 2},
    {'Induration', 'Circle Blade', 622, 2},
    {'Induration', 'Circle Blade', 543, 2},
    {'Liquefaction', 'Judgment', 529, 2},
    {'Liquefaction', 'Judgment', 596, 2},
    {'Liquefaction', 'Judgment', 594, 2},
    {'Liquefaction', 'Seraph Strike', 529, 2},
    {'Liquefaction', 'Seraph Strike', 596, 2},
    {'Liquefaction', 'Seraph Strike', 594, 2},
    {'Liquefaction', 'Shining Strike', 529, 2},
    {'Liquefaction', 'Shining Strike', 596, 2},
    {'Liquefaction', 'Shining Strike', 594, 2},
    {'Liquefaction', 'True Strike', 529, 2},
    {'Liquefaction', 'True Strike', 596, 2},
    {'Liquefaction', 'True Strike', 594, 2},
    {'Liquefaction', 'Circle Blade', 529, 2},
    {'Liquefaction', 'Circle Blade', 596, 2},
    {'Liquefaction', 'Circle Blade', 594, 2},
    {'Liquefaction', 'Fast Blade', 529, 2},
    {'Liquefaction', 'Fast Blade', 596, 2},
    {'Liquefaction', 'Fast Blade', 594, 2},
    {'Liquefaction', 'Flat Blade', 529, 2},
    {'Liquefaction', 'Flat Blade', 596, 2},
    {'Liquefaction', 'Flat Blade', 594, 2},
    {'Liquefaction', 'Seraph Blade', 529, 2},
    {'Liquefaction', 'Seraph Blade', 596, 2},
    {'Liquefaction', 'Seraph Blade', 594, 2},
    {'Liquefaction', 'Shining Blade', 529, 2},
    {'Liquefaction', 'Shining Blade', 596, 2},
    {'Liquefaction', 'Shining Blade', 594, 2},
    {'Liquefaction', 'Vorpal Blade', 529, 2},
    {'Liquefaction', 'Vorpal Blade', 596, 2},
    {'Liquefaction', 'Vorpal Blade', 594, 2},
    {'Reverberation', 'Fast Blade', 554, 2},
    {'Reverberation', 'Fast Blade', 631, 2},
    {'Reverberation', 'Fast Blade', 551, 2},
    {'Reverberation', 'Fast Blade', 597, 2},
    {'Reverberation', 'Fast Blade', 640, 2},
    {'Reverberation', 'Fast Blade', 539, 2},
    {'Reverberation', 'Savage Blade', 554, 2},
    {'Reverberation', 'Savage Blade', 631, 2},
    {'Reverberation', 'Savage Blade', 551, 2},
    {'Reverberation', 'Savage Blade', 597, 2},
    {'Reverberation', 'Savage Blade', 640, 2},
    {'Reverberation', 'Savage Blade', 539, 2},
    {'Reverberation', 'Seraph Blade', 554, 2},
    {'Reverberation', 'Seraph Blade', 631, 2},
    {'Reverberation', 'Seraph Blade', 551, 2},
    {'Reverberation', 'Seraph Blade', 597, 2},
    {'Reverberation', 'Seraph Blade', 640, 2},
    {'Reverberation', 'Seraph Blade', 539, 2},
    {'Reverberation', 'Shining Blade', 554, 2},
    {'Reverberation', 'Shining Blade', 631, 2},
    {'Reverberation', 'Shining Blade', 551, 2},
    {'Reverberation', 'Shining Blade', 597, 2},
    {'Reverberation', 'Shining Blade', 640, 2},
    {'Reverberation', 'Shining Blade', 539, 2},
    {'Reverberation', 'Vorpal Blade', 554, 2},
    {'Reverberation', 'Vorpal Blade', 631, 2},
    {'Reverberation', 'Vorpal Blade', 551, 2},
    {'Reverberation', 'Vorpal Blade', 597, 2},
    {'Reverberation', 'Vorpal Blade', 640, 2},
    {'Reverberation', 'Vorpal Blade', 539, 2},
    {'Scission', 'True Strike', 587, 2},
    {'Scission', 'True Strike', 519, 2},
    {'Scission', 'True Strike', 540, 2},
    {'Scission', 'Burning Blade', 587, 2},
    {'Scission', 'Burning Blade', 519, 2},
    {'Scission', 'Burning Blade', 540, 2},
    {'Scission', 'Red Lotus Blade', 587, 2},
    {'Scission', 'Red Lotus Blade', 519, 2},
    {'Scission', 'Red Lotus Blade', 540, 2},
    {'Transfixion', 'Black Halo', 589, 2},
    {'Transfixion', 'Black Halo', 638, 2},
    {'Transfixion', 'Black Halo', 567, 2},
    {'Transfixion', 'Black Halo', 519, 2},
    {'Transfixion', 'Black Halo', 603, 2},
}
return {spells=spells, routes=routes}
