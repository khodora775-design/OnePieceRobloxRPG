-- One Piece RPG Configuration
-- Centralized settings for the entire game

local Config = {}

-- Player Settings
Config.Player = {
    StartingLevel = 1,
    StartingHealth = 100,
    StartingMana = 50,
    StartingMoney = 0,
    HealthPerLevel = 20,
    ManaPerLevel = 10,
    BaseStats = {
        Strength = 10,
        Defense = 5,
        Speed = 10,
        Intelligence = 10
    },
    ExperiencePerLevel = 100
}

-- Ability Settings
Config.Abilities = {
    MaxAbilities = 6,
    BaseAbilityDamage = 25,
    ManaCostMultiplier = 1.0,
    CooldownMultiplier = 1.0,
    UpgradeCostPerLevel = 500
}

-- Economy Settings
Config.Economy = {
    MoneyPerKill = 50,
    MoneyPerQuest = 500,
    MoneyPerMission = 1000,
    ShopPriceMultiplier = 1.0
}

-- Combat Settings
Config.Combat = {
    AutoCombat = false,
    PvPEnabled = true,
    DamageScale = 1.0,
    CriticalChance = 0.15,
    CriticalDamage = 1.5
}

-- World Settings
Config.World = {
    MaxPlayers = 100,
    DayNightCycle = true,
    CycleDuration = 1200,
    WeatherEnabled = true
}

-- Difficulty Settings
Config.Difficulty = {
    Easy = {DamageMultiplier = 0.7, HealthMultiplier = 0.7, RewardMultiplier = 1.0},
    Normal = {DamageMultiplier = 1.0, HealthMultiplier = 1.0, RewardMultiplier = 1.0},
    Hard = {DamageMultiplier = 1.5, HealthMultiplier = 1.5, RewardMultiplier = 1.5},
    Extreme = {DamageMultiplier = 2.0, HealthMultiplier = 2.0, RewardMultiplier = 2.0}
}

return Config