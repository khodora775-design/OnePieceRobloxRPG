-- AuraSystem.lua
-- Visual aura and effect system

local AuraSystem = {}

AuraSystem.AuraColors = {
    Red = Color3.fromRGB(255, 0, 0),
    Blue = Color3.fromRGB(0, 0, 255),
    Green = Color3.fromRGB(0, 255, 0),
    Yellow = Color3.fromRGB(255, 255, 0),
    Purple = Color3.fromRGB(128, 0, 128),
    Orange = Color3.fromRGB(255, 165, 0),
    Pink = Color3.fromRGB(255, 192, 203),
    Cyan = Color3.fromRGB(0, 255, 255),
    White = Color3.fromRGB(255, 255, 255),
    Black = Color3.fromRGB(0, 0, 0)
}

AuraSystem.AuraEffects = {
    PowerAura = {
        Name = "Power Aura",
        Color = "Red",
        Size = 5,
        Intensity = 1.0,
        Particle = true,
        Duration = 5
    },
    CalmAura = {
        Name = "Calm Aura",
        Color = "Blue",
        Size = 4,
        Intensity = 0.8,
        Particle = true,
        Duration = 5
    },
    EnergyAura = {
        Name = "Energy Aura",
        Color = "Yellow",
        Size = 6,
        Intensity = 1.2,
        Particle = true,
        Duration = 5
    },
    DarkAura = {
        Name = "Dark Aura",
        Color = "Black",
        Size = 5,
        Intensity = 0.9,
        Particle = true,
        Duration = 5
    },
    LightAura = {
        Name = "Light Aura",
        Color = "White",
        Size = 5,
        Intensity = 1.3,
        Particle = true,
        Duration = 5
    },
    HalfMoon = {
        Name = "Half Moon",
        Color = "Cyan",
        Size = 7,
        Intensity = 1.1,
        Particle = true,
        Duration = 6
    }
}

-- Activate aura
function AuraSystem:ActivateAura(playerId, auraName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local aura = self.AuraEffects[auraName]
    if not aura then
        print("[AuraSystem] Aura not found: " .. auraName)
        return false
    end
    
    if not playerData.ActiveAuras then
        playerData.ActiveAuras = {}
    end
    
    playerData.ActiveAuras[auraName] = {
        Name = aura.Name,
        Color = aura.Color,
        StartTime = tick(),
        Duration = aura.Duration
    }
    
    print("[AuraSystem] " .. playerData.Name .. " activated " .. aura.Name)
    return true
end

-- Deactivate aura
function AuraSystem:DeactivateAura(playerId, auraName)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveAuras then return false end
    
    if playerData.ActiveAuras[auraName] then
        playerData.ActiveAuras[auraName] = nil
        print("[AuraSystem] Aura deactivated")
        return true
    end
    
    return false
end

-- Get active auras
function AuraSystem:GetActiveAuras(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveAuras then
        return {}
    end
    
    return playerData.ActiveAuras
end

_G.AuraSystem = AuraSystem
print("[AuraSystem] Aura system loaded")

return AuraSystem