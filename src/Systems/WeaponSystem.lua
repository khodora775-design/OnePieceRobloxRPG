-- WeaponSystem.lua
-- Complete weapon system with 30+ swords and weapons

local WeaponSystem = {}

WeaponSystem.Weapons = {
    -- Common Swords
    IronSword = {Name = "Iron Sword", Type = "Sword", Rarity = "Common", Damage = 15, AttackSpeed = 1.0, Description = "Basic iron sword"},
    SteelSword = {Name = "Steel Sword", Type = "Sword", Rarity = "Uncommon", Damage = 25, AttackSpeed = 1.1, Description = "Steel blade"},
    
    -- Rare Swords
    KatanaBlue = {Name = "Blue Katana", Type = "Sword", Rarity = "Rare", Damage = 40, AttackSpeed = 1.3, Description = "Blue steel katana"},
    KatanaGreen = {Name = "Green Katana", Type = "Sword", Rarity = "Rare", Damage = 42, AttackSpeed = 1.25, Description = "Green leaf sword"},
    KatanaBlack = {Name = "Black Katana", Type = "Sword", Rarity = "Rare", Damage = 45, AttackSpeed = 1.2, Description = "Dark black blade"},
    KatanaRed = {Name = "Red Katana", Type = "Sword", Rarity = "Rare", Damage = 43, AttackSpeed = 1.35, Description = "Crimson red sword"},
    
    -- Epic Swords
    Wado = {Name = "Wado Ichimonji", Type = "Sword", Rarity = "Epic", Damage = 60, AttackSpeed = 1.4, Description = "Legendary white blade"},
    Sandai = {Name = "Sandai Kitetsu", Type = "Sword", Rarity = "Epic", Damage = 55, AttackSpeed = 1.45, Description = "Cursed steel sword"},
    Shusui = {Name = "Shusui", Type = "Sword", Rarity = "Epic", Damage = 65, AttackSpeed = 1.35, Description = "Black blade of legend"},
    
    -- Legendary Swords
    Enma = {Name = "Enma", Type = "Sword", Rarity = "Legendary", Damage = 85, AttackSpeed = 1.5, Description = "Legendary demon blade"},
    KingOfHell = {Name = "King of Hell", Type = "Sword", Rarity = "Legendary", Damage = 95, AttackSpeed = 1.45, Description = "Ultimate legendary sword"},
    
    -- Melee Weapons
    Nunchaku = {Name = "Nunchaku", Type = "Melee", Rarity = "Rare", Damage = 35, AttackSpeed = 1.5, Description = "Double barreled melee"},
    Tonfa = {Name = "Tonfa", Type = "Melee", Rarity = "Uncommon", Damage = 28, AttackSpeed = 1.4, Description = "Japanese tonfa"},
    Glaive = {Name = "Glaive", Type = "Melee", Rarity = "Epic", Damage = 70, AttackSpeed = 1.2, Description = "Long polearm weapon"},
    
    -- Axes
    IronAxe = {Name = "Iron Axe", Type = "Axe", Rarity = "Common", Damage = 30, AttackSpeed = 0.9, Description = "Heavy iron axe"},
    CrystalAxe = {Name = "Crystal Axe", Type = "Axe", Rarity = "Rare", Damage = 50, AttackSpeed = 1.0, Description = "Crystal infused axe"},
    DemonAxe = {Name = "Demon Axe", Type = "Axe", Rarity = "Epic", Damage = 75, AttackSpeed = 0.95, Description = "Cursed demon axe"},
    
    -- Spears
    WoodenSpear = {Name = "Wooden Spear", Type = "Spear", Rarity = "Common", Damage = 20, AttackSpeed = 1.1, Description = "Basic wooden spear"},
    IronSpear = {Name = "Iron Spear", Type = "Spear", Rarity = "Uncommon", Damage = 35, AttackSpeed = 1.2, Description = "Metal spear"},
    GoldenSpear = {Name = "Golden Spear", Type = "Spear", Rarity = "Rare", Damage = 55, AttackSpeed = 1.15, Description = "Golden legendary spear"},
    SoulSpear = {Name = "Soul Spear", Type = "Spear", Rarity = "Epic", Damage = 80, AttackSpeed = 1.25, Description = "Spear imbued with souls"},
    
    -- Guns & Ranged
    Pistol = {Name = "Pistol", Type = "Gun", Rarity = "Common", Damage = 25, AttackSpeed = 1.3, Description = "Basic pistol"},
    Rifle = {Name = "Rifle", Type = "Gun", Rarity = "Uncommon", Damage = 40, AttackSpeed = 1.0, Description = "Long range rifle"},
    IceGun = {Name = "Ice Gun", Type = "Gun", Rarity = "Rare", Damage = 50, AttackSpeed = 1.2, Description = "Freezing gun"},
    RapidGun = {Name = "Rapid Gun", Type = "Gun", Rarity = "Epic", Damage = 65, AttackSpeed = 1.8, Description = "Fast firing gun"},
    
    -- Bows
    WoodenBow = {Name = "Wooden Bow", Type = "Bow", Rarity = "Common", Damage = 22, AttackSpeed = 1.2, Description = "Basic wooden bow"},
    ElvenBow = {Name = "Elven Bow", Type = "Bow", Rarity = "Rare", Damage = 52, AttackSpeed = 1.4, Description = "Elven crafted bow"},
    DarkBow = {Name = "Dark Bow", Type = "Bow", Rarity = "Epic", Damage = 75, AttackSpeed = 1.35, Description = "Shadowy dark bow"},
    
    -- Unique Weapons
    Scythe = {Name = "Scythe", Type = "Unique", Rarity = "Epic", Damage = 70, AttackSpeed = 1.1, Description = "Grim reaper scythe"},
    Whip = {Name = "Whip", Type = "Unique", Rarity = "Rare", Damage = 45, AttackSpeed = 1.6, Description = "Long whip weapon"},
    Chain = {Name = "Chain", Type = "Unique", Rarity = "Uncommon", Damage = 35, AttackSpeed = 1.4, Description = "Chain weapon"}
}

-- Equip weapon
function WeaponSystem:EquipWeapon(playerId, weaponName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local weapon = self.Weapons[weaponName]
    if not weapon then
        print("[WeaponSystem] Weapon not found: " .. weaponName)
        return false
    end
    
    playerData.EquippedWeapon = weapon
    playerData.Stats.Strength = playerData.Stats.Strength + (weapon.Damage * 0.5)
    
    print("[WeaponSystem] " .. playerData.Name .. " equipped " .. weapon.Name)
    return true
end

-- Get weapon info
function WeaponSystem:GetWeaponInfo(weaponName)
    return self.Weapons[weaponName]
end

-- Get all weapons
function WeaponSystem:GetAllWeapons()
    local weapons = {}
    for name, weapon in pairs(self.Weapons) do
        table.insert(weapons, {ID = name, Data = weapon})
    end
    return weapons
end

_G.WeaponSystem = WeaponSystem
print("[WeaponSystem] " .. #WeaponSystem:GetAllWeapons() .. " weapons loaded!")

return WeaponSystem