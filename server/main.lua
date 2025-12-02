RegisterNetEvent("kanade-rent:trySpawn")
AddEventHandler("kanade-rent:trySpawn", function(vehicleName)
    local src = source

    local oxAvailable = exports.ox_inventory ~= nil
    local qbAvailable = exports["qb-banking"] ~= nil

    local moneyCount = 0

    if oxAvailable then
        moneyCount = exports.ox_inventory:GetItemCount(src, Config.moneyitemname)
    elseif qbAvailable then
        moneyCount = exports["qb-banking"]:GetAccountBalance("bank", src)
    else
        TriggerClientEvent("kanade-rent:failed", src, "No money system found!")
        return
    end

    local price = nil
    if vehicleName == Config.car1label then
        price = Config.car1price
    elseif vehicleName == Config.car2label then
        price = Config.car2price
    else
        TriggerClientEvent("kanade-rent:failed", src, "Vehicle not found!")
        return
    end

    if moneyCount < price then
        TriggerClientEvent("kanade-rent:failed", src, "You don't have enough money!")
        return
    end

    if oxAvailable then
        exports.ox_inventory:RemoveItem(src, Config.moneyitemname, price)
    elseif qbAvailable then
        exports["qb-banking"]:removeMoney("bank", price, "Vehicle Rent")
    end

    TriggerClientEvent("kanade-rent:spawnVehicle", src, vehicleName)

    TriggerClientEvent('ox_lib:notify', src, {
        title = Config.rentlabel,
        description = "You paid $"..price.." and received a "..vehicleName.."!",
        type = 'success'
    })
end)