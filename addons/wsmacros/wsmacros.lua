_addon.name = 'WSMacros'
_addon.author = 'Codex'
_addon.version = '1.0'
_addon.commands = {'wsmacros'}

local skills = require('resources').weapon_skills
local pages = require('slots')
local function log(text)
    windower.add_to_chat(207, 'WS | ' .. text)
end

local function available()
    local result = {}
    local abilities = windower.ffxi.get_abilities()
    for _, id in pairs(abilities and abilities.weapon_skills or {}) do
        if skills[id] and skills[id].en then result[id] = true end
    end
    return result
end

local function path(page, id)
    local stem = skills[id].en:gsub('[^%w]', '')
    return 'WeaponSkills/' .. page.folder .. '/' .. stem .. '.txt'
end

local function installed(page, id)
    return windower.file_exists(windower.windower_path .. 'scripts/' .. path(page, id))
end

-- Choose whole pages only. Never renumber skills on a partially available page.
local function next_page(current, known)
    for step = 1, #pages do
        local index = (current + step - 1) % #pages + 1
        for _, id in ipairs(pages[index].ids) do
            if known[id] then return index end
        end
    end
end

local function describe(page, known)
    log(page.title .. '  |  Ctrl+backtick cycles, Ctrl+= clears')
    local count = 0
    for slot, id in ipairs(page.ids) do
        if known[id] then
            local warning = installed(page, id) and '' or ' (script missing)'
            log(('%d  %s%s'):format(slot % 10, skills[id].en, warning))
            count = count + 1
        end
    end
    if count == 0 then log('No skills active here. Cycle or reopen WSMacros.') end
end

local function open(current, known)
    local index = next_page(current, known)
    if not index then return log('No available weapon skills. Bindings unchanged.') end
    local page = pages[index]
    local function bind(key, cmd)
        windower.send_command('bind ^' .. key .. ' wsmacros ' .. cmd .. ' ' .. index)
    end
    -- Bind even empty keys so they cannot trigger a previous page or client macro.
    for slot = 1, 10 do
        bind(slot % 10, 'use ' .. slot)
    end
    bind(string.char(96), 'next')
    bind('-', 'show')
    describe(page, known)
end

-- Page and slot travel with the binding. No equipment listener can rebind
-- a row cleared by UnbindCtrl.txt or taken over by another addon.
windower.register_event('addon command', function(cmd, arg, index)
    local known = available()
    if not cmd or cmd == '' then return open(0, known) end
    if cmd == 'next' then return open(tonumber(arg) or 0, known) end
    if cmd == 'show' and pages[tonumber(arg)] then
        return describe(pages[tonumber(arg)], known)
    end
    if cmd ~= 'use' then return log('Use //wsmacros to open the first available page.') end
    local page = pages[tonumber(index)]
    local id = page and page.ids[tonumber(arg)]
    if not id or not known[id] then return end
    if not installed(page, id) then return log('Missing ' .. path(page, id)) end
    windower.send_command('exec ' .. path(page, id))
end)
