-- FightingStyleSystem.lua
-- Complete fighting style system with 8+ unique styles

local FightingStyleSystem = {}

FightingStyleSystem.FightingStyles = {
    Swordsman = {
        Name = "Swordsman",
        Description = "Master of swords and blades",
        UnlockLevel = 1,
        Cost = 0,
        Bonuses = {Strength = 10, Speed = 5},
        Abilities = {"PowerStrike", "DoubleSlash", "SwordWave"}
    },
    Boxer = {
        Name = "Boxer",
        Description = "Powerful hand-to-hand combat",
        UnlockLevel = 3,
        Cost = 500,
        Bonuses = {Strength = 15, Defense = 3},
        Abilities = {"PowerPunch", "RapidJab", "CombinationAttack"}
    },
    Monk = {
        Name = "Monk",
        Description = "Ancient martial arts master",
        UnlockLevel = 5,
        Cost = 1500,
        Bonuses = {Speed = 10, Strength = 8},
        Abilities = {"InnerPower", "SwiftStrike", "DisarmAttack"}
    },
    Sniper = {
        Name = "Sniper",
        Description = "Precision ranged combat",
        UnlockLevel = 7,
        Cost = 2000,
        Bonuses = {Intelligence = 10, Speed = 5},
        Abilities = {"PrecisionShot", "HeadShot", "AreaShot"}
    },
    Mage = {
        Name = "Mage",
        Description = "Master of magical attacks",
        UnlockLevel = 4,
        Cost = 1000,
        Bonuses = {Intelligence = 15, Strength = 3},
        Abilities = {"MagicBurst", "SpellShield", "ArcaneAttack"}
    },
    PirateCaptain = {
        Name = "Pirate Captain",
        Description = "Legendary pirate commander",
        UnlockLevel = 15,
        Cost = 10000,
        Bonuses = {Strength = 15, Defense = 5, Speed = 5},
        Abilities = {"CaptainOrder", "CaptainAttack", "LeadershipBuff"}
    },
    DarkKnight = {
        Name = "Dark Knight",
        Description = "Master of shadow and darkness",
        UnlockLevel = 12,
        Cost = 8000,
        Bonuses = {Strength = 12, Intelligence = 8, Defense = 4},
        Abilities = {"ShadowStrike", "DarkPulse", "NightVision"}
    },
    MartialArtist = {
        Name = "Martial Artist",
        Description = "Perfect balance of all combat forms",
        UnlockLevel = 20,
        Cost = 20000,
        Bonuses = {Strength = 12, Defense = 8, Speed = 12},
        Abilities = {"BalancedStrike", "MasterForm", "UltimateAttack"}
    }
}

-- Unlock fighting style
function FightingStyleSystem:UnlockStyle(playerId, styleName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local style = self.FightingStyles[styleName]
    if not style then
        print("[FightingStyle] Style not found: " .. styleName)
        return false
    end
    
    if playerData.Level < style.UnlockLevel then
        print("[FightingStyle] Player level too low. Requires level " .. style.UnlockLevel)
        return false
    end
    
    if playerData.Money < style.Cost then
        print("[FightingStyle] Not enough money")
        return false
    end
    
    if not playerData.UnlockedStyles then
        playerData.UnlockedStyles = {}
    end
    
    if playerData.UnlockedStyles[styleName] then
        print("[FightingStyle] Style already unlocked")
        return false
    end
    
    playerData.Money = playerData.Money - style.Cost
    playerData.UnlockedStyles[styleName] = true
    
    print("[FightingStyle] " .. playerData.Name .. " unlocked " .. styleName .. " style")
    return true
end

-- Equip fighting style
function FightingStyleSystem:EquipStyle(playerId, styleName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if not playerData.UnlockedStyles or not playerData.UnlockedStyles[styleName] then
        print("[FightingStyle] Style not unlocked")
        return false
    end
    
    local style = self.FightingStyles[styleName]
    playerData.EquippedStyle = styleName
    
    -- Apply bonuses
    playerData.Stats.Strength = playerData.Stats.Strength + style.Bonuses.Strength
    playerData.Stats.Defense = playerData.Stats.Defense + style.Bonuses.Defense
    playerData.Stats.Speed = playerData.Stats.Speed + style.Bonuses.Speed
    playerData.Stats.Intelligence = playerData.Stats.Intelligence + style.Bonuses.Intelligence
    
    print("[FightingStyle] " .. playerData.Name .. " equipped " .. styleName .. " style")
    return true
end

-- Get all styles
function FightingStyleSystem:GetAllStyles()
    local styles = {}
    for name, style in pairs(self.FightingStyles) do
        table.insert(styles, {ID = name, Data = style})
    end
    return styles
end

_G.FightingStyleSystem = FightingStyleSystem
print("[FightingStyleSystem] " .. #FightingStyleSystem:GetAllStyles() .. " fighting styles loaded!")

return FightingStyleSystem