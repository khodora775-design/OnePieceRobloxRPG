-- PlayerManager.lua
-- Manages all player data, initialization, and profile management

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Config = require(game.ServerScriptService:WaitForChild("config"))

local PlayerManager = {}
local PlayerData = {}

-- Initialize new player data
local function InitializePlayer(player)
    PlayerData[player.UserId] = {
        UserId = player.UserId,
        Name = player.Name,
        Level = Config.Player.StartingLevel,
        Experience = 0,
        Health = Config.Player.StartingHealth,
        MaxHealth = Config.Player.StartingHealth,
        Mana = Config.Player.StartingMana,
        MaxMana = Config.Player.StartingMana,
        Money = Config.Player.StartingMoney,
        Bounty = 0,
        Abilities = {},
        HakiLevel = {Observation = 0, Armament = 0, Conqueror = 0},
        Stats = {
            Strength = Config.Player.BaseStats.Strength,
            Defense = Config.Player.BaseStats.Defense,
            Speed = Config.Player.BaseStats.Speed,
            Intelligence = Config.Player.BaseStats.Intelligence
        },
        Crew = {Members = {}, Captain = player.UserId},
        Location = "Starting Village",
        PlayTime = 0,
        CreatedAt = tick(),
        LastSaved = tick()
    }
    print("[PlayerManager] " .. player.Name .. " initialized (ID: " .. player.UserId .. ")")
end

-- Add experience to player
function PlayerManager:AddExperience(playerId, amount)
    local data = PlayerData[playerId]
    if not data then return false end
    
    data.Experience = data.Experience + amount
    
    -- Level up system
    local levelsGained = 0
    while data.Experience >= Config.Player.ExperiencePerLevel do
        data.Experience = data.Experience - Config.Player.ExperiencePerLevel
        data.Level = data.Level + 1
        data.MaxHealth = data.MaxHealth + Config.Player.HealthPerLevel
        data.Health = data.MaxHealth
        data.MaxMana = data.MaxMana + Config.Player.ManaPerLevel
        data.Mana = data.MaxMana
        levelsGained = levelsGained + 1
        
        -- Increase stats
        data.Stats.Strength = data.Stats.Strength + 2
        data.Stats.Defense = data.Stats.Defense + 1
        data.Stats.Speed = data.Stats.Speed + 1
        data.Stats.Intelligence = data.Stats.Intelligence + 2
    end
    
    if levelsGained > 0 then
        print("[PlayerManager] " .. data.Name .. " leveled up! Now level " .. data.Level)
    end
    
    return true
end

-- Damage player
function PlayerManager:DamagePlayer(playerId, amount)
    local data = PlayerData[playerId]
    if not data then return false end
    
    local defense = data.Stats.Defense
    local reducedDamage = math.max(1, amount - (defense * 0.5))
    
    data.Health = math.max(0, data.Health - reducedDamage)
    
    if data.Health <= 0 then
        print("[PlayerManager] " .. data.Name .. " has been defeated!")
        return "defeated"
    end
    
    return true
end

-- Heal player
function PlayerManager:HealPlayer(playerId, amount)
    local data = PlayerData[playerId]
    if not data then return false end
    
    data.Health = math.min(data.MaxHealth, data.Health + amount)
    return true
end

-- Restore mana
function PlayerManager:RestoreMana(playerId, amount)
    local data = PlayerData[playerId]
    if not data then return false end
    
    data.Mana = math.min(data.MaxMana, data.Mana + amount)
    return true
end

-- Get player data
function PlayerManager:GetPlayerData(playerId)
    return PlayerData[playerId]
end

-- Increase bounty
function PlayerManager:IncreaseBounty(playerId, amount)
    local data = PlayerData[playerId]
    if data then
        data.Bounty = data.Bounty + amount
        print("[PlayerManager] " .. data.Name .. " bounty increased to: " .. data.Bounty)
    end
end

-- Update player location
function PlayerManager:SetLocation(playerId, location)
    local data = PlayerData[playerId]
    if data then
        data.Location = location
    end
end

-- Player joined
local function OnPlayerAdded(player)
    InitializePlayer(player)
end

-- Player left
local function OnPlayerRemoving(player)
    if PlayerData[player.UserId] then
        print("[PlayerManager] " .. player.Name .. " left the game")
        PlayerData[player.UserId] = nil
    end
end

-- Periodic stat regeneration
local function RegenerateStats()
    for userId, data in pairs(PlayerData) do
        if data then
            -- Regenerate health (1% per tick)
            data.Health = math.min(data.MaxHealth, data.Health + (data.MaxHealth * 0.01))
            
            -- Regenerate mana (2% per tick)
            data.Mana = math.min(data.MaxMana, data.Mana + (data.MaxMana * 0.02))
            
            -- Update playtime
            data.PlayTime = data.PlayTime + 1
        end
    end
end

-- Connect events
Players.PlayerAdded:Connect(OnPlayerAdded)
Players.PlayerRemoving:Connect(OnPlayerRemoving)

-- Regenerate stats every second
RunService.Heartbeat:Connect(function()
    RegenerateStats()
end)

_G.PlayerData = PlayerData
_G.PlayerManager = PlayerManager

return PlayerManager