Config = {}

Config.USEESX = false -- If false, then it will use qbcore framework instead of esx framework!

Config.CarSpawnName = `superd` --Select the spawn name of the car that spawns when you call a Turo
Config.NPCModel = `a_m_y_stlat_01` -- Driver ped model: https://docs.fivem.net/docs/game-references/ped-models/
Config.MaxDistance = 200 --The Turo is spawned in random distance from the user. Range: 1-200. Higher = farther away.
Config.WaitTime = 2 --Seconds to wait before the Turo spawns and starts driving to the user. Set to 0 for instant.
Config.CanCallInsideVehicle = false -- If true, player can call Turo while inside a vehicle. Recommended: false.
Config.CommandName = "turo" -- The name of the command
Config.CommandCooldownTime = 5 -- Cooldown in seconds between uses. Set to 0 to disable.
Config.DeleteTaxi = false -- If true, the Turo is deleted after the user exits. Recommended: true.
Config.DeleteTaxiAfterTime = 10 -- Seconds before the Turo is deleted after the user exits.
Config.Price = 1000 -- Cost to call a Turo. Set to 0 for free.
Config.PriceType = 'bank' -- Payment account: 'money' | 'bank' | 'black_money'
Config.DiscordLogs = true -- Send a log to the Discord webhook every time a Turo is called (webhook is set in server/Server.lua).
