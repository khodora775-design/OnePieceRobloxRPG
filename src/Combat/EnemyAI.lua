-- EnemyAI.lua
-- Manages enemy AI and spawning

local EnemyAI = {}

-- Define enemies
EnemyAI.Enemies = {
    Goblin = {Name = "Goblin", Level = 1, Health = 30, Damage = 8, Defense = 2, Experience = 50, Money = 25},
    WildBoar = {Name = "Wild Boar", Level = 2, Health = 45, Damage = 12, Defense = 3, Experience = 75, Money = 40},
    TreeMonster = {Name = "Tree Monster", Level = 3, Health = 60, Damage = 15, Defense = 5, Experience = 100, Money = 60},
    OrcWarrior = {Name = "Orc Warrior", Level = 5, Health = 100, Damage = 25, Defense = 8, Experience = 200, Money = 150},
    StoneBeast = {Name = "Stone Beast", Level = 7, Health = 150, Damage = 30, Defense = 12, Experience = 300, Money = 250},
    FireDemon = {Name = "Fire Demon", Level = 8, Health = 180, Damage = 40, Defense = 10, Experience = 400, Money = 350},
    DarkKnight = {Name = "Dark Knight", Level = 15, Health = 250, Damage = 50, Defense = 20, Experience = 800, Money = 800},
    Wraith = {Name = "Wraith", Level = 18, Health = 200, Damage = 60, Defense = 15, Experience = 1000, Money = 1000},
    Demon = {Name = "Demon", Level = 20, Health = 300, Damage = 70, Defense = 25, Experience = 1500, Money = 1500}
}

-- Get random enemy for area
function EnemyAI:GetRandomEnemyForArea(areaLevel)
    local validEnemies = {}
    
    for _, enemy in pairs(self.Enemies) do
        if enemy.Level <= areaLevel + 3 and enemy.Level >= areaLevel - 2 then
            table.insert(validEnemies, enemy)
        end
    end
    
    if #validEnemies == 0 then
        return self.Enemies.Goblin
    end
    
    return validEnemies[math.random(1, #validEnemies)]
end

-- Get enemy info
function EnemyAI:GetEnemyInfo(enemyName)
    return self.Enemies[enemyName]
end

-- Boss encounters
EnemyAI.Bosses = {
    BanditLeader = {Name = "Bandit Leader", Level = 10, Health = 300, Damage = 50, Defense = 15, Experience = 2000, Money = 5000, Drops = {"BanditLoot"}},
    DarkLord = {Name = "Dark Lord", Level = 25, Health = 1000, Damage = 100, Defense = 40, Experience = 5000, Money = 10000, Drops = {"LegendaryWeapon"}}
}

-- Get boss info
function EnemyAI:GetBossInfo(bossName)
    return self.Bosses[bossName]
end

_G.EnemyAI = EnemyAI
return EnemyAI