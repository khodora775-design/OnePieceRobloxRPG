-- AdminTool.lua
-- Admin tool for testing and development
-- Place in: ServerScriptService

local AdminTool = {}
local ADMIN_USER_IDS = {} -- Add your user ID here to be admin

-- Check if player is admin
local function IsAdmin(userId)
    return true -- For testing, allow all players to use admin commands
end

-- Command: Unlock all fruits
function AdminTool:UnlockAllFruits(playerId)
    if not IsAdmin(playerId) then
        print("[AdminTool] Access denied")
        return false
    end
    
    if _G.DevilFruitSystem then
        for _, fruit in pairs(_G.DevilFruitSystem.LogiaFruits) do
            _G.DevilFruitSystem:EatFruit(playerId, fruit.Name)
        end
        for _, fruit in pairs(_G.DevilFruitSystem.ParameciaFruits) do
            _G.DevilFruitSystem:EatFruit(playerId, fruit.Name)
        end
        for _, fruit in pairs(_G.DevilFruitSystem.ZoanFruits) do
            _G.DevilFruitSystem:EatFruit(playerId, fruit.Name)
        end
    end
    
    print("[AdminTool] All fruits unlocked for player " .. playerId)
    return true
end

-- Command: Unlock all weapons
function AdminTool:UnlockAllWeapons(playerId)
    if not IsAdmin(playerId) then return false end
    
    if _G.WeaponSystem then
        for weaponName, _ in pairs(_G.WeaponSystem.Weapons) do
            _G.WeaponSystem:EquipWeapon(playerId, weaponName)
        end
    end
    
    print("[AdminTool] All weapons unlocked for player " .. playerId)
    return true
end

-- Command: Unlock all fighting styles
function AdminTool:UnlockAllStyles(playerId)
    if not IsAdmin(playerId) then return false end
    
    if _G.FightingStyleSystem then
        for styleName, _ in pairs(_G.FightingStyleSystem.FightingStyles) do
            _G.FightingStyleSystem:UnlockStyle(playerId, styleName)
        end
    end
    
    print("[AdminTool] All fighting styles unlocked for player " .. playerId)
    return true
end

-- Command: Give all abilities
function AdminTool:GiveAllAbilities(playerId)
    if not IsAdmin(playerId) then return false end
    
    if _G.AbilitySystem then
        for abilityName, _ in pairs(_G.AbilitySystem.Abilities) do
            _G.AbilitySystem:LearnAbility(playerId, abilityName)
        end
    end
    
    print("[AdminTool] All abilities given to player " .. playerId)
    return true
end

-- Command: Set player level
function AdminTool:SetLevel(playerId, level)
    if not IsAdmin(playerId) then return false end
    
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    playerData.Level = level
    playerData.MaxHealth = 100 + (level * 20)
    playerData.Health = playerData.MaxHealth
    playerData.MaxMana = 50 + (level * 10)
    playerData.Mana = playerData.MaxMana
    
    print("[AdminTool] Player " .. playerId .. " set to level " .. level)
    return true
end

-- Command: Give money
function AdminTool:GiveMoney(playerId, amount)
    if not IsAdmin(playerId) then return false end
    
    if _G.EconomySystem then
        _G.EconomySystem:AddMoney(playerId, amount, "Admin Give")
    end
    
    return true
end

-- Command: God mode
function AdminTool:ToggleGodMode(playerId)
    if not IsAdmin(playerId) then return false end
    
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    playerData.GodMode = not playerData.GodMode
    print("[AdminTool] God mode " .. (playerData.GodMode and "enabled" or "disabled") .. " for player " .. playerId)
    
    return true
end

-- Command: Unlock everything
function AdminTool:UnlockEverything(playerId)
    if not IsAdmin(playerId) then return false end
    
    self:SetLevel(playerId, 100)
    self:GiveMoney(playerId, 1000000)
    self:UnlockAllFruits(playerId)
    self:UnlockAllWeapons(playerId)
    self:UnlockAllStyles(playerId)
    self:GiveAllAbilities(playerId)
    
    print("[AdminTool] EVERYTHING unlocked for player " .. playerId)
    return true
end

-- Command: Start boss battle
function AdminTool:StartBossBattle(playerId, bossName, level)
    if not IsAdmin(playerId) then return false end
    
    if _G.CombatSystem then
        _G.CombatSystem:StartEnemyBattle(playerId, bossName, level)
    end
    
    print("[AdminTool] Boss battle started: " .. bossName)
    return true
end

-- Command: Teleport to island
function AdminTool:TeleportToIsland(playerId, islandName)
    if not IsAdmin(playerId) then return false end
    
    if _G.IslandManager then
        _G.IslandManager:TravelToIsland(playerId, islandName)
    end
    
    print("[AdminTool] Player teleported to " .. islandName)
    return true
end

-- Command: Print admin menu
function AdminTool:PrintMenu()
    print("\n" .. string.rep("=", 60))
    print("ADMIN TOOL COMMANDS")
    print(string.rep("=", 60))
    print("\n_G.AdminTool Commands:")
    print("  :UnlockAllFruits(userId)")
    print("  :UnlockAllWeapons(userId)")
    print("  :UnlockAllStyles(userId)")
    print("  :GiveAllAbilities(userId)")
    print("  :SetLevel(userId, level)")
    print("  :GiveMoney(userId, amount)")
    print("  :ToggleGodMode(userId)")
    print("  :UnlockEverything(userId)")
    print("  :StartBossBattle(userId, bossName, level)")
    print("  :TeleportToIsland(userId, islandName)")
    print("\nExample: _G.AdminTool:UnlockEverything(123456)")
    print("\n" .. string.rep("=", 60) .. "\n")
end

_G.AdminTool = AdminTool
print("[AdminTool] Admin tool loaded")
AdminTool:PrintMenu()

return AdminTool