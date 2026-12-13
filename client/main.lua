--[[
    KD-Tackle · Koma Development
    Key press → pick the player in front of you → the server decides.
    No loop runs at all; everything happens on the key press.
]]

local busy = false

local function notify(msg, kind)
    local ox = Config.Notify == 'ox' or (Config.Notify == 'auto' and GetResourceState('ox_lib') == 'started')
    if ox then return TriggerEvent('ox_lib:notify', { description = msg, type = kind or 'inform' }) end
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, false)
end

RegisterNetEvent('kd_tackle:notify', function(key, kind) notify(L(key), kind) end)

local function loadDict(dict)
    RequestAnimDict(dict)
    local limit = GetGameTimer() + 2000
    while not HasAnimDictLoaded(dict) do
        if GetGameTimer() > limit then return false end
        Wait(0)
    end
    return true
end

-- Closest player in a cone in front of you
local function targetInFront(ped)
    local pos = GetEntityCoords(ped)
    local fwd = GetEntityForwardVector(ped)
    local best, bestDist
    for _, player in ipairs(GetActivePlayers()) do
        if player ~= PlayerId() then
            local other = GetPlayerPed(player)
            local d = GetEntityCoords(other) - pos
            local dist = #d
            if dist <= Config.Range and dist > 0.1 and math.abs(d.z) < 1.5
                and (d.x * fwd.x + d.y * fwd.y) / dist > 0.5
                and not IsPedInAnyVehicle(other, false)
                and (not bestDist or dist < bestDist) then
                best, bestDist = player, dist
            end
        end
    end
    return best
end

local function canTackle(ped)
    if busy or IsPedInAnyVehicle(ped, false) or IsPedRagdoll(ped) or IsPedFalling(ped)
        or IsPedSwimming(ped) or IsEntityDead(ped) or IsPedCuffed(ped) then
        return false
    end
    if Config.MustSprint and not IsPedSprinting(ped) then return false end
    return true
end

RegisterCommand('+kd_tackle', function()
    local ped = PlayerPedId()
    if not canTackle(ped) then return end
    local target = targetInFront(ped)
    if not target then return end
    busy = true
    TriggerServerEvent('kd_tackle:try', GetPlayerServerId(target))
    SetTimeout(1500, function() busy = false end)
end, false)
RegisterCommand('-kd_tackle', function() end, false)
RegisterKeyMapping('+kd_tackle', L('key_label'), 'keyboard', Config.Key)

-- I tackle someone (hit) or fall on my own (miss)
RegisterNetEvent('kd_tackle:tackler', function(hit)
    local ped = PlayerPedId()
    if hit and loadDict(Config.Anim.dict) then
        TaskPlayAnim(ped, Config.Anim.dict, Config.Anim.tackler, 8.0, -8.0, 3000, 0, 0.0, false, false, false)
        RemoveAnimDict(Config.Anim.dict)
        Wait(1200)
    else
        notify(L('missed'), 'error')
    end
    SetPedToRagdoll(ped, Config.TackerDown, Config.TackerDown, 0, false, false, false)
end)

-- I get tackled
RegisterNetEvent('kd_tackle:target', function(from)
    local ped = PlayerPedId()
    local player = GetPlayerFromServerId(from)
    local tackler = player ~= -1 and GetPlayerPed(player) or 0
    if tackler ~= 0 and loadDict(Config.Anim.dict) then
        AttachEntityToEntity(ped, tackler, 11816, 0.25, 0.5, 0.0, 0.5, 0.5, 180.0, false, false, false, false, 2, false)
        TaskPlayAnim(ped, Config.Anim.dict, Config.Anim.target, 8.0, -8.0, 3000, 0, 0.0, false, false, false)
        RemoveAnimDict(Config.Anim.dict)
        Wait(1000)
        DetachEntity(ped, true, false)
    end
    SetPedToRagdoll(ped, Config.TargetDown, Config.TargetDown, 0, false, false, false)
end)
