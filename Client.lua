if Config.USEESX then
    ESX = exports["es_extended"]:getSharedObject()
else
    QBCore = exports['qb-core']:GetCoreObject()
end

commandCooldown = false 
commandCooldownTime = Config.CommandCooldownTime * 1000
vehicle = nil
driver = nil
driverBlip = nil
done = false
flag = false 

function CallTaxi() 
    if commandCooldown then
        if Config.USEESX then
            ESX.ShowNotification("Command is on cooldown. Please wait.")
        else
            QBCore.Functions.Notify("Command is on cooldown. Please wait.")
        end
        return
    end
    
    if not Config.CanCallInsideVehicle then
        if IsPedInAnyVehicle(PlayerPedId()) then
            if Config.USEESX then
                ESX.ShowNotification("You are inside a vehicle, please get out in order to call a Turo!")
            else
                QBCore.Functions.Notify("You are inside a vehicle, please get out in order to call a Turo!")
            end
            return
        end
    end

    if DoesEntityExist(vehicle) then
        if Config.USEESX then
            ESX.ShowNotification("Your Turo is already here/coming")
        else
            QBCore.Functions.Notify("Your Turo is already here/coming")
        end
        return
    end

    TriggerServerEvent("taxisCallTaxi:pay")
    RegisterNetEvent('taxisCallTaxi:isok')
    AddEventHandler('taxisCallTaxi:isok', function(payed)
        if not payed then
            if Config.USEESX then
                ESX.ShowNotification("You don't have enough money to pay the Turo. Money Needed: ".. Config.Price.. " from ".. Config.PriceType .. " account")
            else
                QBCore.Functions.Notify("You don't have enough money to pay the Turo. Money Needed: ".. Config.Price.. " from ".. Config.PriceType .. " account")
            end
            flag = true
        else 
            flag = false
        end
    end)

    Wait(1000)
    if flag then return end

    commandCooldown = true
    SetTimeout(commandCooldownTime, function()
        commandCooldown = false
    end)

    RequestModel(Config.CarSpawnName)
    while not HasModelLoaded(Config.CarSpawnName) do Wait(0) end

    if Config.USEESX then
        ESX.ShowNotification("You have successfully called a Turo!")
    else
        QBCore.Functions.Notify("You have successfully called a Turo!")
    end

    Wait(Config.WaitTime * 1000)

    local pCoords = GetEntityCoords(PlayerPedId())
    local found, spawnPos, heading = GetClosestVehicleNodeWithHeading(
        pCoords.x - math.random(-1, Config.MaxDistance),
        pCoords.y - math.random(-1, Config.MaxDistance),
        pCoords.z,
        12, 3.0, 0
    )

    vehicle = CreateVehicle(Config.CarSpawnName, spawnPos, heading, true, false)

    local Model = Config.NPCModel
    RequestModel(Model)
    while not HasModelLoaded(Model) do Wait(0) end

    driver = CreatePedInsideVehicle(vehicle, 26, Model, -1, true, false)

    SetBlockingOfNonTemporaryEvents(driver, true)
    SetEntityAsMissionEntity(driver, true, true)
    SetEntityInvincible(driver, true)

    SetVehicleOnGroundProperly(vehicle)
    SetVehicleEngineOn(vehicle, true, true, false)

    -- **CREATE DRIVER BLIP**
    driverBlip = AddBlipForEntity(vehicle)
    SetBlipSprite(driverBlip, 56) -- car icon
    SetBlipColour(driverBlip, 5) -- yellow
    SetBlipScale(driverBlip, 0.8)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Turo Driver")
    EndTextCommandSetBlipName(driverBlip)

    -- Drive to player
    TaskVehicleDriveToCoord(driver, vehicle, pCoords.x, pCoords.y, pCoords.z, 26.0, 0, Config.CarSpawnName, 411, 10.0)
    SetPedKeepTask(driver, true)

    if Config.USEESX then
        ESX.ShowNotification("Your Turo will be here in the next few seconds")
    else 
        QBCore.Functions.Notify("Your Turo will be here in the next few seconds")
    end

    -- Wait until close
    while #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(vehicle)) > 10.0 do
        Wait(500)
    end

    -- Remove blip when arrived
    if driverBlip then
        RemoveBlip(driverBlip)
        driverBlip = nil
    end

    -- Driver exits
    TaskLeaveVehicle(driver, vehicle, 1)
    SetPedKeepTask(driver, false)
    TaskWanderStandard(driver, 10.0, 10)

    Wait(6000)
    DeletePed(driver)
    driver = nil

    if Config.DeleteTaxi then
        while true do
            if GetVehiclePedIsIn(PlayerPedId(), false) == vehicle then
                while GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() do Wait(100) end
                Wait(Config.DeleteTaxiAfterTime * 1000)
                DeleteEntity(vehicle)
                break
            end
            Wait(100)
        end
    end
end

RegisterCommand(Config.CommandName, function()
    CallTaxi()
end)
