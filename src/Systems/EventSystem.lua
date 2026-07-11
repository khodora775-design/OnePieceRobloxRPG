-- EventSystem.lua
-- Special events and seasonal content

local EventSystem = {}
local currentEvents = {}

EventSystem.AvailableEvents = {
    DoubleXP = {
        Name = "Double Experience Weekend",
        Type = "Seasonal",
        Duration = 172800, -- 2 days
        Multiplier = 2.0,
        Description = "Earn double experience!"
    },
    BossRush = {
        Name = "Boss Rush Challenge",
        Type = "Seasonal",
        Duration = 86400, -- 1 day
        BossSpawns = 10,
        RewardMultiplier = 1.5,
        Description = "Defeat 10 bosses in a row!"
    },
    PvPTournament = {
        Name = "PvP Tournament",
        Type = "Seasonal",
        Duration = 604800, -- 1 week
        Prize = 50000,
        Description = "Compete against other players!"
    },
    TreasureHunt = {
        Name = "Treasure Hunt",
        Type = "Seasonal",
        Duration = 86400,
        TreasureSpawns = 20,
        Description = "Find hidden treasure across the islands!"
    }
}

-- Start event
function EventSystem:StartEvent(eventName)
    local eventData = self.AvailableEvents[eventName]
    if not eventData then return false end
    
    if currentEvents[eventName] then
        print("[EventSystem] Event already running")
        return false
    end
    
    currentEvents[eventName] = {
        Name = eventName,
        StartTime = tick(),
        Duration = eventData.Duration,
        Active = true
    }
    
    print("[EventSystem] Event started: " .. eventData.Name)
    return true
end

-- End event
function EventSystem:EndEvent(eventName)
    if currentEvents[eventName] then
        currentEvents[eventName].Active = false
        print("[EventSystem] Event ended: " .. eventName)
        return true
    end
    return false
end

-- Get active events
function EventSystem:GetActiveEvents()
    local active = {}
    for eventName, event in pairs(currentEvents) do
        if event.Active then
            table.insert(active, event)
        end
    end
    return active
end

-- Get event multiplier
function EventSystem:GetEventMultiplier(multiplierType)
    local multiplier = 1.0
    
    for eventName, event in pairs(currentEvents) do
        if event.Active then
            local eventData = self.AvailableEvents[eventName]
            if eventData and eventData.Multiplier then
                multiplier = multiplier * eventData.Multiplier
            end
        end
    end
    
    return multiplier
end

_G.EventSystem = EventSystem
print("[EventSystem] Event system loaded")

return EventSystem