-- PlayerController.lua
-- Main controller for player movement and actions
-- Place in: ServerScriptService

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local PlayerController = {}

-- Handle player actions via RemoteEvent
local PlayerActionsEvent = Instance.new("RemoteEvent")
PlayerActionsEvent.Name = "PlayerActions"
PlayerActionsEvent.Parent = game:GetService("ReplicatedStorage")

-- When client sends action
PlayerActionsEvent.OnServerEvent:Connect(function(player, action, ...)
    local args = {...}
    
    if action == "UseAbility" then
        local abilityName = args[1]
        if _G.AbilitySystem then
            _G.AbilitySystem:UseAbility(player.UserId, abilityName)
        end
    elseif action == "TravelToIsland" then
        local islandName = args[1]
        if _G.IslandManager then
            _G.IslandManager:TravelToIsland(player.UserId, islandName)
        end
    elseif action == "InteractWithNPC" then
        local npcName = args[1]
        if _G.NPCManager then
            _G.NPCManager:InteractWithNPC(player.UserId, npcName)
        end
    elseif action == "StartBattle" then
        local enemyName = args[1]
        local level = args[2] or 1
        if _G.CombatSystem then
            _G.CombatSystem:StartEnemyBattle(player.UserId, enemyName, level)
        end
    elseif action == "AttackEnemy" then
        local abilityName = args[1]
        if _G.CombatSystem then
            _G.CombatSystem:PlayerAttackEnemy(player.UserId, abilityName)
        end
    elseif action == "AcceptQuest" then
        local questName = args[1]
        if _G.QuestSystem then
            _G.QuestSystem:AcceptQuest(player.UserId, questName)
        end
    elseif action == "BuyItem" then
        local itemName = args[1]
        if _G.EconomySystem then
            _G.EconomySystem:BuyItem(player.UserId, itemName)
        end
    end
end)

_G.PlayerController = PlayerController
print("[PlayerController] Player controller initialized")

return PlayerController