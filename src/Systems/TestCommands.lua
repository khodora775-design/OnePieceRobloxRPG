-- TestCommands.lua
-- Test commands for development
-- Place in: ServerScriptService

local Players = game:GetService("Players")

-- Wait for game to initialize
wait(2)

local function PrintGameStatus()
    print("\n" .. string.rep("=", 50))
    print("GAME STATUS")
    print(string.rep("=", 50))
    
    if _G.PlayerData then
        for userId, playerData in pairs(_G.PlayerData) do
            if playerData then
                print("\nPlayer: " .. playerData.Name)
                print("  Level: " .. playerData.Level)
                print("  Health: " .. math.floor(playerData.Health) .. "/" .. playerData.MaxHealth)
                print("  Mana: " .. math.floor(playerData.Mana) .. "/" .. playerData.MaxMana)
                print("  Money: $" .. playerData.Money)
                print("  Experience: " .. playerData.Experience .. "/100")
                print("  Abilities: " .. (#playerData.Abilities > 0 and table.concat(playerData.Abilities, ", ") or "None"))
                print("  Location: " .. playerData.Location)
            end
        end
    end
    
    print("\n" .. string.rep("=", 50) .. "\n")
end

-- Available test commands
print("\n[TEST COMMANDS] Available commands:")
print("  _G.TestCommand:GiveAbility(userId, 'Fireball')")
print("  _G.TestCommand:GiveExperience(userId, 500)")
print("  _G.TestCommand:GiveMoney(userId, 1000)")
print("  _G.TestCommand:StartBattle(userId, 'Goblin', 1)")
print("  _G.TestCommand:PrintStatus()")
print("  _G.TestCommand:LearnAllAbilities(userId)")
print("  _G.TestCommand:LevelUp(userId, 5)\n")

local TestCommand = {}

function TestCommand:GiveAbility(userId, abilityName)
    if _G.AbilitySystem then
        _G.AbilitySystem:LearnAbility(userId, abilityName)
    end
end

function TestCommand:GiveExperience(userId, amount)
    if _G.EconomySystem then
        _G.EconomySystem:AddExperience(userId, amount, "Test Command")
    end
end

function TestCommand:GiveMoney(userId, amount)
    if _G.EconomySystem then
        _G.EconomySystem:AddMoney(userId, amount, "Test Command")
    end
end

function TestCommand:StartBattle(userId, enemyName, level)
    if _G.CombatSystem then
        _G.CombatSystem:StartEnemyBattle(userId, enemyName, level)
    end
end

function TestCommand:PrintStatus()
    PrintGameStatus()
end

function TestCommand:LearnAllAbilities(userId)
    if _G.AbilitySystem then
        for abilityName, _ in pairs(_G.AbilitySystem.Abilities) do
            _G.AbilitySystem:LearnAbility(userId, abilityName)
        end
    end
end

function TestCommand:LevelUp(userId, levels)
    if _G.EconomySystem then
        for i = 1, levels do
            _G.EconomySystem:AddExperience(userId, 100, "Level Up Test")
        end
    end
end

_G.TestCommand = TestCommand