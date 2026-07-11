-- IslandManager.lua
-- Manages islands, locations, and world zones

local IslandManager = {}

-- Define islands
IslandManager.Islands = {
    StartingVillage = {
        Name = "Starting Village",
        Description = "A peaceful village where adventurers begin their journey",
        Level = 1,
        Enemies = {},
        NPCs = {"VillageTrainer", "Merchant"},
        Items = {"HealthPotion", "ManaPotion"}
    },
    GreenForest = {
        Name = "Green Forest",
        Description = "A lush forest filled with weak monsters",
        Level = 3,
        Enemies = {"Goblin", "WildBoar", "TreeMonster"},
        NPCs = {},
        Items = {"Herb", "Wood", "Treasure"}
    },
    MountainPass = {
        Name = "Mountain Pass",
        Description = "A dangerous mountain with strong enemies",
        Level = 8,
        Enemies = {"OrcWarrior", "StoneBeast", "FireDemon"},
        NPCs = {"QuestGiver"},
        Items = {"Ore", "Crystal", "HighTreasure"}
    },
    BanditCamp = {
        Name = "Bandit Camp",
        Description = "A hideout of dangerous bandits",
        Level = 10,
        Boss = "BanditLeader",
        NPCs = {},
        Items = {"MapPiece", "GoldCoin"}
    },
    DarkCastle = {
        Name = "Dark Castle",
        Description = "An ancient castle filled with dark forces",
        Level = 20,
        Boss = "DarkLord",
        Enemies = {"DarkKnight", "Wraith", "Demon"},
        NPCs = {},
        Items = {"LegendaryWeapon", "AncientTome"}
    }
}

-- Get island info
function IslandManager:GetIslandInfo(islandName)
    return self.Islands[islandName]
end

-- Travel to island
function IslandManager:TravelToIsland(playerId, islandName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local island = self.Islands[islandName]
    if not island then return false end
    
    if playerData.Level < island.Level then
        print("[IslandManager] Player level too low. Requires level " .. island.Level)
        return false
    end
    
    playerData.Location = islandName
    print("[IslandManager] " .. playerData.Name .. " traveled to " .. island.Name)
    
    return true
end

-- List all islands
function IslandManager:GetAllIslands()
    local islands = {}
    for name, island in pairs(self.Islands) do
        table.insert(islands, {ID = name, Data = island})
    end
    return islands
end

-- Spawn enemy on island
function IslandManager:SpawnRandomEnemy(islandName)
    local island = self.Islands[islandName]
    if not island or #island.Enemies == 0 then return nil end
    
    local enemyName = island.Enemies[math.random(1, #island.Enemies)]
    return enemyName
end

_G.IslandManager = IslandManager
return IslandManager