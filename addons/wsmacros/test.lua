-- lua5.1 test.lua /path/to/Windower/res/weapon_skills.lua /path/to/scripts/
local skills = dofile(assert(arg[1]))
local root = assert(arg[2])
local known, commands, events, messages = {}, {}, {}, {}
local missing = false
_addon = {}
package.loaded.resources = {weapon_skills = skills}
windower = {
    windower_path = '',
    ffxi = {get_abilities = function() return {weapon_skills = known} end},
    file_exists = function(path)
        if missing then return false end
        local f = assert(io.open(root .. path:sub(9)))
        f:close()
        return true
    end,
    register_event = function(event, fn) events[event] = fn end,
    send_command = function(s) commands[#commands+1] = s end,
    add_to_chat = function(_,s) messages[#messages+1] = s end,
}
dofile('wsmacros.lua')
local run = events['addon command']
local pages = require('slots')
local function press(n)
    local s = commands[n]
    local cmd, arg, index = s:match('^bind %^%S wsmacros (%w+) (%d+) ?(%d*)$')
    assert(cmd, s)
    commands = {}
    run(cmd, arg, index)
end
local seen, count = {}, 0
for p, page in ipairs(pages) do
    for slot, id in ipairs(page.ids) do
        assert(not seen[id])
        seen[id], count = true, count+1
        known, commands = {id}, {}
        run()
        assert(#commands == 12)
        for k=1,10 do
            assert(commands[k] == 'bind ^'..(k%10)..' wsmacros use '..k..' '..p)
            if k ~= slot then run('use', tostring(k), tostring(p)) end
        end
        assert(#commands == 12)
        press(slot)
        assert(#commands == 1)
        local file = assert(io.open(root .. commands[1]:match('^exec (.+)$')))
        local body = file:read('*a')
        file:close()
        local name, target = body:match('input /ws "?([^"<]-)"? (<%w+>)')
        assert(name == skills[id].en, commands[1])
        assert(target == (skills[id].targets == 1 and '<me>' or '<t>'))
    end
end
assert(count == 225)
known, commands = {208,42,32,222}, {}
run()
for _, title in ipairs({'Sword 1','Sword 2','Marksmanship 1','Marksmanship 2','Sword 1'}) do
    assert(messages[#messages-1]:find(title,1,true))
    press(11)
end
known = {16}
press(1)
assert(#commands==0)
run()
press(12)
assert(#commands==0 and messages[#messages]:find('Wasp Sting'))
run()
missing=true
press(1)
assert(#commands==0 and messages[#messages]:find('Missing'))
known=nil
run()
assert(#commands==0)
print('Passed 225 fixed slots, targets, mixed rotation, stale keys, help and missing data')
