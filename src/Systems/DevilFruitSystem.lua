-- DevilFruitSystem.lua
-- Complete Devil Fruit system with 20+ fruits and 7-15 abilities each

local DevilFruitSystem = {}

-- LOGIA FRUITS (7-15 abilities each)
DevilFruitSystem.LogiaFruits = {
    MeraMera = {
        Name = "Flame-Flame Fruit (Mera Mera)",
        Type = "Logia",
        Rarity = "Legendary",
        Description = "Control fire and transform into flames",
        Abilities = {
            FirePunch = {Damage = 45, ManaCost = 35, Cooldown = 2, Effect = "Punch with fire"},
            FireBall = {Damage = 55, ManaCost = 40, Cooldown = 2.5, Effect = "Launch fireball"},
            ExplosiveAttack = {Damage = 75, ManaCost = 60, Cooldown = 4, Effect = "Create explosion"},
            FireWall = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Create fire barrier"},
            HotHot = {Damage = 30, ManaCost = 25, Cooldown = 1.5, Effect = "Heat pulse"},
            FlameTornado = {Damage = 80, ManaCost = 70, Cooldown = 6, Effect = "Spinning fire tornado"},
            Inferno = {Damage = 120, ManaCost = 100, Cooldown = 10, Effect = "Ultimate fire attack"},
            FireArmor = {Damage = 0, ManaCost = 40, Cooldown = 3, Effect = "Coat body in flames"},
            FlameShield = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Fire protection barrier"},
            HellFire = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Intense fire attack"},
            MeteorStorm = {Damage = 130, ManaCost = 110, Cooldown = 12, Effect = "Rain of fire meteors"},
            FlameBurst = {Damage = 65, ManaCost = 50, Cooldown = 3, Effect = "Burst of flames"},
            BlazingPalm = {Damage = 70, ManaCost = 55, Cooldown = 3.5, Effect = "Palm strike with fire"},
            InfernoKick = {Damage = 85, ManaCost = 65, Cooldown = 4.5, Effect = "Flaming kick attack"},
            SuperHeat = {Damage = 95, ManaCost = 75, Cooldown = 7, Effect = "Extreme heat wave"}
        }
    },
    HieHie = {
        Name = "Ice-Ice Fruit (Hie Hie)",
        Type = "Logia",
        Rarity = "Legendary",
        Description = "Control ice and freeze enemies",
        Abilities = {
            IceBlock = {Damage = 40, ManaCost = 35, Cooldown = 2, Effect = "Freeze in place"},
            IceBall = {Damage = 50, ManaCost = 38, Cooldown = 2.5, Effect = "Launch ice ball"},
            IceSpike = {Damage = 60, ManaCost = 45, Cooldown = 3, Effect = "Ice spike attack"},
            IceWall = {Damage = 0, ManaCost = 50, Cooldown = 4, Effect = "Ice barrier"},
            Blizzard = {Damage = 70, ManaCost = 65, Cooldown = 5, Effect = "Blizzard storm"},
            FrostBite = {Damage = 55, ManaCost = 40, Cooldown = 2.5, Effect = "Freeze bite"},
            IceShield = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Ice shield"},
            CryogenicFreeze = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Ultimate freeze"},
            ArcticWind = {Damage = 75, ManaCost = 60, Cooldown = 5, Effect = "Freezing wind"},
            IceBridge = {Damage = 0, ManaCost = 40, Cooldown = 6, Effect = "Create ice platform"},
            IcePrison = {Damage = 50, ManaCost = 55, Cooldown = 7, Effect = "Trap in ice"},
            SnowStorm = {Damage = 90, ManaCost = 75, Cooldown = 6, Effect = "Snow storm attack"},
            DeepFreeze = {Damage = 110, ManaCost = 95, Cooldown = 10, Effect = "Deep freeze ability"}
        }
    },
    YamiYami = {
        Name = "Dark-Dark Fruit (Yami Yami)",
        Type = "Logia",
        Rarity = "Legendary",
        Description = "Control darkness and nullify abilities",
        Abilities = {
            DarkPunch = {Damage = 50, ManaCost = 40, Cooldown = 2, Effect = "Dark punch attack"},
            DarkBall = {Damage = 60, ManaCost = 45, Cooldown = 2.5, Effect = "Launch dark sphere"},
            ShadowClone = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Create shadow clones"},
            DarkShield = {Damage = 0, ManaCost = 55, Cooldown = 5, Effect = "Dark barrier"},
            EventHorizon = {Damage = 80, ManaCost = 70, Cooldown = 6, Effect = "Gravity pull attack"},
            VoidAbsorb = {Damage = 50, ManaCost = 60, Cooldown = 4, Effect = "Absorb abilities"},
            DarknessDomain = {Damage = 90, ManaCost = 85, Cooldown = 8, Effect = "Darkness field"},
            ShadowStrike = {Damage = 75, ManaCost = 55, Cooldown = 3.5, Effect = "Shadow blade strike"},
            AbysmalAttack = {Damage = 120, ManaCost = 100, Cooldown = 10, Effect = "Abyss attack"},
            NullifyField = {Damage = 0, ManaCost = 65, Cooldown = 7, Effect = "Cancel enemy abilities"},
            DarkWave = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Wave of darkness"},
            ShadowFracture = {Damage = 100, ManaCost = 80, Cooldown = 7, Effect = "Fracture shadow"}
        }
    },
    PikaPika = {
        Name = "Light-Light Fruit (Pika Pika)",
        Type = "Logia",
        Rarity = "Legendary",
        Description = "Control light and move at light speed",
        Abilities = {
            LightPunch = {Damage = 45, ManaCost = 35, Cooldown = 1.5, Effect = "Light speed punch"},
            PhotonBeam = {Damage = 65, ManaCost = 50, Cooldown = 3, Effect = "Light beam"},
            LightSlash = {Damage = 70, ManaCost = 55, Cooldown = 3.5, Effect = "Light blade slash"},
            SpeedOfLight = {Damage = 0, ManaCost = 40, Cooldown = 4, Effect = "Move at light speed"},
            LightShield = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Light barrier"},
            SolarFlare = {Damage = 90, ManaCost = 75, Cooldown = 6, Effect = "Solar explosion"},
            LightWave = {Damage = 80, ManaCost = 65, Cooldown = 5, Effect = "Wave of light"},
            PhotonCannon = {Damage = 110, ManaCost = 90, Cooldown = 8, Effect = "Massive light cannon"},
            BrilliantBurst = {Damage = 100, ManaCost = 85, Cooldown = 7, Effect = "Bright burst attack"},
            LightSpiral = {Damage = 95, ManaCost = 80, Cooldown = 6, Effect = "Spiraling light"},
            RadiantField = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Radiant light field"}
        }
    },
    MokuMoku = {
        Name = "Smoke-Smoke Fruit (Moku Moku)",
        Type = "Logia",
        Rarity = "Rare",
        Description = "Transform into smoke and confuse enemies",
        Abilities = {
            SmokePuff = {Damage = 30, ManaCost = 25, Cooldown = 2, Effect = "Smoke explosion"},
            SmokeCloud = {Damage = 0, ManaCost = 30, Cooldown = 3, Effect = "Hide in smoke"},
            SmokeBurst = {Damage = 50, ManaCost = 40, Cooldown = 2.5, Effect = "Smoke burst attack"},
            SmokeScreen = {Damage = 0, ManaCost = 35, Cooldown = 4, Effect = "Blind with smoke"},
            SmokeJet = {Damage = 45, ManaCost = 38, Cooldown = 2, Effect = "Smoke jet attack"},
            SmokeTornado = {Damage = 70, ManaCost = 60, Cooldown = 5, Effect = "Smoke tornado"},
            SmokeShield = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Smoke barrier"}
        }
    },
    SunaSuna = {
        Name = "Sand-Sand Fruit (Suna Suna)",
        Type = "Logia",
        Rarity = "Rare",
        Description = "Control sand and create sandstorms",
        Abilities = {
            SandBarrier = {Damage = 40, ManaCost = 35, Cooldown = 3, Effect = "Sand shield"},
            SandStorm = {Damage = 70, ManaCost = 60, Cooldown = 5, Effect = "Sandstorm attack"},
            SandWave = {Damage = 60, ManaCost = 50, Cooldown = 3.5, Effect = "Wave of sand"},
            Dehydrate = {Damage = 80, ManaCost = 70, Cooldown = 6, Effect = "Drain moisture"},
            SandTornado = {Damage = 90, ManaCost = 75, Cooldown = 7, Effect = "Tornado of sand"},
            DesertBurn = {Damage = 85, ManaCost = 70, Cooldown = 6, Effect = "Desert heat attack"},
            SandCastle = {Damage = 0, ManaCost = 55, Cooldown = 5, Effect = "Build sand fortress"}
        }
    },
    MaguMagu = {
        Name = "Magma-Magma Fruit (Magu Magu)",
        Type = "Logia",
        Rarity = "Legendary",
        Description = "Control magma and lava",
        Abilities = {
            MagmaPunch = {Damage = 60, ManaCost = 50, Cooldown = 3, Effect = "Magma punch"},
            LavaBurst = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Lava explosion"},
            MagmaFlow = {Damage = 70, ManaCost = 60, Cooldown = 4, Effect = "Flowing lava"},
            MagmaShield = {Damage = 0, ManaCost = 55, Cooldown = 5, Effect = "Magma barrier"},
            VolcanicEruption = {Damage = 130, ManaCost = 110, Cooldown = 10, Effect = "Volcano eruption"},
            MagmaTornado = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Magma tornado"},
            MoltenCore = {Damage = 95, ManaCost = 80, Cooldown = 7, Effect = "Core magma attack"},
            InfernoAttack = {Damage = 110, ManaCost = 90, Cooldown = 8, Effect = "Inferno magma"},
            LavaWave = {Damage = 80, ManaCost = 65, Cooldown = 5, Effect = "Wave of lava"}
        }
    }
}

