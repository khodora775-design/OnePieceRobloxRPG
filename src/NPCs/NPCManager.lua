-- NPCManager.lua
-- Manages all NPCs in the world

local NPCManager = {}
local NPCData = {}

-- Define NPCs
NPCManager.NPCs = {
    VillageTrainer = {
        Name = "Village Trainer",
        Location = "Starting Village",
        Role = "Trainer",
        Dialog = "Welcome! Train hard and become stronger!",
        Quests = {"GetStronger", "LearnAbility"},
        Services = {"Training", "AbilityShop"}
    },
    Merchant = {
        Name = "Merchant",
        Location = "Village Square",
        Role = "Shopkeeper",
        Dialog = "Welcome to my shop! Buy what you need.",
        Services = {"Shop", "Trading"}
    },
    BanditLeader = {
        Name = "Bandit Leader",
        Location = "Bandit Camp",
        Role = "Boss",
        Dialog = "You dare challenge me?",
        Health = 200,
        Level = 10,
        Damage = 30
    },
    QuestGiver = {
        Name = "Quest Giver",
        Location = "Guild Hall",
        Role = "QuestGiver",
        Dialog = "We have important missions for you.",
        Quests = {"FindTheMapPiece", "DefeatBanditLeader"}
    }
}

-- Interact with NPC
function NPCManager:InteractWithNPC(playerId, npcName)
    local playerData = _G.PlayerData[playerId]
    local npc = self.NPCs[npcName]
    
    if not playerData or not npc then return false end
    
    print("[NPCManager] " .. playerData.Name .. " interacted with " .. npc.Name)
    print("[NPCManager] NPC says: " .. npc.Dialog)
    
    return {
        NPC = npc.Name,
        Dialog = npc.Dialog,
        Services = npc.Services,
        Quests = npc.Quests
    }
end

-- Get NPC info
function NPCManager:GetNPCInfo(npcName)
    return self.NPCs[npcName]
end

-- List all NPCs
function NPCManager:GetAllNPCs()
    local npcList = {}
    for name, npc in pairs(self.NPCs) do
        table.insert(npcList, {ID = name, Data = npc})
    end
    return npcList
end

_G.NPCManager = NPCManager
return NPCManager