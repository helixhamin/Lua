_addon.name='BLUMacros'
_addon.author='Codex'
_addon.version='1.0'
_addon.commands={'blumacros'}
local res=require('resources')
local data=require('catalog')
local f=windower.ffxi
local send=windower.send_command
local function log(s) windower.add_to_chat(207,'BLU | '..s) end
local results={'Light','Darkness','Gravitation','Fragmentation','Distortion','Fusion',
 'Compression','Liquefaction','Induration','Reverberation','Transfixion','Scission','Detonation','Impaction'}
local elements={'Fire','Ice','Wind','Earth','Lightning','Water','Light','Dark'}
local matches={'0246','1357','37','24','15','06','7','0','1','5','6','3','2','4'}
local special={'Thunderbolt','Harden Shell','Absolute Terror','Gates of Hades','Tourbillion',
 'Pyric Bulwark','Bilgestorm','Bloodrake','Droning Whirlwind','Carcharian Verve','Blistering Roar',
 'Uproot','Crashing Thunder','Polar Roar','Mighty Guard','Cruel Joke','Cesspool','Tearing Gust'}
local ids,ja={},{}
for id,s in pairs(res.spells) do if s.en and s.type=='BlueMagic' then ids[s.en]=id end end
for id,a in pairs(res.job_abilities) do if a.en then ja[a.en]=a end end
local function contains(list,value)
    for _,v in pairs(list or {}) do if v==value then return true end end
end
local function ready(name)
    local a=ja[name]
    return a and contains(f.get_abilities().job_abilities,a.id)
        and (f.get_ability_recasts()[a.recast_id] or 0)==0
end
local function unlocked(p)
    for _,id in pairs(p.buffs or {}) do
        local b=res.buffs[id]
        if b and (b.en:lower()=='unbridled learning' or b.en:lower()=='unbridled wisdom') then return true end
    end
end
local function state()
    local p=f.get_player()
    if not p then return end
    local mod,d
    if p.main_job=='BLU' then mod='^'; d=f.get_mjob_data()
    elseif p.sub_job=='BLU' then mod='!'; d=f.get_sjob_data() end
    if not d or not d.spells then return end
    local set,ws={},{}
    for _,id in pairs(d.spells) do if data.spells[id] and res.spells[id] then set[id]=true end end
    for _,id in pairs(f.get_abilities().weapon_skills or {}) do
        if res.weapon_skills[id] then ws[res.weapon_skills[id].en]=true end
    end
    return {p=p,mod=mod,set=set,ws=ws,known=f.get_spells(),ul=unlocked(p)}
end
local function available(s,id)
    return s.set[id] or (not data.spells[id] and s.ul and s.known[id])
end
local function cast(id)
    local d=data.spells[id]
    local a=res.spells[id]
    local target=d and d[2] or (a.targets.Self and '<me>' or '<t>')
    send('input /ma "'..a.en..'" '..target)
end
local function compatible(id,result)
    for i,r in ipairs(results) do
        if result==r then return matches[i]:find(tostring(res.spells[id].element),1,true) end
    end
end
local function label(id)
    local d=data.spells[id]
    return res.spells[id].en..(d and d[4] and ' [AoE]' or '')
