-- PlayerHUD.lua
-- Main UI for displaying player stats, health, mana
-- Place in: StarterPlayer > StarterCharacterScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PlayerHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Health Bar Background
local healthBg = Instance.new("Frame")
healthBg.Name = "HealthBackground"
healthBg.Size = UDim2.new(0, 300, 0, 30)
healthBg.Position = UDim2.new(0, 20, 0, 20)
healthBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
healthBg.BorderSizePixel = 0
healthBg.Parent = screenGui

-- Health Bar Fill
local healthBar = Instance.new("Frame")
healthBar.Name = "HealthBar"
healthBar.Size = UDim2.new(1, 0, 1, 0)
healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
healthBar.BorderSizePixel = 0
healthBar.Parent = healthBg

-- Health Text
local healthText = Instance.new("TextLabel")
healthText.Name = "HealthText"
healthText.Size = UDim2.new(1, 0, 1, 0)
healthText.BackgroundTransparency = 1
healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
healthText.TextScaled = true
healthText.Text = "HP: 100/100"
healthText.Parent = healthBg

-- Mana Bar Background
local manaBg = Instance.new("Frame")
manaBg.Name = "ManaBackground"
manaBg.Size = UDim2.new(0, 300, 0, 30)
manaBg.Position = UDim2.new(0, 20, 0, 60)
manaBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
manaBg.BorderSizePixel = 0
manaBg.Parent = screenGui

-- Mana Bar Fill
local manaBar = Instance.new("Frame")
manaBar.Name = "ManaBar"
manaBar.Size = UDim2.new(1, 0, 1, 0)
manaBar.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
manaBar.BorderSizePixel = 0
manaBar.Parent = manaBg

-- Mana Text
local manaText = Instance.new("TextLabel")
manaText.Name = "ManaText"
manaText.Size = UDim2.new(1, 0, 1, 0)
manaText.BackgroundTransparency = 1
manaText.TextColor3 = Color3.fromRGB(255, 255, 255)
manaText.TextScaled = true
manaText.Text = "Mana: 50/50"
manaText.Parent = manaBg

-- Stats Display
local statsLabel = Instance.new("TextLabel")
statsLabel.Name = "StatsLabel"
statsLabel.Size = UDim2.new(0, 300, 0, 150)
statsLabel.Position = UDim2.new(0, 20, 0, 100)
statsLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
statsLabel.BorderSizePixel = 1
statsLabel.BorderColor3 = Color3.fromRGB(100, 100, 100)
statsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statsLabel.TextScaled = true
statsLabel.Text = "Level: 1\nMoney: 0\nXP: 0/100"
statsLabel.Parent = screenGui

-- Ability Display
local abilityLabel = Instance.new("TextLabel")
abilityLabel.Name = "AbilityLabel"
abilityLabel.Size = UDim2.new(0, 400, 0, 200)
abilityLabel.Position = UDim2.new(1, -420, 0, 20)
abilityLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
abilityLabel.BorderSizePixel = 1
abilityLabel.BorderColor3 = Color3.fromRGB(100, 100, 100)
abilityLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
abilityLabel.TextScaled = true
abilityLabel.Text = "Abilities:\nNo abilities learned yet"
abilityLabel.Parent = screenGui

-- Update HUD every frame
while true do
    wait(0.1)
    
    if _G.PlayerData and _G.PlayerData[player.UserId] then
        local data = _G.PlayerData[player.UserId]
        
        -- Update Health
        local healthPercent = math.max(0, data.Health / data.MaxHealth)
        healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
        healthText.Text = "HP: " .. math.floor(data.Health) .. "/" .. data.MaxHealth
        
        if healthPercent < 0.3 then
            healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        elseif healthPercent < 0.7 then
            healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
        else
            healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        end
        
        -- Update Mana
        local manaPercent = math.max(0, data.Mana / data.MaxMana)
        manaBar.Size = UDim2.new(manaPercent, 0, 1, 0)
        manaText.Text = "Mana: " .. math.floor(data.Mana) .. "/" .. data.MaxMana
        
        -- Update Stats
        statsLabel.Text = string.format(
            "Level: %d\nMoney: %d\nXP: %d/%d\nBounty: %d",
            data.Level,
            data.Money,
            data.Experience,
            100,
            data.Bounty
        )
        
        -- Update Abilities
        local abilityText = "Abilities:\n"
        local count = 0
        for abilityName, _ in pairs(data.Abilities) do
            abilityText = abilityText .. abilityName .. "\n"
            count = count + 1
        end
        
        if count == 0 then
            abilityText = "Abilities:\nNo abilities learned yet"
        end
        
        abilityLabel.Text = abilityText
    end
end