--[[
Copyright © 2026, helixhamin
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

    * Redistributions of source code must retain the above copyright
      notice, this list of conditions and the following disclaimer.
    * Redistributions in binary form must reproduce the above copyright
      notice, this list of conditions and the following disclaimer in the
      documentation and/or other materials provided with the distribution.
    * Neither the name of SMNMacros nor the
      names of its contributors may be used to endorse or promote products
      derived from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL helixhamin BE LIABLE FOR ANY
DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
]]

_addon.name = 'SMNMacros'
_addon.author = 'helixhamin'
_addon.version = '1.0.0'
_addon.commands = {'smnmacros'}

require('logger')

-- The keys are physical number-row positions. Leave gaps for missing tiers.
-- Rage: 1-3 physical, 4/5 elemental II/IV, 6-9 advanced, 0 Astral Flow.
-- Ward: 1-3 buffs, 4/5 recovery, 6-9 utility and debuffs, 0 Astral Flow.
local avatars = {
    Carbuncle = {
        rage = {[1]='Poison Nails', [6]='Meteorite', [7]='Holy Mist', [0]='Searing Light'},
        ward = {[1]='Shining Ruby', [2]='Glittering Ruby', [4]='Healing Ruby',
                [5]='Healing Ruby II', [6]='Soothing Ruby', [7]='Pacifying Ruby'},
    },
    Fenrir = {
        rage = {'Moonlit Charge', 'Crescent Fang', 'Eclipse Bite',
                [6]='Lunar Bay', [7]='Impact', [0]='Howling Moon'},
        ward = {'Ecliptic Growl', 'Ecliptic Howl', 'Heavenward Howl',
                [6]='Lunar Cry', [7]='Lunar Roar'},
    },
    Diabolos = {
        rage = {[1]='Camisado', [3]='Blindside', [6]='Nether Blast',
                [7]='Night Terror', [0]='Ruinous Omen'},
        ward = {'Noctoshield', 'Dream Shroud', [6]='Somnolence', [7]='Nightmare',
                [8]='Ultimate Terror', [9]='Pavor Nocturnus'},
    },
    CaitSith = {
        rage = {[1]='Regal Scratch', [3]='Regal Gash', [6]='Level ? Holy'},
        ward = {[4]='Raise II', [5]='Reraise II', [6]='Mewing Lullaby',
                [7]='Eerie Eye', [0]="Altana's Favor"},
    },
    Ifrit = {
        rage = {'Punch', 'Burning Strike', 'Double Punch', 'Fire II', 'Fire IV',
                'Flaming Crush', 'Meteor Strike', 'Conflag Strike', [0]='Inferno'},
        ward = {'Crimson Howl', 'Inferno Howl'},
    },
    Titan = {
        rage = {'Rock Throw', 'Rock Buster', 'Megalith Throw', 'Stone II', 'Stone IV',
                'Mountain Buster', 'Geocrush', 'Crag Throw', [0]='Earthen Fury'},
        ward = {'Earthen Ward', 'Earthen Armor'},
    },
    Leviathan = {
        rage = {'Barracuda Dive', 'Tail Whip', [4]='Water II', [5]='Water IV',
                [6]='Spinning Dive', [7]='Grand Fall', [0]='Tidal Wave'},
        ward = {[1]='Soothing Current', [4]='Spring Water', [6]='Slowga', [7]='Tidal Roar'},
    },
    Garuda = {
        rage = {'Claw', [4]='Aero II', [5]='Aero IV', [6]='Predator Claws',
                [7]='Wind Blade', [0]='Aerial Blast'},
        ward = {'Aerial Armor', 'Hastega', 'Hastega II', 'Whispering Wind', [6]='Fleet Wind'},
    },
    Shiva = {
        rage = {'Axe Kick', 'Double Slap', [4]='Blizzard II', [5]='Blizzard IV',
                [6]='Rush', [7]='Heavenly Strike', [0]='Diamond Dust'},
        ward = {'Frost Armor', 'Crystal Blessing', [6]='Sleepga', [7]='Diamond Storm'},
    },
    Ramuh = {
        rage = {'Shock Strike', 'Thunderspark', [4]='Thunder II', [5]='Thunder IV',
                [6]='Chaotic Strike', [7]='Thunderstorm', [8]='Volt Strike', [0]='Judgment Bolt'},
        ward = {'Lightning Armor', 'Rolling Thunder', [6]='Shock Squall'},
    },
    Siren = {
        rage = {'Welt', 'Roundhouse', 'Hysteric Assault', [6]='Sonic Buffet',
                [7]='Tornado II', [0]='Clarsach Call'},
        ward = {'Katabatic Blades', "Wind's Blessing", [4]='Chinook',
                [6]='Lunatic Voice', [7]='Bitter Elegy'},
    },
}

