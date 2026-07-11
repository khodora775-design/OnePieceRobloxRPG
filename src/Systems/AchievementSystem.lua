-- AchievementSystem.lua
-- Achievement and badge system

local AchievementSystem = {}

AchievementSystem.Achievements = {
    FirstVictory = {
        Name = "First Victory",
        Description = "Defeat your first enemy",
        Reward = 100,
        Icon = "🏆"
    },
    LevelTen = {
        Name = "Rising Power",
        Description = "Reach level 10",
        Reward = 500,
        Icon = "⭐"
    },
    LevelFifty = {
        Name = "Master",
        Description = "Reach level 50",
        Reward = 5000,
        Icon = "👑"
    },
    SkillMaster = {
        Name = "Skill Master",
        Description = "Learn all abilities",
        Reward = 2000,
        Icon = "🔥"
    },
    Millionaire = {
        Name = "Millionaire",
        Description = "Earn 1,000,000 money",
        Reward = 10000,
        Icon = "💰"
    },
    BossSlayer = {
        Name = "Boss Slayer",
        Description = "Defeat 10 bosses",
        Reward = 5000,
        Icon = "⚔️"
    },
    PvPChampion = {
        Name = "PvP Champion",
        Description = "Win 50 PvP battles",
        Reward = 5000,
        Icon = "🥇"
    },
    Bounty100k = {
        Name = "Notorious",
        Description = "Reach 100,000 bounty",
        Reward = 10000,
        Icon = "💀"
    }
}

-- Check and unlock achievements
function AchievementSystem:CheckAchievements(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return end
    
    if not playerData.Achievements then
        playerData.Achievements = {}
    end
    
    -- Check level achievements
    if playerData.Level >= 10 and not playerData.Achievements.LevelTen then
        self:UnlockAchievement(playerId, "LevelTen")
    end
    
    if playerData.Level >= 50 and not playerData.Achievements.LevelFifty then
        self:UnlockAchievement(playerId, "LevelFifty")
    end
    
    -- Check money achievements
    if playerData.Money >= 1000000 and not playerData.Achievements.Millionaire then
        self:UnlockAchievement(playerId, "Millionaire")
    end
    
    -- Check bounty achievements
    if playerData.Bounty >= 100000 and not playerData.Achievements.Bounty100k then
        self:UnlockAchievement(playerId, "Bounty100k")
    end
end

-- Unlock achievement
function AchievementSystem:UnlockAchievement(playerId, achievementName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if not playerData.Achievements then
        playerData.Achievements = {}
    end
    
    if playerData.Achievements[achievementName] then
        return false
    end
    
    local achievement = self.Achievements[achievementName]
    if not achievement then return false end
    
    playerData.Achievements[achievementName] = {
        UnlockedAt = tick(),
        Reward = achievement.Reward
    }
    
    print("[AchievementSystem] " .. playerData.Name .. " unlocked: " .. achievement.Name)
    
    -- Give reward
    if _G.EconomySystem then
        _G.EconomySystem:AddMoney(playerId, achievement.Reward, "Achievement: " .. achievement.Name)
    end
    
    return true
end

-- Get achievements
function AchievementSystem:GetAchievements(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Achievements then
        return {}
    end
    
    return playerData.Achievements
end

_G.AchievementSystem = AchievementSystem
print("[AchievementSystem] Achievement system loaded")

return AchievementSystem