local PoweredDescriptor = LuaUserData.RegisterType("Barotrauma.Items.Components.Powered")
LuaUserData.MakeFieldAccessible(PoweredDescriptor, "powerIn")

Hook.Patch("VariablePowerLoadComponent", "Barotrauma.Items.Components.Powered", "GetCurrentPowerConsumption",
function(instance, ptable)
    local item = instance.Item

    if item.Prefab.Identifier.Value ~= "variablepowerloadcomponent" then return end

    -- print('found variablepowerload')

    local connection = ptable["connection"]
    -- print('connection ~= instance.powerIn', connection ~= instance.powerIn and 'true' or 'false')
    -- print('instance.IsActive', instance.IsActive and 'true' or 'false')

    if connection.Name ~= 'power_in' or not instance.IsActive then
        -- print('returning 0')
        ptable.PreventExecution = true
        return 0
    end

    local mem = item.GetComponentString("MemoryComponent")
    local drawValue = tonumber(mem.Value)    
    -- print('drawvalue', drawValue)
    if drawValue then
        -- print('returning drawvalue')
        ptable.PreventExecution = true
        return drawValue
    end
end, Hook.HookMethodType.Before)
