-- BattleUI.lua
-- Battle interface during combat
-- Place in: StarterPlayer > StarterCharacterScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create Battle Screen
local battleGui = Instance.new("ScreenGui")
battleGui.Name = "BattleUI"
battleGui.ResetOnSpawn = false
battleGui.Enabled = false
battleGui.Parent = playerGui

-- Enemy Health Bar Background
local enemyHealthBg = Instance.new("Frame")
enemyHealthBg.Name = "EnemyHealthBg"
enemyHealthBg.Size = UDim2.new(0, 300, 0, 40)
enemyHealthBg.Position = UDim2.new(0.5, -150, 0, 50)
enemyHealthBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
enemyHealthBg.BorderSizePixel = 2
enemyHealthBg.BorderColor3 = Color3.fromRGB(255, 0, 0)
enemyHealthBg.Parent = battleGui

-- Enemy Health Bar
local enemyHealthBar = Instance.new("Frame")
enemyHealthBar.Name = "EnemyHealthBar"
enemyHealthBar.Size = UDim2.new(1, 0, 1, 0)
enemyHealthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
enemyHealthBar.BorderSizePixel = 0
enemyHealthBar.Parent = enemyHealthBg

-- Enemy Name
local enemyName = Instance.new("TextLabel")
enemyName.Name = "EnemyName"
enemyName.Size = UDim2.new(1, 0, 0, 30)
enemyName.Position = UDim2.new(0, 0, -1, 0)
enemyName.BackgroundTransparency = 1
enemyName.TextColor3 = Color3.fromRGB(255, 0, 0)
enemyName.TextScaled = true
enemyName.Text = "Enemy"
enemyName.Parent = enemyHealthBg

-- Battle Log
local battleLog = Instance.new("TextLabel")
battleLog.Name = "BattleLog"
battleLog.Size = UDim2.new(0, 400, 0, 200)
battleLog.Position = UDim2.new(0.5, -200, 0.5, -100)
battleLog.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
battleLog.BorderColor3 = Color3.fromRGB(255, 0, 0)
battleLog.BorderSizePixel = 2
battleLog.TextColor3 = Color3.fromRGB(255, 255, 255)
battleLog.TextScaled = false
battleLog.TextSize = 14
battleLog.TextWrapped = true
battleLog.Text = "Battle Started!\n"
battleLog.Parent = battleGui

-- Instructions
local instructions = Instance.new("TextLabel")
instructions.Name = "Instructions"
instructions.Size = UDim2.new(0, 400, 0, 100)
instructions.Position = UDim2.new(0.5, -200, 1, -150)
instructions.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
instructions.BorderColor3 = Color3.fromRGB(100, 100, 100)
instructions.BorderSizePixel = 1
instructions.TextColor3 = Color3.fromRGB(200, 200, 200)
instructions.TextScaled = false
instructions.TextSize = 12
instructions.TextWrapped = true
instructions.Text = "Q,W,E,R,F,X = Use Abilities | Space = Dash | H = Heal"
instructions.Parent = battleGui

-- Update battle UI
RunService.Heartbeat:Connect(function()
    if not _G.PlayerData or not _G.PlayerData[player.UserId] then
        return
    end
    
    local playerData = _G.PlayerData[player.UserId]
    
    if playerData.CurrentBattle then
        battleGui.Enabled = true
        
        local battle = playerData.CurrentBattle
        local enemy = battle.Enemy
        
        -- Update enemy health bar
        local healthPercent = math.max(0, enemy.Health / enemy.MaxHealth)
        enemyHealthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
        enemyName.Text = enemy.Name .. " (Level " .. enemy.Level .. ")"
        
        -- Update battle log
        battleLog.Text = string.format(
            "Round: %d\nYour HP: %d/%d\n%s HP: %d/%d\nDamage Dealt: %d\nDamage Taken: %d",
            battle.Rounds,
            math.floor(playerData.Health),
            playerData.MaxHealth,
            enemy.Name,
            math.floor(enemy.Health),
            enemy.MaxHealth,
            math.floor(battle.PlayerDamageDealt),
            math.floor(battle.EnemyDamageDealt)
        )
        
        -- Check if battle is over
        if playerData.Health <= 0 or enemy.Health <= 0 then
            wait(2)
            battleGui.Enabled = false
        end
    else
        battleGui.Enabled = false
    end
end)

print("[BattleUI] Battle UI loaded!")