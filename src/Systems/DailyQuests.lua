-- DailyQuests.lua
-- Daily and weekly quest system

local DailyQuests = {}

DailyQuests.DailyQuestTemplates = {
    EnemySlayer = {
        Name = "Defeat 10 Enemies",
        Type = "Daily",
        EnemiesNeeded = 10,
        Rewards = {Money = 2000, Experience = 1500}
    },
    MoneySaver = {
        Name = "Earn 5000 Money",
        Type = "Daily",
        MoneyNeeded = 5000,
        Rewards = {Money = 1000, Experience = 500}
    },
    AbilityMaster = {
        Name = "Use 50 Abilities",
        Type = "Daily",
        AbilitiesNeeded = 50,
        Rewards = {Money = 1500, Experience = 1200}
    },
    LevelUp = {
        Name = "Gain 200 Experience",
        Type = "Daily",
        ExperienceNeeded = 200,
        Rewards = {Money = 500, Experience = 300}
    }
}

DailyQuests.WeeklyQuestTemplates = {
    BossHunter = {
        Name = "Defeat 5 Bosses",
        Type = "Weekly",
        BossesNeeded = 5,
        Rewards = {Money = 10000, Experience = 5000}
    },
    Wealthy = {
        Name = "Accumulate 50000 Money",
        Type = "Weekly",
        MoneyNeeded = 50000,
        Rewards = {Money = 5000, Experience = 2000}
    }
}

-- Get daily quests for player
function DailyQuests:GetDailyQuests(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    if not playerData.DailyQuests then
        playerData.DailyQuests = {}
        for questName, quest in pairs(self.DailyQuestTemplates) do
            playerData.DailyQuests[questName] = {
                Progress = 0,
                Completed = false,
                TemplateData = quest
            }
        end
    end
    
    return playerData.DailyQuests
end

-- Get weekly quests for player
function DailyQuests:GetWeeklyQuests(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    if not playerData.WeeklyQuests then
        playerData.WeeklyQuests = {}
        for questName, quest in pairs(self.WeeklyQuestTemplates) do
            playerData.WeeklyQuests[questName] = {
                Progress = 0,
                Completed = false,
                TemplateData = quest
            }
        end
    end
    
    return playerData.WeeklyQuests
end

-- Update quest progress
function DailyQuests:UpdateQuestProgress(playerId, questType, questName, amount)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local quests = questType == "Daily" and playerData.DailyQuests or playerData.WeeklyQuests
    if not quests or not quests[questName] then return false end
    
    quests[questName].Progress = quests[questName].Progress + amount
    return true
end

-- Claim quest reward
function DailyQuests:ClaimReward(playerId, questType, questName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local quests = questType == "Daily" and playerData.DailyQuests or playerData.WeeklyQuests
    if not quests or not quests[questName] then return false end
    
    local quest = quests[questName]
    if quest.Completed then
        print("[DailyQuests] Quest already completed")
        return false
    end
    
    quest.Completed = true
    
    -- Give rewards
    if _G.EconomySystem then
        _G.EconomySystem:AddMoney(playerId, quest.TemplateData.Rewards.Money, "Quest Reward")
        _G.EconomySystem:AddExperience(playerId, quest.TemplateData.Rewards.Experience, "Quest Reward")
    end
    
    print("[DailyQuests] " .. questName .. " completed!")
    return true
end

_G.DailyQuests = DailyQuests
print("[DailyQuests] Daily quest system loaded")

return DailyQuests