-- PARAMECIA FRUITS (7-12 abilities each)
DevilFruitSystem.ParameciaFruits = {
    GomuGomu = {
        Name = "Rubber-Rubber Fruit (Gomu Gomu)",
        Type = "Paramecia",
        Rarity = "Legendary",
        Description = "Turn into rubber and stretch body",
        Abilities = {
            RubberPunch = {Damage = 50, ManaCost = 40, Cooldown = 2, Effect = "Extended punch"},
            RubberPistol = {Damage = 45, ManaCost = 35, Cooldown = 1.5, Effect = "Rapid punch"},
            RubberRocket = {Damage = 70, ManaCost = 60, Cooldown = 4, Effect = "Rocket punch"},
            RubberGauntlet = {Damage = 80, ManaCost = 70, Cooldown = 5, Effect = "Large fist"},
            RubberSpike = {Damage = 65, ManaCost = 55, Cooldown = 3.5, Effect = "Body spike"},
            RubberBarrier = {Damage = 0, ManaCost = 50, Cooldown = 4, Effect = "Rubber shield"},
            GomuGomuJet = {Damage = 90, ManaCost = 75, Cooldown = 6, Effect = "High speed attack"},
            ElasticAttack = {Damage = 75, ManaCost = 65, Cooldown = 4.5, Effect = "Elastic impact"},
            GomuGomuNoKing = {Damage = 120, ManaCost = 100, Cooldown = 10, Effect = "King punch"},
            FourthGear = {Damage = 110, ManaCost = 95, Cooldown = 9, Effect = "Power boost form"},
            SnakeKing = {Damage = 105, ManaCost = 90, Cooldown = 8, Effect = "Snake form attack"},
            GomuGomuNoSpear = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Spear thrust"}
        }
    },
    BomuBomu = {
        Name = "Bomb-Bomb Fruit (Bomu Bomu)",
        Type = "Paramecia",
        Rarity = "Rare",
        Description = "Turn body into bombs",
        Abilities = {
            BombShot = {Damage = 55, ManaCost = 45, Cooldown = 3, Effect = "Explosive shot"},
            BombBarrage = {Damage = 75, ManaCost = 65, Cooldown = 5, Effect = "Multiple bombs"},
            BombShield = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Explosive barrier"},
            MegaBomb = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Giant bomb"},
            ContinuousExplosion = {Damage = 85, ManaCost = 70, Cooldown = 6, Effect = "Chain explosions"},
            BombArmor = {Damage = 0, ManaCost = 55, Cooldown = 6, Effect = "Bomb coating"},
            UltimateBomb = {Damage = 120, ManaCost = 110, Cooldown = 10, Effect = "Ultimate explosion"}
        }
    },
    NoroNoro = {
        Name = "Slow-Slow Fruit (Noro Noro)",
        Type = "Paramecia",
        Rarity = "Rare",
        Description = "Slow down time and enemies",
        Abilities = {
            SlowField = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Slow time"},
            SlowBurst = {Damage = 50, ManaCost = 40, Cooldown = 3, Effect = "Slow explosion"},
            SlowTrap = {Damage = 45, ManaCost = 35, Cooldown = 2.5, Effect = "Freeze movement"},
            TimeShift = {Damage = 0, ManaCost = 60, Cooldown = 6, Effect = "Reverse time"},
            TemporalShield = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Slow barrier"},
            AgeAttack = {Damage = 80, ManaCost = 70, Cooldown = 6, Effect = "Age enemy"},
            TimeStop = {Damage = 0, ManaCost = 100, Cooldown = 10, Effect = "Stop time"}
        }
    },
    ItoIto = {
        Name = "String-String Fruit (Ito Ito)",
        Type = "Paramecia",
        Rarity = "Rare",
        Description = "Control strings and bind enemies",
        Abilities = {
            StringSlash = {Damage = 50, ManaCost = 40, Cooldown = 2.5, Effect = "String blade"},
            StringBind = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Bind with string"},
            StringWeb = {Damage = 55, ManaCost = 50, Cooldown = 3.5, Effect = "Web trap"},
            StringStorm = {Damage = 85, ManaCost = 70, Cooldown = 6, Effect = "String tornado"},
            StringBarrier = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "String shield"},
            StringCage = {Damage = 75, ManaCost = 65, Cooldown = 5, Effect = "Cage enemy"},
            StringExecution = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Final string attack"}
        }
    }
}

