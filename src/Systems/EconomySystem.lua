-- EconomySystem.lua
-- Manages currency, shops, and economic transactions

local Config = require(game.ServerScriptService:WaitForChild("config"))
local EconomySystem = {}

-- Shop items database
EconomySystem.ShopItems = {
    -- Potions
    HealthPotion = {Name = "Health Potion", Price = 100, Type = "Consumable", Effect = "Heal 30 HP", Value = 30},
    ManaPotion = {Name = "Mana Potion", Price = 150, Type = "Consumable", Effect = "Restore 40 Mana", Value = 40},
    SuperPotion = {Name = "Super Potion", Price = 500, Type = "Consumable", Effect = "Heal 100 HP", Value = 100},
    
    -- Equipment
    IronSword = {Name = "Iron Sword", Price = 300, Type = "Weapon", AttackBonus = 15},
    SteelSword = {Name = "Steel Sword", Price = 800, Type = "Weapon", AttackBonus = 30},
    LeatherArmor = {Name = "Leather Armor", Price = 400, Type = "Armor", DefenseBonus = 5},
    IronArmor = {Name = "Iron Armor", Price = 1000, Type = "Armor", DefenseBonus = 10},
    
    -- Ability Books
    FireballBook = {Name = "Fireball Spell Book", Price = 500, Type = "Ability", Ability = "Fireball"},
    IceBlockBook = {Name = "Ice Block Spell Book", Price = 600, Type = "Ability", Ability = "IceBlock"},
    HealBook = {Name = "Heal Spell Book", Price = 400, Type = "Ability", Ability = "Heal"}
}

-- Add money to player
function EconomySystem:AddMoney(playerId, amount, reason)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    playerData.Money = playerData.Money + amount
    reason = reason or "Unknown"
    print("[EconomySystem] " .. playerData.Name .. " earned $" .. amount .. " (" .. reason .. "). Total: $" .. playerData.Money)
    
    return true
end

-- Spend money
function EconomySystem:SpendMoney(playerId, amount, reason)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if playerData.Money < amount then
        print("[EconomySystem] Not enough money for " .. reason)
        return false
    end
    
    playerData.Money = playerData.Money - amount
    print("[EconomySystem] " .. playerData.Name .. " spent $" .. amount .. " (" .. reason .. "). Total: $" .. playerData.Money)
    
    return true
end

-- Give experience
function EconomySystem:AddExperience(playerId, amount, reason)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local PlayerManager = _G.PlayerManager
    if PlayerManager then
        reason = reason or "Unknown"
        print("[EconomySystem] " .. playerData.Name .. " gained " .. amount .. " XP (" .. reason .. ")")
        return PlayerManager:AddExperience(playerId, amount)
    end
    
    return false
end

-- Purchase item from shop
function EconomySystem:BuyItem(playerId, itemName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local item = self.ShopItems[itemName]
    if not item then
        print("[EconomySystem] Item not found: " .. itemName)
        return false
    end
    
    if playerData.Money < item.Price then
        print("[EconomySystem] " .. playerData.Name .. " cannot afford " .. itemName)
        return false
    end
    
    playerData.Money = playerData.Money - item.Price
    
    -- Add item to inventory
    if not playerData.Inventory then
        playerData.Inventory = {}
    end
    
    if not playerData.Inventory[itemName] then
        playerData.Inventory[itemName] = 0
    end
    
    playerData.Inventory[itemName] = playerData.Inventory[itemName] + 1
    
    print("[EconomySystem] " .. playerData.Name .. " purchased " .. itemName .. " for $" .. item.Price)
    
    return true
end

-- Use consumable item
function EconomySystem:UseItem(playerId, itemName)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Inventory or playerData.Inventory[itemName] == nil or playerData.Inventory[itemName] <= 0 then
        print("[EconomySystem] Item not in inventory")
        return false
    end
    
    local item = self.ShopItems[itemName]
    if not item then return false end
    
    local PlayerManager = _G.PlayerManager
    
    -- Apply item effects
    if item.Type == "Consumable" then
        if string.find(item.Effect, "Heal") then
            if PlayerManager then
                PlayerManager:HealPlayer(playerId, item.Value)
            end
        elseif string.find(item.Effect, "Mana") then
            if PlayerManager then
                PlayerManager:RestoreMana(playerId, item.Value)
            end
        end
    end
    
    playerData.Inventory[itemName] = playerData.Inventory[itemName] - 1
    print("[EconomySystem] " .. playerData.Name .. " used " .. itemName)
    
    return true
end

-- Get shop items list
function EconomySystem:GetShopItems()
    local items = {}
    for name, item in pairs(self.ShopItems) do
        table.insert(items, {ItemId = name, Data = item})
    end
    return items
end

-- Get player money
function EconomySystem:GetMoney(playerId)
    local playerData = _G.PlayerData[playerId]
    if playerData then
        return playerData.Money
    end
    return 0
end

-- Get player inventory
function EconomySystem:GetInventory(playerId)
    local playerData = _G.PlayerData[playerId]
    if playerData and playerData.Inventory then
        return playerData.Inventory
    end
    return {}
end

_G.EconomySystem = EconomySystem
return EconomySystem