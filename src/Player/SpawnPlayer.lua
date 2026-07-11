-- SpawnPlayer.lua
-- Spawns player character with proper setup
-- Place in: StarterPlayer > StarterCharacterScripts

local Players = game:GetService("Players")
local character = script.Parent
local player = Players:FindFirstChild(character.Parent.Name)

if not player then
    player = Players.LocalPlayer
end

-- Wait for humanoid
local humanoid = character:WaitForChild("Humanoid")

print("[SpawnPlayer] " .. player.Name .. " spawned!")

-- Disable default animations
local animationScripts = character:FindFirstChild("Animate")
if animationScripts then
    animationScripts:Destroy()
end

-- Setup character
human oid.MaxHealth = 100
humanoid.Health = 100

print("[SpawnPlayer] Character setup complete")