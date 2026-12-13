--[[
    KD-Tackle · Koma Development
    Checks distance, cooldown, vehicles and (optionally) job, rolls the miss
    chance and tells both players what happens.
]]

local last = {}
local useJobs = next(Config.Jobs) ~= nil

local function jobOf(src)
    if GetResourceState('es_extended') == 'started' then
        local x = exports.es_extended:getSharedObject().GetPlayerFromId(src)
        return x and x.job and x.job.name
    end
    local p
    if GetResourceState('qbx_core') == 'started' then p = exports.qbx_core:GetPlayer(src)
    elseif GetResourceState('qb-core') == 'started' then p = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src) end
    return p and p.PlayerData and p.PlayerData.job and p.PlayerData.job.name
end

RegisterNetEvent('kd_tackle:try', function(target)
    local src = source
    if type(target) ~= 'number' or target == src or not GetPlayerName(target) then return end

    local now = os.time()
    if last[src] and now - last[src] < Config.Cooldown then
        return TriggerClientEvent('kd_tackle:notify', src, 'cooldown', 'error')
    end
    if useJobs and not Config.Jobs[jobOf(src) or ''] then
        return TriggerClientEvent('kd_tackle:notify', src, 'not_allowed', 'error')
    end

    local a, b = GetPlayerPed(src), GetPlayerPed(target)
    if a ~= 0 and b ~= 0 then
        if #(GetEntityCoords(a) - GetEntityCoords(b)) > Config.Range + 2.0 then return end
        if GetVehiclePedIsIn(a, false) ~= 0 or GetVehiclePedIsIn(b, false) ~= 0 then return end
    end
    last[src] = now

    if math.random() < Config.MissChance then
        return TriggerClientEvent('kd_tackle:tackler', src, false)
    end
    TriggerClientEvent('kd_tackle:tackler', src, true)
    TriggerClientEvent('kd_tackle:target', target, src)
end)

AddEventHandler('playerDropped', function() last[source] = nil end)
