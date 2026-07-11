-- NotificationSystem.lua
-- In-game notifications and alerts

local NotificationSystem = {}

-- Send notification
function NotificationSystem:SendNotification(playerId, title, message, notificationType)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    notificationType = notificationType or "Info"
    
    if not playerData.Notifications then
        playerData.Notifications = {}
    end
    
    table.insert(playerData.Notifications, {
        Title = title,
        Message = message,
        Type = notificationType,
        Timestamp = tick()
    })
    
    print("[Notification] " .. title .. ": " .. message)
    
    return true
end

-- Broadcast notification to all players
function NotificationSystem:Broadcast(title, message, notificationType)
    if not _G.PlayerData then return false end
    
    for userId, _ in pairs(_G.PlayerData) do
        self:SendNotification(userId, title, message, notificationType)
    end
    
    print("[BroadcastNotification] " .. title .. ": " .. message)
    return true
end

-- Get player notifications
function NotificationSystem:GetNotifications(playerId)
    local playerData = _G.PlayerData[playerId]
    if not playerData or not playerData.Notifications then
        return {}
    end
    
    return playerData.Notifications
end

-- Clear notifications
function NotificationSystem:ClearNotifications(playerId)
    local playerData = _G.PlayerData[playerId]
    if playerData then
        playerData.Notifications = {}
    end
    return true
end

_G.NotificationSystem = NotificationSystem
print("[NotificationSystem] Notification system loaded")

return NotificationSystem