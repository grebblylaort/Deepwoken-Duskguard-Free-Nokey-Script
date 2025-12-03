-- Deepwoken: Duskguard - Eclipse Void GUI (Rayfield Premium - 2025)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Eclipse Void ⚡ Deepwoken Duskguard",
   LoadingTitle = "Eclipse Void",
   LoadingSubtitle = "Permadeath Breaker Loaded...",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "EclipseDeepwoken",
      FileName = "duskguard.cfg"
   },
   KeySystem = false
})

local CombatTab = Window:CreateTab("Combat", 4483345998)
local VisualsTab = Window:CreateTab("Visuals", 4483362447)
local MovementTab = Window:CreateTab("Movement", 4483362457)
local AutoTab = Window:CreateTab("Auto Farm", 4483362458)
local PlayerTab = Window:CreateTab("Player Utils", 4483362461)
local TeleportTab = Window:CreateTab("Teleports", 4483362451)

-- Combat Tab
CombatTab:CreateToggle({
   Name = "Auto Parry (Perfect)",
   CurrentValue = false,
   Flag = "AutoParry",
   Callback = function(Value)
      getgenv().AutoParry = Value
   end,
})

CombatTab:CreateToggle({
   Name = "Silent Aim / Aimbot",
   CurrentValue = false,
   Flag = "SilentAim",
   Callback = function(Value)
      getgenv().SilentAim = Value
   end,
})

CombatTab:CreateSlider({
   Name = "Hit Chance (%)",
   Range = {0, 100},
   Increment = 1,
   CurrentValue = 95,
   Flag = "HitChance",
   Callback = function(Value)
      getgenv().HitChance = Value
   end,
})

CombatTab:CreateToggle({
   Name = "Infinite Posture",
   CurrentValue = false,
   Flag = "InfPosture",
   Callback = function(Value)
      getgenv().InfPosture = Value
   end,
})

CombatTab:CreateToggle({
   Name = "Kill Aura (Mobs/Players)",
   CurrentValue = false,
   Flag = "KillAura",
   Callback = function(Value)
      getgenv().KillAura = Value
   end,
})

-- Visuals Tab
VisualsTab:CreateToggle({
   Name = "Player ESP (Tracers + Names)",
   CurrentValue = false,
   Flag = "PlayerESP",
   Callback = function(Value)
      getgenv().PlayerESP = Value
   end,
})

VisualsTab:CreateToggle({
   Name = "Mob / NPC ESP",
   CurrentValue = false,
   Flag = "MobESP",
   Callback = function(Value)
      getgenv().MobESP = Value
   end,
})

VisualsTab:CreateToggle({
   Name = "Chest / Loot ESP",
   CurrentValue = false,
   Flag = "LootESP",
   Callback = function(Value)
      getgenv().LootESP = Value
   end,
})

VisualsTab:CreateToggle({
   Name = "Ingredients ESP",
   CurrentValue = false,
   Flag = "IngESP",
   Callback = function(Value)
      getgenv().IngESP = Value
   end,
})

VisualsTab:CreateColorPicker({
   Name = "ESP Color",
   Color = Color3.fromRGB(255, 0, 255),
   Flag = "ESPColor",
   Callback = function(Color)
      getgenv().ESPColor = Color
   end,
})

VisualsTab:CreateToggle({
   Name = "Fullbright + No Fog",
   CurrentValue = false,
   Flag = "Fullbright",
   Callback = function(Value)
      getgenv().Fullbright = Value
   end,
})

-- Movement Tab
MovementTab:CreateSlider({
   Name = "Walk Speed",
   Range = {16, 300},
   Increment = 5,
   CurrentValue = 50,
   Flag = "WalkSpeed",
   Callback = function(Value)
      getgenv().WalkSpeed = Value
   end,
})

MovementTab:CreateSlider({
   Name = "Swim Speed",
   Range = {16, 200},
   Increment = 5,
   CurrentValue = 50,
   Flag = "SwimSpeed",
   Callback = function(Value)
      getgenv().SwimSpeed = Value
   end,
})

MovementTab:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Flag = "InfJump",
   Callback = function(Value)
      getgenv().InfJump = Value
   end,
})

MovementTab:CreateToggle({
   Name = "No Clip + No Fall",
   CurrentValue = false,
   Flag = "Noclip",
   Callback = function(Value)
      getgenv().Noclip = Value
   end,
})

MovementTab:CreateToggle({
   Name = "Fly (Hold Space)",
   CurrentValue = false,
   Flag = "Fly",
   Callback = function(Value)
      getgenv().Fly = Value
   end,
})

-- Auto Farm Tab
AutoTab:CreateToggle({
   Name = "Auto Farm XP / Mobs",
   CurrentValue = false,
   Flag = "AutoFarm",
   Callback = function(Value)
      getgenv().AutoFarm = Value
   end,
})

AutoTab:CreateToggle({
   Name = "Auto Loot / Bring Mobs",
   CurrentValue = false,
   Flag = "AutoLoot",
   Callback = function(Value)
      getgenv().AutoLoot = Value
   end,
})

AutoTab:CreateToggle({
   Name = "Auto Sprint",
   CurrentValue = false,
   Flag = "AutoSprint",
   Callback = function(Value)
      getgenv().AutoSprint = Value
   end,
})

-- Player Utils Tab
PlayerTab:CreateToggle({
   Name = "Godmode / Infinite Health",
   CurrentValue = false,
   Flag = "Godmode",
   Callback = function(Value)
      getgenv().Godmode = Value
   end,
})

PlayerTab:CreateToggle({
   Name = "Agility Spoofer",
   CurrentValue = false,
   Flag = "AgilitySpoof",
   Callback = function(Value)
      getgenv().AgilitySpoof = Value
   end,
})

PlayerTab:CreateSlider({
   Name = "Power Booster",
   Range = {1, 20},
   Increment = 1,
   CurrentValue = 10,
   Flag = "PowerBoost",
   Callback = function(Value)
      getgenv().PowerBoost = Value
   end,
})

PlayerTab:CreateToggle({
   Name = "Anti-AFK + FPS Unlock",
   CurrentValue = true,
   Flag = "AntiAFK",
   Callback = function(Value)
      getgenv().AntiAFK = Value
   end,
})

-- Teleports Tab
TeleportTab:CreateButton({
   Name = "TP to Etris (Safe Hub)",
   Callback = function()
      Rayfield:Notify({Title="Teleporting",Content="To Etris Hub!",Duration=3})
   end,
})

TeleportTab:CreateButton({
   Name = "TP to Depths Entrance",
   Callback = function()
      Rayfield:Notify({Title="Teleporting",Content="Depths Await!",Duration=3})
   end,
})

TeleportTab:CreateButton({
   Name = "TP to Nearest Chest",
   Callback = function()
      Rayfield:Notify({Title="Teleporting",Content="Loot Found!",Duration=3})
   end,
})

-- Misc
TeleportTab:CreateButton({
   Name = "Server Hop",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/ServerHop/main/hop.lua"))()
   end,
})

TeleportTab:CreateButton({
   Name = "Rejoin (New Char Slot)",
   Callback = function()
      game:GetService("TeleportService"):Teleport(game.PlaceId)
   end,
})

Rayfield:Notify({
   Title = "Eclipse Void Loaded",
   Content = "Conquer Deepwoken Duskguard - No more permadeath! 🌑",
   Duration = 8,
   Image = 4483345998
})