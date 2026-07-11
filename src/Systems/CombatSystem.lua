-- CombatSystem.lua
-- Handles all combat mechanics, damage calculation, and battles

local Config = require(game.ServerScriptService:WaitForChild("config"))
local CombatSystem = {}

-- Calculate damage with all multipliers
function CombatSystem:CalculateDamage(attacker, ability, defenderDefense)
    local damage = ability.Damage or 0
    local strengthBonus = attacker.Stats.Strength * 0.5
    local levelBonus = attacker.Level * 1.5
    
    -- Add critical hit chance
    local isCritical = false
    if math.random() < Config.Combat.CriticalChance then
        isCritical = true
        damage = damage * Config.Combat.CriticalDamage
    end
    
    -- Calculate total damage
    local totalDamage = (damage + strengthBonus + levelBonus) * Config.Combat.DamageScale
    
    -- Apply defense reduction
    local defenseReduction = defenderDefense * 0.4
    totalDamage = math.max(1, totalDamage - defenseReduction)
    
    return math.floor(totalDamage), isCritical
end

-- Attack another player
function CombatSystem:PlayerAttackPlayer(attackerId, defenderId, abilityName)
    local attacker = _G.PlayerData[attackerId]
    local defender = _G.PlayerData[defenderId]
    
    if not attacker or not defender then return false end
    
    local ability = _G.AbilitySystem.Abilities[abilityName]
    if not ability then return false end
    
    local damage, isCritical = self:CalculateDamage(attacker, ability, defender.Stats.Defense)
    
    local PlayerManager = _G.PlayerManager
    if PlayerManager then
        PlayerManager:DamagePlayer(defenderId, damage)
    end
    
    print("[CombatSystem] " .. attacker.Name .. " attacked " .. defender.Name .. " for " .. damage .. " damage" .. (isCritical and " (CRITICAL!)" or ""))
    
    return {
        Success = true,
        Damage = damage,
        Critical = isCritical,
        DefenderHealth = defender.Health
    }
end

-- Start enemy encounter
function CombatSystem:StartEnemyBattle(playerId, enemyName, enemyLevel)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local enemy = {
        Name = enemyName,
        Level = enemyLevel,
        Health = 50 * enemyLevel,
        MaxHealth = 50 * enemyLevel,
        Damage = 10 * enemyLevel,
        Defense = 3 * enemyLevel,
        Speed = 8,
        Experience = 100 * enemyLevel
    }
    
    playerData.CurrentBattle = {
        Enemy = enemy,
        BattleActive = true,
        Rounds = 0,
        PlayerDamageDealt = 0,
        EnemyDamageDealt = 0
    }
    
    print("[CombatSystem] " .. playerData.Name .. " encountered " .. enemyName .. " (Level " .. enemyLevel .. ")")
    
    return true
end

-- Player attacks enemy in battle
function CombatSystem:PlayerAttackEnemy(playerId, abilityName)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.CurrentBattle then return false end
    
    local ability = _G.AbilitySystem.Abilities[abilityName]
    if not ability then return false end
    
    local battle = playerData.CurrentBattle
    local enemy = battle.Enemy
    
    -- Calculate player damage
    local playerDamage, isCritical = self:CalculateDamage(playerData, ability, enemy.Defense)
    
    -- Apply to enemy
    enemy.Health = math.max(0, enemy.Health - playerDamage)
    battle.PlayerDamageDealt = battle.PlayerDamageDealt + playerDamage
    
    print("[CombatSystem] " .. playerData.Name .. " dealt " .. playerDamage .. " damage to " .. enemy.Name .. (isCritical and " (CRITICAL!)" or ""))
    
    -- Check if enemy defeated
    if enemy.Health <= 0 then
        print("[CombatSystem] " .. enemy.Name .. " defeated!")
        return self:EndBattle(playerId, true)
    end
    
    -- Enemy counter attack
    local enemyDamage = enemy.Damage * (0.8 + math.random() * 0.4)
    local PlayerManager = _G.PlayerManager
    if PlayerManager then
        PlayerManager:DamagePlayer(playerId, enemyDamage)
    end
    
    battle.EnemyDamageDealt = battle.EnemyDamageDealt + enemyDamage
    battle.Rounds = battle.Rounds + 1
    
    print("[CombatSystem] " .. enemy.Name .. " dealt " .. math.floor(enemyDamage) .. " damage back")
    
    -- Check if player defeated
    if playerData.Health <= 0 then
        print("[CombatSystem] " .. playerData.Name .. " was defeated!")
        playerData.Health = playerData.MaxHealth * 0.5 -- Revive at half health
        return self:EndBattle(playerId, false)
    end
    
    return {Success = true, PlayerHealth = playerData.Health, EnemyHealth = enemy.Health}
end

-- End battle and distribute rewards
function CombatSystem:EndBattle(playerId, playerWon)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.CurrentBattle then return false end
    
    local battle = playerData.CurrentBattle
    local enemy = battle.Enemy
    
    local reward = {Experience = 0, Money = 0}
    
    if playerWon then
        reward.Experience = enemy.Experience
        reward.Money = 50 * enemy.Level
        
        local EconomySystem = _G.EconomySystem
        local PlayerManager = _G.PlayerManager
        
        if EconomySystem then
            EconomySystem:AddMoney(playerId, reward.Money, "Enemy Defeated")
            EconomySystem:AddExperience(playerId, reward.Experience, "Battle Victory")
        end
        
        print("[CombatSystem] Battle won! Gained " .. reward.Experience .. " XP and $" .. reward.Money)
    else
        print("[CombatSystem] Battle lost.")
    end
    
    playerData.CurrentBattle = nil
    
    return {Won = playerWon, Rewards = reward}
end

-- Get battle status
function CombatSystem:GetBattleStatus(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.CurrentBattle then
        return {InBattle = false}
    end
    
    local battle = playerData.CurrentBattle
    return {
        InBattle = true,
        PlayerHealth = playerData.Health,
        PlayerMaxHealth = playerData.MaxHealth,
        EnemyName = battle.Enemy.Name,
        EnemyHealth = battle.Enemy.Health,
        EnemyMaxHealth = battle.Enemy.MaxHealth,
        Rounds = battle.Rounds
    }
end

_G.CombatSystem = CombatSystem
return CombatSystem