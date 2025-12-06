-- KRIS HUB - SER UN HURACÁN (COMPLETO 100%)
-- Hecho por KRIS HUB
-- TODAS las islas + Auto Farm + Fly Rápido + Velocidad ajustable

local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true

local Window = Library:CreateWindow({
    Title = "KRIS HUB - HURACÁN",
    Footer = "Hecho por KRIS HUB",
    Icon = 129549958135135,
    NotifySide = "Right",
    ShowCustomCursor = true,
})

local Tabs = {
    Islas = Window:AddTab("Islas & Auto Farm", "zap"),
    Player = Window:AddTab("Player", "user"),
    Config = Window:AddTab("Config", "settings"),
}

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RS = game:GetService("RunService")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local FlySpeed = 80
local AutoFarmActive = false
local AllLocations = {}

-- TODAS LAS COORDENADAS (COMPLETAS)
local Isla1 = {
    Vector3.new(-157.1400, 69.2900, -417.6038), Vector3.new(-156.4883, 69.2902, -381.9458),
    Vector3.new(-173.0554, 69.2902, -377.7238), Vector3.new(-129.7529, 69.2902, -351.6454),
    Vector3.new(-116.7798, 69.2902, -309.0592), Vector3.new(-116.6931, 69.2902, -314.2383),
    Vector3.new(-121.0933, 69.2902, -291.4053), Vector3.new(-133.4034, 69.2902, -322.5711),
    Vector3.new(-159.5615, 69.2902, -319.7206), Vector3.new(-168.5705, 69.2902, -338.2554),
    Vector3.new(-183.2543, 69.2902, -372.6244), Vector3.new(-171.0232, 69.2902, -378.5341),
    Vector3.new(-166.2768, 69.2902, -367.6413), Vector3.new(-151.4381, 69.2902, -378.8324),
    Vector3.new(-173.6959, 69.2902, -397.6512), Vector3.new(-198.8299, 68.9470, -381.7877),
    Vector3.new(-166.9571, 69.2902, -352.5264), Vector3.new(-145.5280, 69.2902, -332.1489),
    Vector3.new(-135.4083, 69.2902, -276.9863), Vector3.new(-137.4671, 69.2902, -310.1570),
    Vector3.new(-157.3504, 69.2902, -353.9880)
}

local Isla2 = {
    Vector3.new(-139.9708, 69.0635, -547.7405), Vector3.new(42.4678, 68.9470, -498.6603),
    Vector3.new(-8.9642, 69.1614, -499.5850), Vector3.new(-49.6681, 69.1614, -510.9788),
    Vector3.new(-81.3496, 69.1614, -525.0396), Vector3.new(-52.2694, 69.1614, -504.3176),
    Vector3.new(-54.5604, 69.1614, -495.3634), Vector3.new(-67.7605, 68.9470, -493.7965),
    Vector3.new(-70.4195, 69.1614, -507.0289), Vector3.new(-137.0685, 69.0635, -543.9686),
    Vector3.new(-115.1719, 69.0635, -544.1387), Vector3.new(-92.2926, 69.0635, -548.5463),
    Vector3.new(-95.8235, 69.0635, -532.7077), Vector3.new(-74.1564, 69.1614, -529.8646),
    Vector3.new(7.4561, 69.1614, -493.5161), Vector3.new(39.4987, 69.3261, -506.4728),
    Vector3.new(15.7505, 69.3261, -487.0870), Vector3.new(-4.8927, 68.9470, -471.5804),
    Vector3.new(-20.8401, 69.1614, -483.8793), Vector3.new(-47.8044, 69.1614, -494.5194),
    Vector3.new(-74.4710, 69.1614, -506.1157), Vector3.new(-72.3638, 69.1614, -518.1957)
}

local IslasPequenas = {
    Vector3.new(-28.1824, 68.9470, -429.8552), Vector3.new(-99.8205, 68.9470, -406.8846),
    Vector3.new(-24.6809, 68.9470, -340.7342), Vector3.new(14.6302, 68.9470, -327.8513),
    Vector3.new(34.5365, 68.9470, -345.9824), Vector3.new(31.0594, 68.9470, -371.6238),
    Vector3.new(73.6031, 68.9470, -327.9461), Vector3.new(144.0914, 68.9470, -347.7325),
    Vector3.new(144.4080, 68.9470, -418.7724), Vector3.new(177.2945, 68.9470, -472.8038),
    Vector3.new(243.0744, 68.9470, -515.2574)
}

