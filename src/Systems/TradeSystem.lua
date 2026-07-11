-- TradeSystem.lua
-- Player to player trading

local TradeSystem = {}
local activeTrades = {}

-- Initiate trade
function TradeSystem:InitiateTrade(playerId, targetPlayerId)
    local player = _G.PlayerData[playerId]
    local target = _G.PlayerData[targetPlayerId]
    
    if not player or not target then return false end
    
    local tradeId = playerId .. "_" .. targetPlayerId .. "_" .. tick()
    
    activeTrades[tradeId] = {
        Player1 = playerId,
        Player2 = targetPlayerId,
        Player1Items = {},
        Player2Items = {},
        Player1Money = 0,
        Player2Money = 0,
        Player1Accepted = false,
        Player2Accepted = false,
        Active = true
    }
    
    print("[TradeSystem] Trade initiated between " .. player.Name .. " and " .. target.Name)
    return tradeId
end

-- Add item to trade
function TradeSystem:AddItemToTrade(tradeId, playerId, itemName)
    local trade = activeTrades[tradeId]
    if not trade then return false end
    
    if trade.Player1 == playerId then
        table.insert(trade.Player1Items, itemName)
    elseif trade.Player2 == playerId then
        table.insert(trade.Player2Items, itemName)
    else
        return false
    end
    
    return true
end

-- Add money to trade
function TradeSystem:AddMoneyToTrade(tradeId, playerId, amount)
    local trade = activeTrades[tradeId]
    if not trade then return false end
    
    if trade.Player1 == playerId then
        trade.Player1Money = amount
    elseif trade.Player2 == playerId then
        trade.Player2Money = amount
    else
        return false
    end
    
    return true
end

-- Accept trade
function TradeSystem:AcceptTrade(tradeId, playerId)
    local trade = activeTrades[tradeId]
    if not trade then return false end
    
    if trade.Player1 == playerId then
        trade.Player1Accepted = true
    elseif trade.Player2 == playerId then
        trade.Player2Accepted = true
    else
        return false
    end
    
    -- Execute trade if both accepted
    if trade.Player1Accepted and trade.Player2Accepted then
        return self:ExecuteTrade(tradeId)
    end
    
    return true
end

-- Execute trade
function TradeSystem:ExecuteTrade(tradeId)
    local trade = activeTrades[tradeId]
    if not trade then return false end
    
    local player1 = _G.PlayerData[trade.Player1]
    local player2 = _G.PlayerData[trade.Player2]
    
    if not player1 or not player2 then return false end
    
    -- Transfer money
    player1.Money = player1.Money - trade.Player1Money + trade.Player2Money
    player2.Money = player2.Money - trade.Player2Money + trade.Player1Money
    
    print("[TradeSystem] Trade completed!")
    trade.Active = false
    
    return true
end

-- Cancel trade
function TradeSystem:CancelTrade(tradeId)
    if activeTrades[tradeId] then
        activeTrades[tradeId].Active = false
        print("[TradeSystem] Trade cancelled")
        return true
    end
    return false
end

_G.TradeSystem = TradeSystem
print("[TradeSystem] Trade system loaded")

return TradeSystem