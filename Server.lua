if Config.USEESX then
    ESX = exports["es_extended"]:getSharedObject()
else
    QBCore = exports['qb-core']:GetCoreObject()
end

local discordWebhook = "WEBHOOK" -- Change this to your own Discord webhook URL

RegisterNetEvent('taxisCallTaxi:pay')
AddEventHandler('taxisCallTaxi:pay', function()
    local src = source
    local price = Config.Price
    local done = false

    if Config.USEESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        if xPlayer and xPlayer.getAccount(Config.PriceType).money >= price then
            xPlayer.removeAccountMoney(Config.PriceType, price)
            done = true
        end
    else
        local player = QBCore.Functions.GetPlayer(src)
        if player and player.Functions.RemoveMoney(Config.PriceType, price, "turo-call") then
            done = true
        end
    end

    if done and Config.DiscordLogs then
        local steam = GetPlayerName(src)
        local msg = ("Id: %s with name: %s paid $%s from their %s account for calling a Turo."):format(
            src, steam, Config.Price, Config.PriceType
        )
        SendDiscordLog(msg)
    end

    TriggerClientEvent('taxisCallTaxi:isok', src, done)
end)

function SendDiscordLog(message)
    if not discordWebhook or discordWebhook == "WEBHOOK" then return end

    local logData = {
        ["content"] = message
    }

    PerformHttpRequest(discordWebhook, function(err, text, headers) end, 'POST', json.encode(logData), { ['Content-Type'] = 'application/json' })
end