-- ZOAN FRUITS (7-10 abilities each)
DevilFruitSystem.ZoanFruits = {
    HitHit = {
        Name = "Human-Human Fruit (Hito Hito)",
        Type = "Zoan",
        Rarity = "Rare",
        Description = "Gain human intelligence and strength",
        Abilities = {
            HumanForm = {Damage = 0, ManaCost = 0, Cooldown = 0, Effect = "Transform to human"},
            HumanKarate = {Damage = 55, ManaCost = 45, Cooldown = 2.5, Effect = "Martial arts"},
            HumanPowerup = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Strength boost"},
            HumanShield = {Damage = 0, ManaCost = 45, Cooldown = 4, Effect = "Defense boost"},
            IntellectualAttack = {Damage = 70, ManaCost = 60, Cooldown = 4, Effect = "Smart tactics"},
            WisdomStrike = {Damage = 80, ManaCost = 70, Cooldown = 5, Effect = "Calculated strike"},
            HumanSupremacy = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Full power attack"}
        }
    },
    TooriToori = {
        Name = "Eagle-Eagle Fruit (Tori Tori)",
        Type = "Zoan",
        Rarity = "Uncommon",
        Description = "Transform into eagle",
        Abilities = {
            EagleForm = {Damage = 0, ManaCost = 30, Cooldown = 3, Effect = "Eagle transformation"},
            EagleTalon = {Damage = 50, ManaCost = 40, Cooldown = 2.5, Effect = "Claw attack"},
            EagleSlash = {Damage = 60, ManaCost = 50, Cooldown = 3, Effect = "Sharp slash"},
            AerialAttack = {Damage = 70, ManaCost = 55, Cooldown = 4, Effect = "Air attack"},
            EagleDive = {Damage = 80, ManaCost = 65, Cooldown = 5, Effect = "Dive bomb"},
            WindBlow = {Damage = 65, ManaCost = 50, Cooldown = 3.5, Effect = "Wind attack"},
            EagleSupremacy = {Damage = 100, ManaCost = 85, Cooldown = 8, Effect = "Full power"}
        }
    },
    NekoNeko = {
        Name = "Leopard-Leopard Fruit (Neko Neko)",
        Type = "Zoan",
        Rarity = "Uncommon",
        Description = "Transform into leopard",
        Abilities = {
            LeopardForm = {Damage = 0, ManaCost = 30, Cooldown = 3, Effect = "Leopard form"},
            LeopardClaw = {Damage = 55, ManaCost = 45, Cooldown = 2.5, Effect = "Claw slash"},
            LeopardBite = {Damage = 60, ManaCost = 50, Cooldown = 3, Effect = "Bite attack"},
            PounceAttack = {Damage = 75, ManaCost = 60, Cooldown = 4, Effect = "Pounce impact"},
            LeopardFury = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Fury attack"},
            RoarAttack = {Damage = 80, ManaCost = 65, Cooldown = 5, Effect = "Roar shockwave"},
            LeopardSupremacy = {Damage = 105, ManaCost = 90, Cooldown = 8, Effect = "Full power"}
        }
    },
    InuInuOokami = {
        Name = "Wolf-Wolf Fruit (Inu Inu Okami)",
        Type = "Zoan",
        Rarity = "Legendary",
        Description = "Transform into mighty wolf",
        Abilities = {
            WolfForm = {Damage = 0, ManaCost = 40, Cooldown = 4, Effect = "Wolf transformation"},
            WolfClaw = {Damage = 65, ManaCost = 50, Cooldown = 2.5, Effect = "Claw attack"},
            WolfBite = {Damage = 75, ManaCost = 60, Cooldown = 3.5, Effect = "Bite attack"},
            WolfRoar = {Damage = 90, ManaCost = 75, Cooldown = 6, Effect = "Roar blast"},
            WolfPack = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Pack attack"},
            MoonlightPower = {Damage = 110, ManaCost = 95, Cooldown = 8, Effect = "Moonlight boost"},
            WolfSupremacy = {Damage = 130, ManaCost = 115, Cooldown = 10, Effect = "Ultimate form"},
            HowlAttack = {Damage = 100, ManaCost = 85, Cooldown = 7, Effect = "Howl shockwave"},
            WolfGod = {Damage = 140, ManaCost = 125, Cooldown = 12, Effect = "God wolf form"}
        }
    },
    RyuRyu = {
        Name = "Dragon-Dragon Fruit (Ryu Ryu)",
        Type = "Zoan",
        Rarity = "Legendary",
        Description = "Transform into dragon",
        Abilities = {
            DragonForm = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Dragon form"},
            DragonBreath = {Damage = 100, ManaCost = 80, Cooldown = 6, Effect = "Breath attack"},
            DragonTail = {Damage = 85, ManaCost = 70, Cooldown = 5, Effect = "Tail strike"},
            DragonFlight = {Damage = 0, ManaCost = 60, Cooldown = 6, Effect = "High altitude"},
            MetalBody = {Damage = 0, ManaCost = 50, Cooldown = 5, Effect = "Defense boost"},
            InfernoBreath = {Damage = 130, ManaCost = 110, Cooldown = 10, Effect = "Inferno breath"},
            DragonSupremacy = {Damage = 150, ManaCost = 130, Cooldown = 12, Effect = "Full power dragon"},
            MeteorStrike = {Damage = 140, ManaCost = 120, Cooldown = 11, Effect = "Meteor attack"}
        }
    }
}

