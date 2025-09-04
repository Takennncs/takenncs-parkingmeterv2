exports['qb-target']:AddTargetModel(Config.ParkingMeters, {
    options = {
        {
            type = "client",
            event = "takenncs-parkingmeterv2:client:payParking",
            icon = Config.TargetSettings.PayOption.icon,
            label = string.format(Config.TargetSettings.PayOption.label, Config.PaymentAmount),
        },
        { 	
            type = "client",
            event = "takenncs-parkingmeterv2:client:checkParking",
            icon = Config.TargetSettings.CheckOption.icon,
            label = Config.TargetSettings.CheckOption.label,
            job = Config.TargetSettings.CheckOption.job,
        },
    },
    distance = Config.TargetSettings.Distance,
})