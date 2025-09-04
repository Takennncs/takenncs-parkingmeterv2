QBCore = exports['qb-core']:GetCoreObject()

local function openParkingMeterUI(pos, isPolice)
    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'openUI',
        amount = Config.PaymentAmount,
        isPolice = isPolice
    })
end

RegisterNetEvent('takenncs-parkingmeterv2:client:payParking', function()
    local pos = GetEntityCoords(PlayerPedId())
    local Player = QBCore.Functions.GetPlayerData()
    local isPolice = Player.job.name == 'police'
    openParkingMeterUI(pos, isPolice)
end)

RegisterNetEvent('takenncs-parkingmeterv2:client:checkParking', function()
    local pos = GetEntityCoords(PlayerPedId())
    local Player = QBCore.Functions.GetPlayerData()
    local isPolice = Player.job.name == 'police'
    if isPolice then
        openParkingMeterUI(pos, isPolice)
    else
        QBCore.Functions.Notify('Makse kontrollimiseks peate olema politseinik!', 'error', 5000)
    end
end)

RegisterNUICallback('payParking', function(data, cb)
    local pos = GetEntityCoords(PlayerPedId())
    QBCore.Functions.TriggerCallback('takenncs-parkingmeterv2:server:checkParking', function(isPaid)
        if isPaid then
            SendNUIMessage({
                type = 'updateStatus',
                message = Config.Messages.AlreadyPaid,
                success = false
            })
        else
            TriggerServerEvent('takenncs-parkingmeterv2:server:payParking', pos)
        end
    end, pos)
    cb('ok')
end)

RegisterNUICallback('checkParking', function(data, cb)
    local pos = GetEntityCoords(PlayerPedId())
    QBCore.Functions.TriggerCallback('takenncs-parkingmeterv2:server:checkParking', function(isPaid)
        SendNUIMessage({
            type = 'updateStatus',
            message = isPaid and Config.Messages.AlreadyPaid or Config.Messages.NotPaid,
            success = isPaid
        })
    end, pos)
    cb('ok')
end)

RegisterNUICallback('closeUI', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'closeUI'
    })
    cb('ok')
end)

RegisterNetEvent('QBCore:Notify', function(message, type, duration)
    SendNUIMessage({
        type = 'updateStatus',
        message = message,
        success = type == 'success'
    })
end)