-- Eat fruit
function DevilFruitSystem:EatFruit(playerId, fruitName)
    local playerData = _G.PlayerData[playerId]
    if not playerData then return false end
    
    if playerData.DevilFruit then
        print("[DevilFruit] Player already has a fruit")
        return false
    end
    
    local fruit = nil
    local fruitType = nil
    
    -- Search for fruit
    for _, f in pairs(self.LogiaFruits) do
        if f.Name == fruitName then
            fruit = f
            fruitType = "Logia"
            break
        end
    end
    
    if not fruit then
        for _, f in pairs(self.ParameciaFruits) do
            if f.Name == fruitName then
                fruit = f
                fruitType = "Paramecia"
                break
            end
        end
    end
    
    if not fruit then
        for _, f in pairs(self.ZoanFruits) do
            if f.Name == fruitName then
                fruit = f
                fruitType = "Zoan"
                break
            end
        end
    end
    
    if not fruit then
        print("[DevilFruit] Fruit not found: " .. fruitName)
        return false
    end
    
    playerData.DevilFruit = fruit
    playerData.DevilFruitType = fruitType
    
    -- Learn all abilities from fruit
    if _G.AbilitySystem then
        for abilityName, ability in pairs(fruit.Abilities) do
            _G.AbilitySystem:LearnAbility(playerId, abilityName)
        end
    end
    
    print("[DevilFruit] " .. playerData.Name .. " ate the " .. fruit.Name)
    return true
end

-- Get player fruit
function DevilFruitSystem:GetPlayerFruit(playerId)
    local playerData = _G.PlayerData[playerId]
    if playerData then
        return playerData.DevilFruit
    end
    return nil
end

-- Get all fruits
function DevilFruitSystem:GetAllFruits()
    local allFruits = {}
    for name, fruit in pairs(self.LogiaFruits) do
        table.insert(allFruits, {ID = name, Data = fruit})
    end
    for name, fruit in pairs(self.ParameciaFruits) do
        table.insert(allFruits, {ID = name, Data = fruit})
    end
    for name, fruit in pairs(self.ZoanFruits) do
        table.insert(allFruits, {ID = name, Data = fruit})
    end
    return allFruits
end

_G.DevilFruitSystem = DevilFruitSystem
print("[DevilFruitSystem] " .. #DevilFruitSystem:GetAllFruits() .. " Devil Fruits loaded!")

return DevilFruitSystem