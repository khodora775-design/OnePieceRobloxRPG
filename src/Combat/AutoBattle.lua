-- AutoBattle.lua
-- Automatic battle starter and enemy spawner
-- Place in: ServerScriptService

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local AutoBattle = {}
local battleCooldown = 10 -- Time between auto battles
local playerBattleTimers = {}

-- Auto-start battle with random enemy
local function TryStartBattle(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or playerData.CurrentBattle then
        return
    end
    
    if playerBattleTimers[playerId] and (tick() - playerBattleTimers[playerId]) < battleCooldown then
        return
    end
    
    local islandName = playerData.Location
    local island = _G.IslandManager.Islands[islandName]
    
    if not island or #island.Enemies == 0 then
        return
    end
    
    -- Spawn random enemy
    local enemyName = island.Enemies[math.random(1, #island.Enemies)]
    local enemyInfo = _G.EnemyAI:GetEnemyInfo(enemyName)
    
    if enemyInfo then
        _G.CombatSystem:StartEnemyBattle(playerId, enemyName, enemyInfo.Level)
        playerBattleTimers[playerId] = tick()
        print("[AutoBattle] Battle started for " .. playerData.Name .. " vs " .. enemyName)
    end
end

-- Update battles
RunService.Heartbeat:Connect(function()
    if not _G.PlayerData then return end
    
    for userId, playerData in pairs(_G.PlayerData) do
        if playerData and playerData.CurrentBattle then
            -- Auto-attack with random ability
            local abilities = {}
            for abilityName, _ in pairs(playerData.Abilities) do
                table.insert(abilities, abilityName)
            end
            
            if #abilities > 0 then
                local randomAbility = abilities[math.random(1, #abilities)]
                _G.CombatSystem:PlayerAttackEnemy(userId, randomAbility)
            end
        else
            -- Try to start new battle
            TryStartBattle(userId)
        end
    end
end)

print("[AutoBattle] Auto-battle system initialized")

return AutoBattle