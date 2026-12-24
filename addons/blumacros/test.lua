-- Run with lua5.1 test.lua from this folder, outside Windower.
local info=dofile('../bluguide/res/spellinfo.lua')
local r={spells={},weapon_skills={[1]={en='Savage Blade'}},job_abilities={},buffs={}}
for id,s in pairs(info) do
    r.spells[id]={type='BlueMagic',en=s.name,mp_cost=20,element=s.element,recast_id=id}
    assert(require('catalog').spells[id],id)
end
assert(#require('catalog').routes==212)
for i,n in ipairs({'Chain Affinity','Burst Affinity'}) do r.job_abilities[i]={id=i,en=n,recast_id=i} end
package.loaded.resources=r
_addon={}
local events,out,q,logs={},{},{},{}
local p={id=1,main_job='BLU',vitals={tp=1000,mp=100}}
local t={id=2,hpp=90,is_npc=true}
local set={611,648,512}
local rec={}
windower={register_event=function(n,fn) events[n]=fn end,
    send_command=function(x) table.insert(out,x) end,
    add_to_chat=function(_,x) table.insert(logs,x) end,
    ffxi={get_player=function() return p end,get_mob_by_target=function() return t end,
    get_mjob_data=function() return {spells=set} end,get_sjob_data=function() return {spells=set} end,
    get_abilities=function() return {weapon_skills={1},job_abilities={1,2}} end,
    get_spells=function() return {} end,get_ability_recasts=function() return rec end,
    get_spell_recasts=function() return {} end}}
coroutine.schedule=function(fn,d) q[d]=fn end
dofile('blumacros.lua')
local cmd=events['addon command']
local function step(d) local fn=q[d]; q[d]=nil; fn() end
local function start()
    out,q={},{}
    cmd('key','1')
    assert(out[1]=='input /ws "Savage Blade" <t>')
end
local function close()
    start(); step(2); step(2)
    assert(out[2]:find('ChainAffinity') and out[3]:find('Disseverment'))
end
local function hit(m)
    events.action{actor_id=1,category=4,param=611,targets={{id=2,actions={{add_effect_message=m}}}}}
end
cmd('combo')
assert(logs[#logs]:find('Distortion + Regurgitation',1,true))
close(); hit(292); step(1.5); step(2); step(6)
assert(out[4]:find('BurstAffinity') and out[5]:find('Regurgitation'))
close(); hit(0); step(6); assert(#out==3)
close(); hit(288); step(6); assert(#out==3)
close(); step(6); assert(#out==3)
rec[2]=10; close(); assert(not next(q)); rec={}
start(); t.id=3; step(2); assert(#out==1)
start(); cmd('cancel'); step(2); assert(#out==1)
set={648}; out={}; cmd('key','1'); assert(#out==0)
cmd('burst'); cmd('key','1'); step(2); assert(out[#out]:find('Regurgitation'))
p.main_job='WAR'; p.sub_job='BLU'; out={}; cmd('magic'); assert(out[1]:find('bind !1'))
cmd('key','1'); assert(out[#out]:find('Regurgitation'))
print('BLUMacros simulation passed')