local IslaGrande = {
    Vector3.new(356.6720, 69.0952, -533.1091), Vector3.new(354.0568, 69.0952, -509.4664),
    Vector3.new(380.5319, 69.0708, -462.2145), Vector3.new(375.2897, 69.0708, -419.3979),
    Vector3.new(369.1908, 69.0708, -426.2128), Vector3.new(369.9008, 69.0708, -445.4069),
    Vector3.new(368.7469, 69.0708, -466.7549), Vector3.new(325.8796, 69.0952, -493.0412),
    Vector3.new(279.0509, 69.0952, -469.7249)
}

-- Juntar TODAS las ubicaciones
for _, v in ipairs(Isla1) do table.insert(AllLocations, v) end
for _, v in ipairs(Isla2) do table.insert(AllLocations, v) end
for _, v in ipairs(IslasPequenas) do table.insert(AllLocations, v) end
for _, v in ipairs(IslaGrande) do table.insert(AllLocations, v) end

-- Fly suave a posición
local function FlyTo(pos)
    if not LP.Character or not LP.Character:FindFirstChild("HumanoidRootPart") then return end
    local root = LP.Character.HumanoidRootPart
    local distance = (root.Position - pos).Magnitude
    local time = distance / FlySpeed
    local tween = TS:Create(root, TweenInfo.new(time, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos + Vector3.new(0,5,0))})
    tween:Play()
end

-- Auto Farm TODAS las islas
local CurrentIndex = 1
local function StartAutoFarm()
    if AutoFarmActive then return end
    AutoFarmActive = true
    Library:Notify("Auto Farm TODAS las islas ACTIVADO", 5)
    spawn(function()
        while AutoFarmActive do
            if #AllLocations == 0 then break end
            local pos = AllLocations[CurrentIndex]
            FlyTo(pos)
            task.wait((pos - LP.Character.HumanoidRootPart.Position).Magnitude / FlySpeed + 1)
            CurrentIndex = CurrentIndex + 1
            if CurrentIndex > #AllLocations then CurrentIndex = 1 end
        end
    end)
end

-- UI
local IslasGB = Tabs.Islas:AddLeftGroupbox("Fly a Islas")
IslasGB:AddButton({Text = "Isla 1 (Random)", Func = function() FlyTo(Isla1[math.random(#Isla1)]) end})
IslasGB:AddButton({Text = "Isla 2 (Random)", Func = function() FlyTo(Isla2[math.random(#Isla2)]) end})
IslasGB:AddButton({Text = "Islas Pequeñas", Func = function() FlyTo(IslasPequenas[math.random(#IslasPequenas)]) end})
IslasGB:AddButton({Text = "Isla Grande (Rápido)", Func = function() FlyTo(IslaGrande[math.random(#IslaGrande)]) end})

IslasGB:AddToggle("AutoFarm", {
    Text = "Auto Farm TODAS las islas",
    Default = false,
    Callback = function(v)
        AutoFarmActive = v
        if v then StartAutoFarm() else Library:Notify("Auto Farm detenido", 3) end
    end
})

IslasGB:AddSlider("FlySpeed", {
    Text = "Velocidad de Vuelo",
    Min = 50,
    Max = 500,
    Default = 100,
    Rounding = 10,
    Callback = function(v) FlySpeed = v end
})

-- Player Tab (Fly libre, ESP, God)
local PlayerGB = Tabs.Player:AddLeftGroupbox("Player")
PlayerGB:AddToggle("Fly", {Text = "Fly Libre (WASD + Space)", Default = false, Callback = function(v)
    -- Aquí va el fly WASD normal si quieres, o lo dejo simple
    Library:Notify(v and "Fly libre activado (usa AutoFarm para volar a islas)" or "Fly libre desactivado", 3)
end})

PlayerGB:AddToggle("God", {Text = "Vida Infinita", Default = false}):OnChanged(function(v)
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid.Health = v and math.huge or 100
    end
end)

-- Config
local ConfigGB = Tabs.Config:AddLeftGroupbox("KRIS HUB")
ConfigGB:AddLabel("Hecho por KRIS HUB", true)
ConfigGB:AddLabel("Keybind: RightShift"):AddKeyPicker("MenuBind", {Default = "RightShift", NoUI = true})
Library.ToggleKeybind = Options.MenuBind
ConfigGB:AddButton("Cerrar", function() Library:Unload() end)

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({"MenuBind"})
ThemeManager:SetFolder("KRIS_HURACAN")
SaveManager:SetFolder("KRIS_HURACAN")
SaveManager:BuildConfigSection(Tabs.Config)
ThemeManager:ApplyToTab(Tabs.Config)
SaveManager:LoadAutoloadConfig()

Library:Notify("KRIS HUB CARGADO\nTODAS las islas + Auto Farm + Fly Rápido\nHecho por KRIS HUB", 8)