local summons = {'Titan', 'Leviathan', 'Garuda', 'Ifrit', 'Shiva', 'Ramuh',
                 'Carbuncle', 'Fenrir', 'Diabolos', [0]='Cait Sith', ['`']='Siren'}
local commands = {'Assault', 'Retreat', [5]='Release', [7]="Avatar's Favor"}
local keys = {1,2,3,4,5,6,7,8,9,0,'`'}

local function modifier()
    local p = windower.ffxi.get_player()
    if p and p.main_job == 'SMN' then return '^' end
    if p and p.sub_job == 'SMN' then return '!' end
end

local function current_avatar()
    local pet = windower.ffxi.get_mob_by_target('pet')
    return pet and pet.name and (pet.name:gsub('%s', ''))
end

local function page_for(mode, avatar)
    if mode == 'avatars' then return summons end
    if mode == 'pet' then return commands end
    if avatars[avatar] then return avatars[avatar][mode] end
end

local function filename(mode, avatar, name)
    local stem = name:gsub('[^%w]', '')
    local folder = mode == 'avatars' and stem or avatar
    if mode == 'pet' then return 'Abilities/SMN/' .. stem .. '.txt' end
    return 'Abilities/SMN/' .. folder .. '/' .. stem .. '.txt'
end

local function show(page, mode, avatar)
    log((avatar ~= 'none' and avatar .. ' ' or '') .. mode)
    for _, key in ipairs(keys) do
        if page[key] then log(tostring(key) .. ' = ' .. page[key]) end
    end
end

-- Only explicit page requests write bindings. There are no pet change listeners,
-- timers or cached pages to restore after the user's Windower unbind scripts.
local function load_page(mode, mod)
    local avatar = 'none'
    if mode == 'rage' or mode == 'ward' then avatar = current_avatar() end
    local page = page_for(mode, avatar)
    if not page then return notice('Summon a supported avatar first. Bindings unchanged.') end

    -- Validate the full page before replacing any of the previous bindings.
    for _, key in ipairs(keys) do
        if page[key] then
            local path = filename(mode, avatar, page[key])
            if not windower.file_exists(windower.windower_path .. 'scripts/' .. path) then
                return notice('Missing ' .. path .. '. Bindings unchanged.')
            end
        end
    end
    local prefix = 'smnmacros key ' .. (mod == '^' and 'main' or 'sub') .. ' ' .. mode .. ' ' .. avatar .. ' '
    for _, key in ipairs(keys) do
        local action = page[key] and (prefix .. key) or 'exec Macros/Nothing.txt'
        windower.send_command('bind ' .. mod .. key .. ' ' .. action)
    end
    windower.send_command('bind ' .. mod .. '- ' .. prefix .. 'help')
    log((mod == '^' and 'Ctrl' or 'Alt') .. ' loaded ' .. mode ..
        (avatar ~= 'none' and ' for ' .. avatar or '') .. '. Press minus with the same modifier for help.')
end

windower.register_event('addon command', function(command, side, mode, avatar, key)
    command = (command or 'help'):lower()
    local mod = modifier()
    if command == 'help' then return log('//smnmacros avatars | rage | ward | pet') end
    if not mod then return notice('SMN must be your main or subjob.') end
    if command == 'avatars' or command == 'rage' or command == 'ward' or command == 'pet' then
        return load_page(command, mod)
    end
    if command ~= 'key' or side ~= (mod == '^' and 'main' or 'sub') then return end
    local page = page_for(mode, avatar)
    if not page then return end
    if key == 'help' then return show(page, mode, avatar) end
    if mode == 'rage' or mode == 'ward' then
        if current_avatar() ~= avatar then
            return notice('Avatar changed. Load Rage or Ward again.')
        end
    end
    local name = page[tonumber(key) or key]
    if name then windower.send_command('exec ' .. filename(mode, avatar, name)) end
end)
