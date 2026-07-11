-- SkillTree.lua
-- Advanced skill and ability upgrade system

local SkillTree = {}

SkillTree.SkillTrees = {
    Warrior = {
        Name = "Warrior Tree",
        Description = "Master melee combat",
        Skills = {
            StrengthBoost = {Level = 1, Cost = 500, Effect = "Increase Strength by 5"},
            DefenseBoost = {Level = 1, Cost = 500, Effect = "Increase Defense by 3"},
            PowerAttack = {Level = 2, Cost = 1000, Effect = "Unlock Power Strike ability"},
            Berserk = {Level = 3, Cost = 2000, Effect = "Unlock Berserk mode"}
        }
    },
    Mage = {
        Name = "Mage Tree",
        Description = "Master magical abilities",
        Skills = {
            IntelligenceBoost = {Level = 1, Cost = 500, Effect = "Increase Intelligence by 5"},
            ManaRegenBoost = {Level = 1, Cost = 500, Effect = "Increase Mana Regen by 10%"},
            FireMastery = {Level = 2, Cost = 1000, Effect = "Unlock Fire abilities"},
            ManaShield = {Level = 3, Cost = 2000, Effect = "Convert mana to shield"}
        }
    },
    Rogue = {
        Name = "Rogue Tree",
        Description = "Master speed and evasion",
        Skills = {
            SpeedBoost = {Level = 1, Cost = 500, Effect = "Increase Speed by 5"},
            Evasion = {Level = 1, Cost = 500, Effect = "Increase dodge chance by 10%"},
            Backstab = {Level = 2, Cost = 1000, Effect = "Unlock Backstab ability"},
            ShadowClone = {Level = 3, Cost = 2000, Effect = "Create shadow clones"}
        }
    }
}

-- Learn skill
function SkillTree:LearnSkill(playerId, treeName, skillName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    local tree = self.SkillTrees[treeName]
    if not tree or not tree.Skills[skillName] then return false end
    
    local skill = tree.Skills[skillName]
    
    if playerData.Level < skill.Level then
        print("[SkillTree] Player level too low")
        return false
    end
    
    if playerData.Money < skill.Cost then
        print("[SkillTree] Not enough money")
        return false
    end
    
    if not playerData.Skills then
        playerData.Skills = {}
    end
    
    if playerData.Skills[skillName] then
        print("[SkillTree] Skill already learned")
        return false
    end
    
    playerData.Money = playerData.Money - skill.Cost
    playerData.Skills[skillName] = true
    
    print("[SkillTree] " .. playerData.Name .. " learned " .. skillName)
    return true
end

-- Get skill tree
function SkillTree:GetSkillTree(treeName)
    return self.SkillTrees[treeName]
end

-- Get all skill trees
function SkillTree:GetAllSkillTrees()
    local trees = {}
    for treeName, tree in pairs(self.SkillTrees) do
        table.insert(trees, {Name = treeName, Data = tree})
    end
    return trees
end

_G.SkillTree = SkillTree
print("[SkillTree] Skill tree system loaded")

return SkillTree