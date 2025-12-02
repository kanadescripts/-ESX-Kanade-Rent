lib.registerContext({
    id = "vehiclerent_menu",
    title = configRent.title,
    options = {
        {
            title = configRent.car1label,
            description = configRent.car1pricelabel,
            onSelect = function()
                TriggerServerEvent("kanade-rent:trySpawn", configRent.car1name)
            end
        },
        {
            title = configRent.car2label,
            description = configRent.car2pricelabel,
            onSelect = function()
                TriggerServerEvent("kanade-rent:trySpawn", configRent.car2name)
            end
        },
    }
})

RegisterNetEvent("kanade-rent:spawnVehicle")
AddEventHandler("kanade-rent:spawnVehicle", function(modelName)
    spawnVehicle(modelName) 
end)

    RegisterNetEvent("kanade-rent:failed")
    AddEventHandler("kanade-rent:failed", function(msg)
    lib.notify({
        title = configRent.title,
        description = msg,
        type = "error" 
    })
end)


local x, y, z = configNPC.coords.x, configNPC.coords.y, configNPC.coords.z
local blip = AddBlipForCoord(x, y, z)

SetBlipSprite(blip, configBlip.sprite)
SetBlipDisplay(blip, 4)
SetBlipScale(blip, configBlip.scale)
SetBlipColour(blip, configBlip.colour)
SetBlipAsShortRange(blip, configBlip.shortrange)

BeginTextCommandSetBlipName("STRING")
AddTextComponentString(configBlip.label)
EndTextCommandSetBlipName(blip)


CreateThread(function()
    local model = GetHashKey(configNPC.model)
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1000) end

    local x, y, z, h = configNPC.coords.x, configNPC.coords.y, configNPC.coords.z, configNPC.coords.w
    local npc = CreatePed(4, model, x, y, z, h, false, true)
    Wait(440)

    Citizen.InvokeNative(0x58A850EAEE20FAA3, npc)
    FreezeEntityPosition(npc, true)
    SetEntityInvincible(npc, true)
    SetBlockingOfNonTemporaryEvents(npc, true)

    while true do
        Wait(0)
        local ped = PlayerPedId()
        local dist = #(GetEntityCoords(ped) - vector3(x, y, z))

        if dist < 3.0 then
            lib.showTextUI(configNPC.uitext)
            if IsControlJustPressed(0, 38) then
                lib.notify({
                    title = configNPC.title,
                    description = configNPC.opentext,
                    type = 'info'
                })
                lib.showContext("vehiclerent_menu")
            end
        else
            lib.hideTextUI()
        end
    end
end)


function spawnVehicle(modelName)
    local model = GetHashKey(modelName)

    RequestModel(model)

    while not HasModelLoaded(model) do
        Wait(50)
    end

    local playerPed = PlayerPedId()
    local pos = configRent.spawnpos

    local vehicle = CreateVehicle(model, pos.x, pos.y, pos.z, GetEntityHeading(playerPed), true, false)

    SetPedIntoVehicle(playerPed, vehicle, -1)

    SetEntityAsMissionEntity(vehicle, true, true)

    SetModelAsNoLongerNeeded(model)

end