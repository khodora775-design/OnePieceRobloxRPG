-- CrewSystem.lua
-- Manages player crews and crew members

local CrewSystem = {}

-- Create a new crew
function CrewSystem:CreateCrew(playerId, crewName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if playerData.Crew.CrewName then
        print("[CrewSystem] Player already has a crew")
        return false
    end
    
    playerData.Crew = {
        CrewName = crewName,
        Captain = playerId,
        Members = {playerId},
        Level = 1,
        Bounty = 0,
        Founded = tick()
    }
    
    print("[CrewSystem] Crew '" .. crewName .. "' created")
    return true
end

-- Invite player to crew
function CrewSystem:InviteToCrew(captainId, invitePlayerId)
    local captainData = _G.PlayerData[captainId]
    local inviteData = _G.PlayerData[invitePlayerId]
    
    if not captainData or not inviteData then return false end
    if captainData.Crew.Captain ~= captainId then
        print("[CrewSystem] Only the captain can invite members")
        return false
    end
    
    if #captainData.Crew.Members >= 10 then
        print("[CrewSystem] Crew is full")
        return false
    end
    
    table.insert(captainData.Crew.Members, invitePlayerId)
    inviteData.Crew = captainData.Crew
    
    print("[CrewSystem] " .. inviteData.Name .. " joined the crew")
    return true
end

-- Remove member from crew
function CrewSystem:RemoveMember(captainId, memberId)
    local captainData = _G.PlayerData[captainId]
    if not captainData or captainData.Crew.Captain ~= captainId then return false end
    
    for i, id in ipairs(captainData.Crew.Members) do
        if id == memberId then
            table.remove(captainData.Crew.Members, i)
            break
        end
    end
    
    print("[CrewSystem] Member removed from crew")
    return true
end

-- Increase crew bounty
function CrewSystem:IncreaseBounty(playerId, amount)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Crew then return false end
    
    playerData.Crew.Bounty = playerData.Crew.Bounty + amount
    print("[CrewSystem] Crew bounty increased to " .. playerData.Crew.Bounty)
    
    return true
end

-- Level up crew
function CrewSystem:LevelUpCrew(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Crew then return false end
    
    local cost = 5000 * playerData.Crew.Level
    if playerData.Money < cost then return false end
    
    playerData.Money = playerData.Money - cost
    playerData.Crew.Level = playerData.Crew.Level + 1
    
    print("[CrewSystem] Crew leveled up to " .. playerData.Crew.Level)
    return true
end

-- Get crew info
function CrewSystem:GetCrewInfo(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Crew then return nil end
    
    return playerData.Crew
end

_G.CrewSystem = CrewSystem
return CrewSystem