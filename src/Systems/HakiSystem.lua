-- HakiSystem.lua
-- Manages Haki abilities (Observation, Armament, Conqueror's)

local HakiSystem = {}

local HakiTypes = {
    Observation = {
        Name = "Observation Haki",
        Description = "Sense enemy movements and intentions",
        Effects = {EvasionBoost = 0.15, DamageReduction = 0}
    },
    Armament = {
        Name = "Armament Haki",
        Description = "Harden your body and increase damage",
        Effects = {DamageBoost = 0.25, DefenseBoost = 0.2}
    },
    Conqueror = {
        Name = "Conqueror's Haki",
        Description = "Exert your willpower to overwhelm enemies",
        Effects = {DamageBoost = 0.5, DefenseBoost = 0.3, StunChance = 0.1}
    }
}

-- Unlock Haki type
function HakiSystem:UnlockHaki(playerId, hakiType)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if playerData.HakiLevel[hakiType] == nil then
        print("[HakiSystem] Invalid Haki type: " .. hakiType)
        return false
    end
    
    if playerData.HakiLevel[hakiType] > 0 then
        print("[HakiSystem] " .. hakiType .. " Haki already unlocked")
        return false
    end
    
    if playerData.Level < (hakiType == "Conqueror" and 30 or 15) then
        print("[HakiSystem] Player level too low to unlock " .. hakiType .. " Haki")
        return false
    end
    
    playerData.HakiLevel[hakiType] = 1
    print("[HakiSystem] " .. playerData.Name .. " unlocked " .. hakiType .. " Haki")
    
    return true
end

-- Level up Haki
function HakiSystem:LevelUpHaki(playerId, hakiType)
    local playerData = _G.PlayerData[playerId]
    if not playerData or playerData.HakiLevel[hakiType] == nil or playerData.HakiLevel[hakiType] == 0 then
        return false
    end
    
    local cost = 1000 * playerData.HakiLevel[hakiType]
    
    if playerData.Money < cost then
        print("[HakiSystem] Not enough money to level up " .. hakiType .. " Haki")
        return false
    end
    
    playerData.Money = playerData.Money - cost
    playerData.HakiLevel[hakiType] = playerData.HakiLevel[hakiType] + 1
    
    print("[HakiSystem] " .. hakiType .. " Haki leveled up to " .. playerData.HakiLevel[hakiType])
    
    return true
end

-- Get Haki bonuses
function HakiSystem:GetHakiBonuses(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    local bonuses = {
        DamageBoost = 1.0,
        DefenseBoost = 1.0,
        EvasionBoost = 0.0
    }
    
    if playerData.HakiLevel.Observation > 0 then
        bonuses.EvasionBoost = bonuses.EvasionBoost + (0.1 * playerData.HakiLevel.Observation)
        bonuses.DamageBoost = bonuses.DamageBoost + (0.05 * playerData.HakiLevel.Observation)
    end
    
    if playerData.HakiLevel.Armament > 0 then
        bonuses.DamageBoost = bonuses.DamageBoost + (0.15 * playerData.HakiLevel.Armament)
        bonuses.DefenseBoost = bonuses.DefenseBoost + (0.15 * playerData.HakiLevel.Armament)
    end
    
    if playerData.HakiLevel.Conqueror > 0 then
        bonuses.DamageBoost = bonuses.DamageBoost + (0.3 * playerData.HakiLevel.Conqueror)
        bonuses.DefenseBoost = bonuses.DefenseBoost + (0.2 * playerData.HakiLevel.Conqueror)
    end
    
    return bonuses
end

-- Get Haki info
function HakiSystem:GetHakiInfo(hakiType)
    return HakiTypes[hakiType]
end

_G.HakiSystem = HakiSystem
return HakiSystem