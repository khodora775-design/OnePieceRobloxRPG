-- DataStore.lua
-- Persistent data saving and loading

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local DataStore = {}
local playerStore = DataStoreService:GetDataStore("OnePieceRPG_Players")
local globalStore = DataStoreService:GetDataStore("OnePieceRPG_Global")

-- Save player data
function DataStore:SavePlayer(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local success, err = pcall(function()
        playerStore:SetAsync("Player_" .. playerId, playerData)
    end)
    
    if success then
        print("[DataStore] Saved data for player " .. playerId)
        return true
    else
        print("[DataStore] Error saving player " .. playerId .. ": " .. err)
        return false
    end
end

-- Load player data
function DataStore:LoadPlayer(playerId)
    local success, data = pcall(function()
        return playerStore:GetAsync("Player_" .. playerId)
    end)
    
    if success and data then
        print("[DataStore] Loaded data for player " .. playerId)
        return data
    end
    
    return nil
end

-- Auto-save player data periodically
local function AutoSavePlayers()
    while true do
        wait(300) -- Save every 5 minutes
        
        if _G.PlayerData then
            for userId, _ in pairs(_G.PlayerData) do
                DataStore:SavePlayer(userId)
            end
        end
    end
end

-- Save on player leave
local function OnPlayerRemoving(player)
    DataStore:SavePlayer(player.UserId)
end

Players.PlayerRemoving:Connect(OnPlayerRemoving)

spawn(AutoSavePlayers)

_G.DataStore = DataStore
print("[DataStore] Data persistence system loaded")

return DataStore