end
local function choices(s,mode)
    local list,nukes={},{}
    local function add(id,text,route,mb)
        list[#list+1]={id=id,text=text,route=route,mb=mb}
    end
    for id=513,728 do
        local d=data.spells[id]
        if s.set[id] then
            if d[1]==mode then add(id,label(id)) end
            if d[3] then
                nukes[#nukes+1]=id
                if mode=='burst' then add(id,elements[res.spells[id].element+1]..' '..label(id),nil,id) end
            end
        end
    end
    if mode=='ul' and s.mod=='^' then
        for _,name in ipairs(special) do
            local id=ids[name]
            if id and s.known[id] then add(id,name) end
        end
    elseif mode=='chain' or mode=='combo' then
        for _,r in ipairs(data.routes) do
            local id=ids[r[3]] or r[3]
            if s.ws[r[2]] and available(s,id) and (mode=='chain' or id~=665) then
                local text=r[2]..' > '..label(id)..' = '..r[1]
                local before=#list
                if mode=='combo' then
                    for _,n in ipairs(nukes) do
                        if compatible(n,r[1]) then add(id,text..' + '..label(n),r,n) end
                    end
                end
                if before==#list then add(id,text,r) end
            end
        end
    end
    return list
end

-- Only one explicitly started sequence may own delayed actions.
local active
local function stop(msg)
    active=nil
    if msg then log(msg) end
end
local function later(run,delay,fn)
    coroutine.schedule(function()
        if active~=run then return end
        local s,t=state(),f.get_mob_by_target('t')
        if not s or s.p.vitals.hp==0 or s.p.id~=run.player or not t or t.id~=run.target or t.hpp==0 then
            return stop('Target or player changed. Stopped.')
        end
        fn(s)
    end,delay)
end
local function usable(s,id)
    local a=res.spells[id]
    return available(s,id) and s.p.vitals.mp>=a.mp_cost and (f.get_spell_recasts()[a.recast_id] or 0)==0
end
local function burst(run,s)
    if not usable(s,run.mb) or not ready('Burst Affinity') then return stop('Burst unavailable.') end
    send('exec Abilities/BLU/BurstAffinity.txt')
    later(run,2,function(now)
        if usable(now,run.mb) then cast(run.mb) else log('Burst spell unavailable.') end
        stop()
    end)
end
local function play(s,item)
    if active then return log('Sequence in progress. //blumacros cancel') end
    if not available(s,item.id) then return log('Spell unavailable. Check your set or Unbridled status.') end
    if not item.route and not item.mb then return cast(item.id) end
    local t=f.get_mob_by_target('t')
    if not t or t.hpp==0 or not t.is_npc then return log('Select a live enemy.') end
    local run={player=s.p.id,target=t.id,mb=item.mb,id=item.id}
    active=run
    local r=item.route
    if not r then return burst(run,s) end
    if not s.ws[r[2]] or s.p.vitals.tp<1000 or not ready('Chain Affinity') or not usable(s,item.id) then
        return stop('Check weapon skill, TP, Chain Affinity, MP and recast.')
    end
    if run.mb and (not ready('Burst Affinity') or not usable(s,run.mb)
        or s.p.vitals.mp<res.spells[item.id].mp_cost+res.spells[run.mb].mp_cost) then
        run.mb=nil
        log('Burst unavailable. Physical chain only.')
    end
    send('input /ws "'..r[2]..'" <t>')
    later(run,2,function(now)
        if not usable(now,item.id) or not ready('Chain Affinity') then return stop('Closer unavailable.') end
        send('exec Abilities/BLU/ChainAffinity.txt')
        later(run,r[4],function(current)
            if not usable(current,item.id) then return stop('Closer unavailable.') end
            run.waiting=true
            cast(item.id)
            if not run.mb then return stop() end
            coroutine.schedule(function()
                if active==run and run.waiting then stop('No confirmed chain. Burst skipped.') end
            end,6)
        end)
    end)
end
windower.register_event('action',function(a)
    local run=active
    if not run or not run.waiting or a.actor_id~=run.player or a.category~=4 or a.param~=run.id then return end
    for _,t in ipairs(a.targets) do
        if t.id==run.target then
            for _,hit in ipairs(t.actions) do
                local m=hit.add_effect_message or 0
                local result=results[m>=385 and m-384 or m-287]
                if result and compatible(run.mb,result) then
                    run.waiting=false
                    return later(run,1.5,function(s) burst(run,s) end)
                end
            end
        end
    end
    stop('No matching skillchain. Burst skipped.')
end)
local page
local function show()
    log(page.mode..' '..page.num..'/'..math.ceil(#page.list/10)..'  [backtick cycles]')
    for i=1,10 do
        local v=page.list[(page.num-1)*10+i]
        if v then log((i%10)..'  '..v.text) end
    end
end
windower.register_event('addon command',function(cmd,key)
    if cmd=='cancel' then return stop('Cancelled.') end
    local s=state()
    if not s then return log('Requires BLU main or sub.') end
    if cmd=='key' then
        if not page or page.mod~=s.mod then return end
        if key=='help' then return show() end
        if key=='next' then page.num=page.num%math.ceil(#page.list/10)+1; return show() end
        local item=page.list[(page.num-1)*10+(tonumber(key) or 0)]
        if item then play(s,item) end
        return
    end
    local list=choices(s,cmd)
    if #list==0 then return log('No choices. Pages: physical magic support enfeeble ul chain combo burst') end
    page={mod=s.mod,mode=cmd,num=1,list=list}
    local function bind(k,v) send('bind '..s.mod..k..' blumacros key '..v) end
    for i=1,10 do bind(i%10,i) end
    bind('-','help')
    bind(string.char(96),'next')
    show()
end)
windower.register_event('zone change',function() active=nil; page=nil end)
windower.register_event('logout',function() active=nil; page=nil end)
