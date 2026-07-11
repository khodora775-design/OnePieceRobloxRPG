-- PvPArena.lua
-- Player vs Player combat system

local PvPArena = {}
local activeDuels = {}

-- Challenge another player
function PvPArena:ChallengePlayer(playerId, targetPlayerId)
    local player = _G.PlayerData[playerId]
    local target = _G.PlayerData[targetPlayerId]
    
    if not player or not target then return false end
    if player.CurrentBattle or target.CurrentBattle then
        print("[PvPArena] One or both players are already in battle")
        return false
    end
    
    -- Create duel
    local duelId = playerId .. "_" .. targetPlayerId .. "_" .. tick()
    activeDuels[duelId] = {
        Player1 = playerId,
        Player2 = targetPlayerId,
        Health1 = player.Health,
        Health2 = target.Health,
        Damage1 = 0,
        Damage2 = 0,
        Winner = nil,
        Active = true
    }
    
    print("[PvPArena] Duel started: " .. player.Name .. " vs " .. target.Name)
    return duelId
end

-- Attack in PvP
function PvPArena:AttackPlayer(attacker, defender, abilityName)
    local attackerData = _G.PlayerData[attacker]
    local defenderData = _G.PlayerData[defender]
    
    if not attackerData or not defenderData then return false end
    
    local ability = _G.AbilitySystem.Abilities[abilityName]
    if not ability then return false end
    
    local damage, isCritical = _G.CombatSystem:CalculateDamage(attackerData, ability, defenderData.Stats.Defense)
    
    defenderData.Health = math.max(0, defenderData.Health - damage)
    
    print("[PvPArena] " .. attackerData.Name .. " dealt " .. damage .. " damage to " .. defenderData.Name)
    
    return {Damage = damage, Critical = isCritical, DefenderHealth = defenderData.Health}
end

-- End duel
function PvPArena:EndDuel(duelId, winnerId)
    local duel = activeDuels[duelId]
    if not duel then return false end
    
    local winnerData = _G.PlayerData[winnerId]
    local loserData = _G.PlayerData[winnerId == duel.Player1 and duel.Player2 or duel.Player1]
    
    if winnerData then
        winnerData.Bounty = winnerData.Bounty + 100
    end
    
    duel.Active = false
    duel.Winner = winnerId
    
    print("[PvPArena] Duel ended. Winner: " .. winnerData.Name)
    return true
end

-- Get active duels
function PvPArena:GetActiveDuels()
    return activeDuels
end

_G.PvPArena = PvPArena
print("[PvPArena] PvP Arena system loaded")

return PvPArena