-- TravelSystem.lua
-- Handles island travel and world navigation

local TravelSystem = {}

-- Quick travel to island
function TravelSystem:TravelTo(playerId, islandName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if _G.IslandManager then
        return _G.IslandManager:TravelToIsland(playerId, islandName)
    end
    
    return false
end

-- Get all islands available to player
function TravelSystem:GetAvailableIslands(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return {} end
    
    local available = {}
    
    if _G.IslandManager then
        for islandName, island in pairs(_G.IslandManager.Islands) do
            if playerData.Level >= island.Level then
                table.insert(available, {Name = islandName, Data = island})
            end
        end
    end
    
    return available
end

print("[TravelSystem] Travel system loaded")

_G.TravelSystem = TravelSystem
return TravelSystem