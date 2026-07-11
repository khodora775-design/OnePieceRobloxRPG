-- QuestSystem.lua
-- Manages quests, missions, and story progression

local QuestSystem = {}

-- Define all quests
QuestSystem.Quests = {
    -- Tutorial Quests
    GetStronger = {
        Name = "Get Stronger",
        Description = "Defeat 5 enemies",
        Type = "Tutorial",
        RequiredLevel = 1,
        EnemiesNeeded = 5,
        Rewards = {Experience = 500, Money = 1000}
    },
    LearnAbility = {
        Name = "Learn Your First Ability",
        Description = "Learn a new ability",
        Type = "Tutorial",
        RequiredLevel = 1,
        AbilityNeeded = "Fireball",
        Rewards = {Experience = 300, Money = 500}
    },
    
    -- Story Quests
    FindTheMapPiece = {
        Name = "Find the Map Piece",
        Description = "Retrieve a map piece from bandits",
        Type = "Story",
        RequiredLevel = 5,
        EnemiesNeeded = 10,
        Rewards = {Experience = 1000, Money = 2000, Item = "MapPiece"}
    },
    DefeatBanditLeader = {
        Name = "Defeat the Bandit Leader",
        Description = "Defeat the bandit leader",
        Type = "Boss",
        RequiredLevel = 8,
        BossNeeded = "BanditLeader",
        Rewards = {Experience = 2000, Money = 5000}
    },
    
    -- Side Quests
    CollectTreasure = {
        Name = "Collect Hidden Treasure",
        Description = "Find and collect treasure scattered around the island",
        Type = "Side",
        RequiredLevel = 3,
        TreasureNeeded = 5,
        Rewards = {Money = 1500}
    },
    HelpVillagers = {
        Name = "Help the Villagers",
        Description = "Complete tasks for the villagers",
        Type = "Side",
        RequiredLevel = 2,
        TasksNeeded = 3,
        Rewards = {Experience = 800, Money = 1200}
    }
}

-- Accept a quest
function QuestSystem:AcceptQuest(playerId, questName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local quest = self.Quests[questName]
    if not quest then
        print("[QuestSystem] Quest not found: " .. questName)
        return false
    end
    
    if playerData.Level < quest.RequiredLevel then
        print("[QuestSystem] Player level too low. Requires level " .. quest.RequiredLevel)
        return false
    end
    
    if not playerData.ActiveQuests then
        playerData.ActiveQuests = {}
    end
    
    if playerData.ActiveQuests[questName] then
        print("[QuestSystem] Quest already active")
        return false
    end
    
    playerData.ActiveQuests[questName] = {
        Name = questName,
        Progress = 0,
        Completed = false,
        AcceptedAt = tick()
    }
    
    print("[QuestSystem] " .. playerData.Name .. " accepted quest: " .. questName)
    return true
end

-- Update quest progress
function QuestSystem:UpdateQuestProgress(playerId, questName, amount)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveQuests or not playerData.ActiveQuests[questName] then
        return false
    end
    
    local activeQuest = playerData.ActiveQuests[questName]
    activeQuest.Progress = activeQuest.Progress + amount
    
    print("[QuestSystem] " .. questName .. " progress updated to " .. activeQuest.Progress)
    
    return true
end

-- Complete a quest
function QuestSystem:CompleteQuest(playerId, questName)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveQuests or not playerData.ActiveQuests[questName] then
        return false
    end
    
    local quest = self.Quests[questName]
    local activeQuest = playerData.ActiveQuests[questName]
    
    if not activeQuest.Completed then
        activeQuest.Completed = true
        
        -- Give rewards
        local EconomySystem = _G.EconomySystem
        if EconomySystem and quest.Rewards then
            if quest.Rewards.Money then
                EconomySystem:AddMoney(playerId, quest.Rewards.Money, "Quest Complete: " .. questName)
            end
            if quest.Rewards.Experience then
                EconomySystem:AddExperience(playerId, quest.Rewards.Experience, "Quest Complete: " .. questName)
            end
        end
        
        print("[QuestSystem] " .. playerData.Name .. " completed quest: " .. questName)
        return true
    end
    
    return false
end

-- Get active quests
function QuestSystem:GetActiveQuests(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveQuests then
        return {}
    end
    
    return playerData.ActiveQuests
end

-- Get completed quests
function QuestSystem:GetCompletedQuests(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.ActiveQuests then
        return {}
    end
    
    local completed = {}
    for questName, quest in pairs(playerData.ActiveQuests) do
        if quest.Completed then
            table.insert(completed, questName)
        end
    end
    
    return completed
end

-- Get all available quests for player level
function QuestSystem:GetAvailableQuests(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    local available = {}
    for questName, quest in pairs(self.Quests) do
        if playerData.Level >= quest.RequiredLevel then
            table.insert(available, {Name = questName, Data = quest})
        end
    end
    
    return available
end

_G.QuestSystem = QuestSystem
return QuestSystem