-- LeaderboardSystem.lua
-- Displays player rankings and statistics

local LeaderboardSystem = {}

-- Get top players by level
function LeaderboardSystem:GetTopPlayersByLevel(limit)
    limit = limit or 10
    local players = {}
    
    if not _G.PlayerData then return {} end
    
    for userId, playerData in pairs(_G.PlayerData) do
        if playerData then
            table.insert(players, {
                Name = playerData.Name,
                Level = playerData.Level,
                Experience = playerData.Experience,
                Money = playerData.Money,
                Bounty = playerData.Bounty
            })
        end
    end
    
    -- Sort by level
    table.sort(players, function(a, b)
        if a.Level == b.Level then
            return a.Experience > b.Experience
        end
        return a.Level > b.Level
    end)
    
    -- Return top players
    local topPlayers = {}
    for i = 1, math.min(limit, #players) do
        table.insert(topPlayers, players[i])
    end
    
    return topPlayers
end

-- Get top players by bounty
function LeaderboardSystem:GetTopPlayersByBounty(limit)
    limit = limit or 10
    local players = {}
    
    if not _G.PlayerData then return {} end
    
    for userId, playerData in pairs(_G.PlayerData) do
        if playerData then
            table.insert(players, {
                Name = playerData.Name,
                Bounty = playerData.Bounty,
                Level = playerData.Level
            })
        end
    end
    
    table.sort(players, function(a, b)
        return a.Bounty > b.Bounty
    end)
    
    local topPlayers = {}
    for i = 1, math.min(limit, #players) do
        table.insert(topPlayers, players[i])
    end
    
    return topPlayers
end

-- Get top players by money
function LeaderboardSystem:GetTopPlayersByMoney(limit)
    limit = limit or 10
    local players = {}
    
    if not _G.PlayerData then return {} end
    
    for userId, playerData in pairs(_G.PlayerData) do
        if playerData then
            table.insert(players, {
                Name = playerData.Name,
                Money = playerData.Money,
                Level = playerData.Level
            })
        end
    end
    
    table.sort(players, function(a, b)
        return a.Money > b.Money
    end)
    
    local topPlayers = {}
    for i = 1, math.min(limit, #players) do
        table.insert(topPlayers, players[i])
    end
    
    return topPlayers
end

print("[LeaderboardSystem] Leaderboard system loaded")

_G.LeaderboardSystem = LeaderboardSystem
return LeaderboardSystem