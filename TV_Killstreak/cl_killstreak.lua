local currentKillStreak = 0

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(500)
        
        if IsEntityDead(PlayerPedId()) then
            if currentKillStreak > 0 then
                currentKillStreak = 0
                SendNUIMessage({
                    type = "updateStreak",
                    streak = currentKillStreak
                })
            end
        end
    end
end)

AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local victim = args[1]
        local attacker = args[2]
        local isDead = args[4]

        if attacker == PlayerPedId() and isDead == 1 and victim ~= PlayerPedId() then
            if IsPedAPlayer(victim) then
                currentKillStreak = currentKillStreak + 1
                SendNUIMessage({
                    type = "updateStreak",
                    streak = currentKillStreak
                })
            end
        end
    end
end)