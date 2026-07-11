-- AbilitySystem.lua
-- Manages all abilities, devil fruits, and power system

local Config = require(game.ServerScriptService:WaitForChild("config"))
local AbilitySystem = {}

-- Define all One Piece abilities
AbilitySystem.Abilities = {
    -- Basic Abilities
    Fireball = {
        Name = "Fireball",
        Type = "DevilFruit",
        Damage = 25,
        ManaCost = 30,
        Cooldown = 2,
        Description = "Throw a ball of fire",
        UnlockLevel = 1
    },
    IceBlock = {
        Name = "Ice Block",
        Type = "DevilFruit",
        Damage = 28,
        ManaCost = 32,
        Cooldown = 2.5,
        Description = "Create a block of ice",
        UnlockLevel = 5
    },
    Dash = {
        Name = "Dash",
        Type = "Physical",
        Damage = 0,
        ManaCost = 20,
        Cooldown = 1.5,
        Description = "Quick dash forward",
        UnlockLevel = 1
    },
    PowerStrike = {
        Name = "Power Strike",
        Type = "Physical",
        Damage = 40,
        ManaCost = 50,
        Cooldown = 3,
        Description = "A powerful melee attack",
        UnlockLevel = 3
    },
    Heal = {
        Name = "Heal",
        Type = "Support",
        Damage = 0,
        ManaCost = 40,
        Cooldown = 5,
        Description = "Restore your health",
        UnlockLevel = 1,
        HealAmount = 50
    },
    -- Haki Abilities
    ObservationHaki = {
        Name = "Observation Haki",
        Type = "Haki",
        Damage = 0,
        ManaCost = 25,
        Cooldown = 3,
        Description = "Sense enemy movements",
        UnlockLevel = 10
    },
    ArmamentHaki = {
        Name = "Armament Haki",
        Type = "Haki",
        Damage = 35,
        ManaCost = 40,
        Cooldown = 2,
        Description = "Harden your body and increase damage",
        UnlockLevel = 15
    },
    -- Legendary Abilities
    GomuGomuNoRocketman = {
        Name = "Gomu Gomu no Rocket Man",
        Type = "DevilFruit",
        Damage = 60,
        ManaCost = 80,
        Cooldown = 5,
        Description = "High-speed propulsion attack",
        UnlockLevel = 20
    },
    TatsuTatsuNoBarrier = {
        Name = "Tatsu Tatsu no Barrier",
        Type = "DevilFruit",
        Damage = 0,
        ManaCost = 50,
        Cooldown = 4,
        Description = "Create a protective barrier",
        UnlockLevel = 18
    }
}

-- Learn an ability
function AbilitySystem:LearnAbility(playerId, abilityName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local ability = self.Abilities[abilityName]
    if not ability then return false end
    
    if playerData.Level < ability.UnlockLevel then
        print("[AbilitySystem] Player level too low. Requires level " .. ability.UnlockLevel)
        return false
    end
    
    if playerData.Abilities[abilityName] then
        print("[AbilitySystem] " .. abilityName .. " already learned")
        return false
    end
    
    playerData.Abilities[abilityName] = {
        Name = abilityName,
        Level = 1,
        LastUsed = 0
    }
    
    print("[AbilitySystem] Player learned: " .. abilityName)
    return true
end

-- Upgrade an ability
function AbilitySystem:UpgradeAbility(playerId, abilityName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local playerAbility = playerData.Abilities[abilityName]
    if not playerAbility then return false end
    
    local cost = Config.Abilities.UpgradeCostPerLevel * playerAbility.Level
    
    if playerData.Money < cost then
        print("[AbilitySystem] Not enough money. Cost: " .. cost)
        return false
    end
    
    playerData.Money = playerData.Money - cost
    playerAbility.Level = playerAbility.Level + 1
    
    print("[AbilitySystem] " .. abilityName .. " upgraded to level " .. playerAbility.Level)
    return true
end

-- Use an ability
function AbilitySystem:UseAbility(playerId, abilityName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local ability = self.Abilities[abilityName]
    local playerAbility = playerData.Abilities[abilityName]
    
    if not ability or not playerAbility then return false end
    
    -- Check cooldown
    if tick() - playerAbility.LastUsed < ability.Cooldown then
        print("[AbilitySystem] Ability on cooldown")
        return false
    end
    
    -- Check mana
    if playerData.Mana < ability.ManaCost then
        print("[AbilitySystem] Not enough mana")
        return false
    end
    
    -- Use ability
    playerData.Mana = playerData.Mana - ability.ManaCost
    playerAbility.LastUsed = tick()
    
    -- Calculate actual damage with player stats
    local actualDamage = ability.Damage + (playerData.Stats.Strength * 0.5) * (playerAbility.Level * 0.1)
    
    print("[AbilitySystem] " .. playerData.Name .. " used " .. abilityName .. " for " .. actualDamage .. " damage")
    
    return {
        Success = true,
        Damage = actualDamage,
        ManaUsed = ability.ManaCost,
        Type = ability.Type
    }
end

-- Get ability info
function AbilitySystem:GetAbilityInfo(abilityName)
    return self.Abilities[abilityName]
end

-- List all player abilities
function AbilitySystem:ListPlayerAbilities(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    local abilities = {}
    for name, data in pairs(playerData.Abilities) do
        table.insert(abilities, {
            Name = name,
            Level = data.Level,
            Info = self.Abilities[name]
        })
    end
    
    return abilities
end

_G.AbilitySystem = AbilitySystem
return AbilitySystem