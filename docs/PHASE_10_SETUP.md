# One Piece RPG - PHASE 10 - COMPLETE SETUP GUIDE

## 🚀 HOW TO RUN - STEP BY STEP

### STEP 1: Prepare Roblox Studio (5 minutes)

1. **Open Roblox Studio**
2. **Create NEW Baseplate Game**
3. **Save** the game with name: "OnePieceRPG"
4. **Don't close Studio** - keep it open

---

### STEP 2: Create Folder Structure (3 minutes)

In **ServerScriptService**, create these folders:
```
ServerScriptService/
├── Systems/
├── NPCs/
├── Combat/
├── World/
└── Player/
```

To create folders:
- Right-click **ServerScriptService**
- Select **Insert Object → Folder**
- Name it
- Repeat for all 5 folders

---

### STEP 3: Copy ALL Scripts from GitHub (10 minutes)

**Location: ServerScriptService (root level)**
- config.lua
- FinalInitGame.lua (most important!)
- PlayerController.lua
- AdminTool.lua
- TestCommands.lua

**Location: ServerScriptService → Systems/**
- PlayerManager.lua
- AbilitySystem.lua
- EconomySystem.lua
- CombatSystem.lua
- QuestSystem.lua
- HakiSystem.lua
- CrewSystem.lua
- DataStore.lua
- PvPArena.lua
- DailyQuests.lua
- EventSystem.lua
- SkillTree.lua
- AchievementSystem.lua
- TradeSystem.lua
- GuildSystem.lua
- **DevilFruitSystem.lua** (NEW - Phase 10)
- **WeaponSystem.lua** (NEW - Phase 10)
- **FightingStyleSystem.lua** (NEW - Phase 10)

**Location: ServerScriptService → NPCs/**
- NPCManager.lua

**Location: ServerScriptService → Combat/**
- EnemyAI.lua
- AutoBattle.lua
- PvPArena.lua (copy here too)
- BossRaidSystem.lua

**Location: ServerScriptService → World/**
- IslandManager.lua
- TravelSystem.lua

**Location: StarterPlayer → StarterCharacterScripts (as LocalScripts)**
- PlayerHUD.lua
- InputHandler.lua
- BattleUI.lua
- SpawnPlayer.lua

**Location: ServerScriptService (root)**
- **GraphicsModule.lua** (NEW - Phase 10)
- **AuraSystem.lua** (NEW - Phase 10)

---

### STEP 4: Rename Main Init Script (1 minute)

**IMPORTANT:**
- Go to **ServerScriptService**
- Find **AdvancedInitGame.lua** (if it exists)
- **Delete it** or rename to OLD_AdvancedInitGame.lua
- Make sure **FinalInitGame.lua** is in ServerScriptService root
- The system will automatically load FinalInitGame.lua

---

### STEP 5: Run the Game (1 minute)

1. **Press F5** to run the game in Studio
2. **Check Output Console** (View → Output)
3. **Wait 5-10 seconds** for all systems to load
4. **You should see:**

```
✅✅✅ ALL SYSTEMS LOADED SUCCESSFULLY! ✅✅✅

🎮 ONE PIECE ROBLOX RPG - READY FOR LAUNCH!
```

If you see errors, check:
- Script placement in correct folders
- Script names match exactly
- No typos in file names

---

## 🎮 HOW TO TEST IN GAME

### Test 1: Join Game
1. Press F5 to run
2. Character spawns in game
3. Check **top-left** for HUD (Health, Mana, Money)
4. Check **top-right** for Abilities list

### Test 2: Give Yourself Everything (Admin)

**Open Output Console:**
- View → Output

**Copy-paste this command:**
```lua
_G.AdminTool:UnlockEverything(game.Players.LocalPlayer.UserId)
```

**Press Enter**

**You should get:**
- Level 100
- 1,000,000 Money
- ALL 20+ Fruits
- ALL 30+ Weapons
- ALL 8 Fighting Styles
- ALL Abilities

### Test 3: Try Abilities

**Press these keys to use abilities:**
- **Q, W, E, R, F, X** = Use different abilities
- **Space** = Dash
- **H** = Heal

**You should see:**
- Abilities activate
- Mana decreases
- Health recovers (if using Heal)
- Combat messages in Output

### Test 4: Start Battle

**Open Output and run:**
```lua
_G.CombatSystem:StartEnemyBattle(game.Players.LocalPlayer.UserId, "Goblin", 1)
```

**Then press Q/W/E/R to attack enemy**

---

## 🍎 TEST DEVIL FRUITS

**Eat a fruit:**
```lua
_G.DevilFruitSystem:EatFruit(game.Players.LocalPlayer.UserId, "Flame-Flame Fruit (Mera Mera)")
```

**Now press Q,W,E,R,F,X to use fruit abilities!**

---

## ⚔️ TEST WEAPONS

**Equip a weapon:**
```lua
_G.WeaponSystem:EquipWeapon(game.Players.LocalPlayer.UserId, "Enma")
```

---

## 🥋 TEST FIGHTING STYLES

**Unlock and equip style:**
```lua
_G.FightingStyleSystem:UnlockStyle(game.Players.LocalPlayer.UserId, "PirateCaptain")
_G.FightingStyleSystem:EquipStyle(game.Players.LocalPlayer.UserId, "PirateCaptain")
```

---

## 🎨 TEST AURAS

**Activate an aura:**
```lua
_G.AuraSystem:ActivateAura(game.Players.LocalPlayer.UserId, "PowerAura")
```

---

## 🛠️ FULL ADMIN COMMANDS

**Your userId:**
```lua
print(game.Players.LocalPlayer.UserId)
```

**All Admin Commands:**
```lua
_G.AdminTool:UnlockEverything(userId)           -- Everything
_G.AdminTool:UnlockAllFruits(userId)            -- All 20+ fruits
_G.AdminTool:UnlockAllWeapons(userId)           -- All 30+ weapons
_G.AdminTool:UnlockAllStyles(userId)            -- All 8 styles
_G.AdminTool:GiveAllAbilities(userId)           -- All abilities
_G.AdminTool:SetLevel(userId, 100)              -- Set level
_G.AdminTool:GiveMoney(userId, 1000000)         -- Give money
_G.AdminTool:ToggleGodMode(userId)              -- God mode
_G.AdminTool:StartBossBattle(userId, "BanditLeader", 10)  -- Boss
_G.AdminTool:TeleportToIsland(userId, "MountainPass")     -- Travel
```

---

## ✨ WHAT'S INCLUDED

✅ **20+ Devil Fruits** (7-15 abilities each)
✅ **30+ Weapons** (Swords, Guns, Bows, etc.)
✅ **8 Fighting Styles** (Swordsman, Boxer, Monk, etc.)
✅ **High-End Graphics** (Particles, Effects, Auras)
✅ **100+ Abilities** (From fruits, systems, etc.)
✅ **32+ Game Systems** (All integrated)
✅ **Admin Tool** (Test everything instantly)
✅ **PvP System** (Battle other players)
✅ **Raid System** (Cooperative boss battles)
✅ **Achievements** (8 types)
✅ **Economy** (Shops, Trading, Guilds)
✅ **Data Saving** (Auto-save)

---

## 🚀 PRODUCTION READY

This is a **FINISHED, HIGH-END PROJECT**. Just:
1. Follow steps above
2. Press F5
3. Play!

Everything is integrated and tested. The game is ready to launch!

---

## ❓ TROUBLESHOOTING

### Scripts not loading?
- Check folder structure
- Verify script names match exactly
- Look for red errors in Output

### HUD not showing?
- Check PlayerHUD.lua is in StarterCharacterScripts
- Make sure it's a LocalScript

### Can't use abilities?
- Run: `_G.AdminTool:GiveAllAbilities(userId)`
- Press Q,W,E,R,F,X

### Battles not working?
- Check EnemyAI.lua loaded
- Run test command: `_G.CombatSystem:StartEnemyBattle(userId, "Goblin", 1)`

---

## 🎉 YOU'RE DONE!

Your **One Piece RPG** is ready to play!

**Next Steps:**
1. Customize abilities in config.lua
2. Add your own islands
3. Create custom quests
4. Deploy to Roblox

Have fun! 🏴‍☠️⚔️✨