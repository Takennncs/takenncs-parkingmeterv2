Config = {}

Config.PaymentAmount = 40
Config.Cooldown = 10

Config.ParkingMeters = {
    "prop_parknmeter_01",
    "prop_parknmeter_02"
}

Config.Messages = {
    PaidSuccess = "Sa maksid parkimistasu!",
    PaidExpired = "Parkimise tasu aegunud!",
    NotEnoughCash = "Sul ei ole piisavalt raha!",
    AlreadyPaid = "Parkimise eest on tasutud!",
    NotPaid = "Parkimis koha eest ei ole tasutud!",
    Canceled = "Tühistatud!"
}

Config.TargetSettings = {
    Distance = 2.5,
    PayOption = {
        icon = "fas fa-coins",
        label = "Soeta parkimiskoht", -- label = "Soeta parkimiskoht ( %s$ )", Summat labeli tahad siis pane see.
    },
    CheckOption = {
        icon = "fas fa-check-circle",
        label = "Kontrolli makset",
        job = "police"
    }
}

Config.Animation = {
    Emote = "atm" 
}