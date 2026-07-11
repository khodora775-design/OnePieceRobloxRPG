-- InputHandler.lua
-- Handles all player input and commands
-- Place in: StarterPlayer > StarterCharacterScripts

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Key bindings for abilities
local AbilityBindings = {
    [Enum.KeyCode.Q] = 1,  -- First ability
    [Enum.KeyCode.W] = 2,  -- Second ability
    [Enum.KeyCode.E] = 3,  -- Third ability
    [Enum.KeyCode.R] = 4,  -- Fourth ability
    [Enum.KeyCode.F] = 5,  -- Fifth ability
    [Enum.KeyCode.X] = 6   -- Sixth ability
}

-- Other key bindings
local OtherBindings = {
    [Enum.KeyCode.Space] = "Dash",
    [Enum.KeyCode.H] = "Heal",
    [Enum.KeyCode.I] = "ShowInventory",
    [Enum.KeyCode.M] = "ShowMap",
    [Enum.KeyCode.J] = "ShowQuests",
    [Enum.KeyCode.Escape] = "Menu"
}

local lastAbilityUse = {}
local inputCooldown = 0.5 -- 0.5 second cooldown between inputs

-- Get ability at index
local function GetAbilityAtIndex(index)
    if not _G.PlayerData or not _G.PlayerData[player.UserId] then
        return nil
    end
    
    local playerData = _G.PlayerData[player.UserId]
    local abilityIndex = 0
    
    for abilityName, _ in pairs(playerData.Abilities) do
        abilityIndex = abilityIndex + 1
        if abilityIndex == index then
            return abilityName
        end
    end
    
    return nil
end

-- Use ability
local function UseAbility(abilityName)
    if not _G.AbilitySystem or not _G.PlayerData then
        return false
    end
    
    local playerData = _G.PlayerData[player.UserId]
    if not playerData or not playerData.Abilities[abilityName] then
        print("[InputHandler] Ability not learned: " .. abilityName)
        return false
    end
    
    -- Check cooldown
    if lastAbilityUse[abilityName] and (tick() - lastAbilityUse[abilityName]) < inputCooldown then
        return false
    end
    
    local result = _G.AbilitySystem:UseAbility(player.UserId, abilityName)
    
    if result and result.Success then
        lastAbilityUse[abilityName] = tick()
        
        -- If in battle, attack enemy
        if playerData.CurrentBattle then
            local battleResult = _G.CombatSystem:PlayerAttackEnemy(player.UserId, abilityName)
            if battleResult then
                print("[Combat] Damage dealt: " .. math.floor(battleResult.PlayerHealth or 0))
            end
        end
        
        return true
    end
    
    return false
end

-- Handle input
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    local keyCode = input.KeyCode
    
    -- Check ability bindings
    if AbilityBindings[keyCode] then
        local abilityName = GetAbilityAtIndex(AbilityBindings[keyCode])
        if abilityName then
            UseAbility(abilityName)
        end
    end
    
    -- Check other bindings
    if OtherBindings[keyCode] then
        local command = OtherBindings[keyCode]
        
        if command == "Dash" then
            UseAbility("Dash")
        elseif command == "Heal" then
            UseAbility("Heal")
        elseif command == "ShowInventory" then
            print("[UI] Opening inventory...")
        elseif command == "ShowMap" then
            print("[UI] Opening map...")
        elseif command == "ShowQuests" then
            print("[UI] Opening quests...")
        elseif command == "Menu" then
            print("[UI] Opening menu...")
        end
    end
end)

print("[InputHandler] Input system loaded!")
print("[InputHandler] Key bindings: Q, W, E, R, F, X for abilities")
print("[InputHandler] Space: Dash | H: Heal | I: Inventory | M: Map | J: Quests")