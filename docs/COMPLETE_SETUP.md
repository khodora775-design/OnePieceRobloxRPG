-- SETUP.md - Complete Setup Guide

# One Piece Roblox RPG - Complete Setup Guide

## Installation Steps

### Step 1: Create Base Game
1. Open Roblox Studio
2. Create new "Baseplate" game
3. Save the project

### Step 2: Create Folder Structure

In **ServerScriptService**, create these folders:
```
ServerScriptService/
├── Systems/
├── NPCs/
├── Combat/
├── World/
└── Player/
```

### Step 3: Add Server Scripts

Copy files from GitHub repo into **ServerScriptService**:

**Root level:**
- `config.lua`
- `PlayerManager.lua` → Systems folder
- `AbilitySystem.lua` → Systems folder
- `EconomySystem.lua` → Systems folder
- `CombatSystem.lua` → Systems folder
- `QuestSystem.lua` → Systems folder
- `HakiSystem.lua` → Systems folder
- `CrewSystem.lua` → Systems folder
- `PlayerController.lua` → Systems folder
- `InitGame.lua` → Systems folder
- `TestCommands.lua` → Systems folder

**NPCs folder:**
- `NPCManager.lua`

**Combat folder:**
- `CombatSystem.lua` (if not in Systems)
- `EnemyAI.lua`
- `AutoBattle.lua`

**World folder:**
- `IslandManager.lua`
- `TravelSystem.lua`

### Step 4: Add Client Scripts

In **StarterPlayer > StarterCharacterScripts**, create LocalScripts:
- `PlayerHUD.lua`
- `InputHandler.lua`
- `BattleUI.lua`
- `SpawnPlayer.lua`

### Step 5: Load Order

Make sure scripts load in this order by naming conventions:
1. config.lua
2. PlayerManager.lua
3. SystemScripts (AbilitySystem, EconomySystem, etc.)
4. InitGame.lua (loads all systems)
5. Client scripts load automatically

### Step 6: Test the Game

1. **Press F5** to run
2. **Check Output** for initialization messages
3. **You should see:**
   ```
   [InitGame] ✅ All systems loaded successfully!
   ONE PIECE ROBLOX RPG - READY TO PLAY
   ```

## Testing Commands

Open Output and use these commands:

```lua
-- Get your user ID
print(game.Players.LocalPlayer.UserId)

-- Give yourself abilities
_G.AbilitySystem:LearnAbility(YOUR_USER_ID, "Fireball")
_G.AbilitySystem:LearnAbility(YOUR_USER_ID, "Dash")
_G.AbilitySystem:LearnAbility(YOUR_USER_ID, "Heal")

-- Give money
_G.EconomySystem:AddMoney(YOUR_USER_ID, 10000, "Test")

-- Level up
_G.EconomySystem:AddExperience(YOUR_USER_ID, 500, "Test")

-- Start a battle
_G.CombatSystem:StartEnemyBattle(YOUR_USER_ID, "Goblin", 1)

-- Print status
_G.TestCommand:PrintStatus()
```

## In-Game Controls

- **Q, W, E, R, F, X** = Use abilities 1-6
- **Space** = Dash
- **H** = Heal
- **I** = Inventory
- **M** = Map
- **J** = Quests
- **Escape** = Menu

## Troubleshooting

### Scripts not loading?
- Check Output for errors
- Make sure all scripts are in correct folders
- Verify script names match exactly

### No HUD displaying?
- Check if PlayerHUD.lua is in StarterCharacterScripts
- Make sure it's a LocalScript, not regular Script

### Can't use abilities?
- Learn abilities first using test commands
- Check Input console for key presses
- Make sure InputHandler.lua is loaded

### Battles not working?
- Check if CombatSystem and EnemyAI are loaded
- Verify AutoBattle.lua is in ServerScriptService

## Next Steps

After verifying basic functionality:
1. Customize abilities and stats in config.lua
2. Add custom islands and enemies
3. Create more NPCs and quests
4. Add sound effects and particles
5. Deploy to Roblox

## Support

Check Output console for detailed logs of what's happening in the game.