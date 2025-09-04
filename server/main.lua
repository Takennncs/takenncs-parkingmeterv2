QBCore = exports['qb-core']:GetCoreObject()

local paid = {}

RegisterNetEvent('takenncs-parkingmeterv2:server:payParking', function(pos)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if Player.Functions.RemoveMoney("cash", Config.PaymentAmount) then
        local id = #paid+1
        paid[id] = {
            coords = pos,
        }
        TriggerClientEvent("QBCore:Notify", src, Config.Messages.PaidSuccess, "success", 5000)
        Wait(Config.Cooldown * 60000)
        paid[id] = nil
        TriggerClientEvent("QBCore:Notify", src, Config.Messages.PaidExpired, "error", 5000)
    else
        TriggerClientEvent("QBCore:Notify", src, Config.Messages.NotEnoughCash, "error", 5000)
    end
end)

QBCore.Functions.CreateCallback('takenncs-parkingmeterv2:server:checkParking', function(source, cb, pos)
    for k, v in pairs(paid) do
        if #(pos - v.coords) <= 3 then
            cb(true)
        end
    end
    cb(false)
end)