-- GuildSystem.lua
-- Guild and team management

local GuildSystem = {}
local guilds = {}
local guildCounter = 0

-- Create guild
function GuildSystem:CreateGuild(leaderId, guildName)
    local leader = _G.PlayerData[leaderId]
    if not leader then return false end
    
    guildCounter = guildCounter + 1
    local guildId = "Guild_" .. guildCounter
    
    guilds[guildId] = {
        Name = guildName,
        Leader = leaderId,
        Members = {leaderId},
        Level = 1,
        Treasury = 0,
        CreatedAt = tick(),
        Perks = {}
    }
    
    print("[GuildSystem] Guild created: " .. guildName)
    return guildId
end

-- Join guild
function GuildSystem:JoinGuild(playerId, guildId)
    local player = _G.PlayerData[playerId]
    local guild = guilds[guildId]
    
    if not player or not guild then return false end
    if #guild.Members >= 50 then
        print("[GuildSystem] Guild is full")
        return false
    end
    
    table.insert(guild.Members, playerId)
    print("[GuildSystem] " .. player.Name .. " joined " .. guild.Name)
    
    return true
end

-- Leave guild
function GuildSystem:LeaveGuild(playerId, guildId)
    local guild = guilds[guildId]
    if not guild then return false end
    
    for i, memberId in ipairs(guild.Members) do
        if memberId == playerId then
            table.remove(guild.Members, i)
            print("[GuildSystem] Player left guild")
            return true
        end
    end
    
    return false
end

-- Contribute to guild treasury
function GuildSystem:ContributeFunds(playerId, guildId, amount)
    local player = _G.PlayerData[playerId]
    local guild = guilds[guildId]
    
    if not player or not guild then return false end
    if player.Money < amount then return false end
    
    player.Money = player.Money - amount
    guild.Treasury = guild.Treasury + amount
    
    print("[GuildSystem] " .. player.Name .. " contributed " .. amount .. " to guild treasury")
    return true
end

-- Get guild info
function GuildSystem:GetGuildInfo(guildId)
    return guilds[guildId]
end

-- Get all guilds
function GuildSystem:GetAllGuilds()
    local guildList = {}
    for guildId, guild in pairs(guilds) do
        table.insert(guildList, {ID = guildId, Data = guild})
    end
    return guildList
end

_G.GuildSystem = GuildSystem
print("[GuildSystem] Guild system loaded")

return GuildSystem