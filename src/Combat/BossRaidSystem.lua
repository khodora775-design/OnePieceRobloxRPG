-- BossRaidSystem.lua
-- Cooperative boss raid system

local BossRaidSystem = {}
local activeRaids = {}

BossRaidSystem.Raids = {
    FireDragonRaid = {
        Name = "Fire Dragon Raid",
        Boss = "Fire Dragon",
        Level = 30,
        Health = 5000,
        Difficulty = "Hard",
        MaxPlayers = 4,
        Rewards = {Money = 25000, Experience = 10000}
    },
    DarkLordRaid = {
        Name = "Dark Lord Raid",
        Boss = "Dark Lord",
        Level = 50,
        Health = 10000,
        Difficulty = "Extreme",
        MaxPlayers = 8,
        Rewards = {Money = 50000, Experience = 25000}
    },
    GodsOfWar = {
        Name = "Gods of War",
        Boss = "Multiple Gods",
        Level = 100,
        Health = 50000,
        Difficulty = "Legendary",
        MaxPlayers = 16,
        Rewards = {Money = 500000, Experience = 100000}
    }
}

-- Create raid
function BossRaidSystem:CreateRaid(leaderId, raidName)
    local leader = _G.PlayerData[leaderId]
    if not leader then return false end
    
    local raidData = self.Raids[raidName]
    if not raidData then return false end
    
    if leader.Level < raidData.Level then
        print("[BossRaidSystem] Player level too low")
        return false
    end
    
    local raidId = "Raid_" .. leaderId .. "_" .. tick()
    
    activeRaids[raidId] = {
        Name = raidName,
        Leader = leaderId,
        Members = {leaderId},
        BossHealth = raidData.Health,
        MaxHealth = raidData.Health,
        DamageDealt = 0,
        CreatedAt = tick(),
        Active = true
    }
    
    print("[BossRaidSystem] Raid created: " .. raidName)
    return raidId
end

-- Join raid
function BossRaidSystem:JoinRaid(playerId, raidId)
    local player = _G.PlayerData[playerId]
    local raid = activeRaids[raidId]
    
    if not player or not raid then return false end
    
    local raidData = self.Raids[raid.Name]
    if #raid.Members >= raidData.MaxPlayers then
        print("[BossRaidSystem] Raid is full")
        return false
    end
    
    if player.Level < raidData.Level then
        print("[BossRaidSystem] Player level too low")
        return false
    end
    
    table.insert(raid.Members, playerId)
    print("[BossRaidSystem] " .. player.Name .. " joined raid")
    
    return true
end

-- Attack boss in raid
function BossRaidSystem:AttackBoss(raidId, playerId, abilityName)
    local raid = activeRaids[raidId]
    if not raid then return false end
    
    local playerData = _G.PlayerData[playerId]
    local ability = _G.AbilitySystem.Abilities[abilityName]
    
    if not playerData or not ability then return false end
    
    local damage, isCritical = _G.CombatSystem:CalculateDamage(playerData, ability, 20)
    
    raid.BossHealth = math.max(0, raid.BossHealth - damage)
    raid.DamageDealt = raid.DamageDealt + damage
    
    if raid.BossHealth <= 0 then
        return self:CompleteRaid(raidId)
    end
    
    return {Damage = damage, Critical = isCritical, BossHealth = raid.BossHealth}
end

-- Complete raid
function BossRaidSystem:CompleteRaid(raidId)
    local raid = activeRaids[raidId]
    if not raid then return false end
    
    local raidData = self.Raids[raid.Name]
    
    -- Distribute rewards to all members
    for _, memberId in ipairs(raid.Members) do
        if _G.EconomySystem then
            _G.EconomySystem:AddMoney(memberId, raidData.Rewards.Money, "Raid Completion")
            _G.EconomySystem:AddExperience(memberId, raidData.Rewards.Experience, "Raid Completion")
        end
    end
    
    raid.Active = false
    print("[BossRaidSystem] Raid completed!")
    
    return true
end

-- Get active raids
function BossRaidSystem:GetActiveRaids()
    return activeRaids
end

_G.BossRaidSystem = BossRaidSystem
print("[BossRaidSystem] Boss raid system loaded")

return BossRaidSystem