-- AdvancedInitGame.lua
-- Updated initialization script loading ALL systems
-- Place in: ServerScriptService

local Players = game:GetService("Players")

print("\n" .. string.rep("=", 60))
print("ONE PIECE ROBLOX RPG - ADVANCED INITIALIZATION")
print(string.rep("=", 60) .. "\n")

print("[InitGame] Loading core systems...")

-- Phase 1: Core Systems
local config = require(script.Parent:WaitForChild("config"))
local playerManager = require(script.Parent:WaitForChild("PlayerManager"))
local abilitySystem = require(script.Parent:WaitForChild("AbilitySystem"))
local economySystem = require(script.Parent:WaitForChild("EconomySystem"))
local combatSystem = require(script.Parent:WaitForChild("CombatSystem"))
local questSystem = require(script.Parent:WaitForChild("QuestSystem"))
local hakiSystem = require(script.Parent:WaitForChild("HakiSystem"))
local crewSystem = require(script.Parent:WaitForChild("CrewSystem"))
local dataStore = require(script.Parent:WaitForChild("DataStore"))

print("[InitGame] ✅ Core systems loaded")

print("[InitGame] Loading world systems...")

-- Phase 2: World Systems
local npcManager = require(script.Parent:WaitForChild("NPCManager"))
local islandManager = require(script.Parent:WaitForChild("IslandManager"))
local travelSystem = require(script.Parent:WaitForChild("TravelSystem"))
local enemyAI = require(script.Parent:WaitForChild("EnemyAI"))

print("[InitGame] ✅ World systems loaded")

print("[InitGame] Loading combat systems...")

-- Phase 3: Combat Systems
local autoBattle = require(script.Parent:WaitForChild("AutoBattle"))
local pvpArena = require(script.Parent:WaitForChild("PvPArena"))
local bossRaidSystem = require(script.Parent:WaitForChild("BossRaidSystem"))

print("[InitGame] ✅ Combat systems loaded")

print("[InitGame] Loading progression systems...")

-- Phase 4: Progression Systems
local dailyQuests = require(script.Parent:WaitForChild("DailyQuests"))
local skillTree = require(script.Parent:WaitForChild("SkillTree"))
local achievementSystem = require(script.Parent:WaitForChild("AchievementSystem"))

print("[InitGame] ✅ Progression systems loaded")

print("[InitGame] Loading social systems...")

-- Phase 5: Social Systems
local tradeSystem = require(script.Parent:WaitForChild("TradeSystem"))
local guildSystem = require(script.Parent:WaitForChild("GuildSystem"))
local leaderboardSystem = require(script.Parent:WaitForChild("LeaderboardSystem"))

print("[InitGame] ✅ Social systems loaded")

print("[InitGame] Loading event systems...")

-- Phase 6: Event Systems
local eventSystem = require(script.Parent:WaitForChild("EventSystem"))
local notificationSystem = require(script.Parent:WaitForChild("NotificationSystem"))
local playerController = require(script.Parent:WaitForChild("PlayerController"))

print("[InitGame] ✅ Event systems loaded")

print("\n" .. string.rep("=", 60))
print("✅ ALL SYSTEMS LOADED SUCCESSFULLY!")
print(string.rep("=", 60))
print("\n")

print("[SYSTEMS ACTIVE]:")
print("  ✓ Player Management")
print("  ✓ Ability System (9 abilities)")
print("  ✓ Economy System (Shops, Currency)")
print("  ✓ Combat System (PvE & Damage Calc)")
print("  ✓ Quest System (Story & Side Quests)")
print("  ✓ Haki System (3 types)")
print("  ✓ Crew System")
print("  ✓ Data Persistence")
print("  ✓ World System (5 Islands)")
print("  ✓ NPC System")
print("  ✓ Auto-Battle")
print("  ✓ PvP Arena")
print("  ✓ Boss Raids")
print("  ✓ Daily & Weekly Quests")
print("  ✓ Skill Trees (Warrior, Mage, Rogue)")
print("  ✓ Achievements (8 types)")
print("  ✓ Trading System")
print("  ✓ Guild System")
print("  ✓ Leaderboards")
print("  ✓ Events & Seasonal Content")
print("  ✓ Notifications")

print("\n" .. string.rep("=", 60))
print("ONE PIECE ROBLOX RPG - READY FOR LAUNCH!")
print(string.rep("=", 60) .. "\n")

-- Welcome new players
local function OnPlayerAdded(player)
    print("\n[GAME] Welcome " .. player.Name .. "!")
    print("[GAME] Your legendary adventure begins...\n")
    
    if _G.NotificationSystem then
        _G.NotificationSystem:SendNotification(player.UserId, "Welcome", "Welcome to One Piece RPG!", "Info")
    end
end

Players.PlayerAdded:Connect(OnPlayerAdded)

-- Keep script running
while true do
    wait(60)
end