--[[
    Pigeon Keep Hats: client.

    GTA knocks hats, helmets and glasses off a character when they're punched or pushed.
    SetPedCanLosePropsOnDamage(ped, false, 0) stops that for the ped it's set on, so it's set on the
    player's own character. Every player runs the resource, so nobody's hat comes off in a fight.
]]

local RESOURCE = GetCurrentResourceName()

local function apply(keep)
    SetPedCanLosePropsOnDamage(PlayerPedId(), not keep, 0)
end

CreateThread(function()
    while true do
        apply(true)
        Wait(math.floor((Config.ReapplySeconds or 1.0) * 1000))
    end
end)

-- A new character after respawning: apply straight away rather than waiting for the next pass.
AddEventHandler('playerSpawned', function()
    apply(true)
end)

-- Let props fall off again when the resource stops.
AddEventHandler('onResourceStop', function(resource)
    if resource == RESOURCE then apply(false) end
end)
