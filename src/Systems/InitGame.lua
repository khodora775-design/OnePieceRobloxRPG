-- InitGame.lua
-- Main initialization script that loads all systems
-- Place this in: ServerScriptService

local Players = game:GetService("Players")

print("[InitGame] Starting One Piece RPG...")

-- Load all systems
local config = require(script.Parent:WaitForChild("config"))
local playerManager = require(script.Parent:WaitForChild("PlayerManager"))
local abilitySystem = require(script.Parent:WaitForChild("AbilitySystem"))
local economySystem = require(script.Parent:WaitForChild("EconomySystem"))
local combatSystem = require(script.Parent:WaitForChild("CombatSystem"))
local questSystem = require(script.Parent:WaitForChild("QuestSystem"))
local hakiSystem = require(script.Parent:WaitForChild("HakiSystem"))
local crewSystem = require(script.Parent:WaitForChild("CrewSystem"))
local npcManager = require(script.Parent:WaitForChild("NPCManager"))
local islandManager = require(script.Parent:WaitForChild("IslandManager"))
local enemyAI = require(script.Parent:WaitForChild("EnemyAI"))

print("[InitGame] ✅ All systems loaded successfully!")
print("[InitGame] Config loaded")
print("[InitGame] PlayerManager loaded")
print("[InitGame] AbilitySystem loaded")
print("[InitGame] EconomySystem loaded")
print("[InitGame] CombatSystem loaded")
print("[InitGame] QuestSystem loaded")
print("[InitGame] HakiSystem loaded")
print("[InitGame] CrewSystem loaded")
print("[InitGame] NPCManager loaded")
print("[InitGame] IslandManager loaded")
print("[InitGame] EnemyAI loaded")

print("\n" .. string.rep("=", 50))
print("ONE PIECE ROBLOX RPG - READY TO PLAY")
print(string.rep("=", 50) .. "\n")

-- Welcome new players
local function OnPlayerAdded(player)
    print("\n[GAME] Welcome " .. player.Name .. "!")
    print("[GAME] Your adventure begins...\n")
end

Players.PlayerAdded:Connect(OnPlayerAdded)

-- Keep script running
while true do
    wait(60)
end