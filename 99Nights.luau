
--[[
========================================================
  ROBLOX-HAX
  99 NIGHTS INTERFACE
  Version 4.0 | Purple Edition

  Native Roblox Luau
  Intended for Roblox Studio experiences you own.

  Place in StarterPlayerScripts as a LocalScript.
========================================================
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--======================================================
-- BRAND CONFIG
--======================================================

local BRAND = {
    Name = "ROBLOX-HAX",
    Subtitle = "99 NIGHTS IN THE FOREST",
    Version = "4.0"
}

local Theme = {
    Background = Color3.fromRGB(10, 8, 16),
    Surface = Color3.fromRGB(19, 15, 29),
    Surface2 = Color3.fromRGB(28, 21, 42),
    Border = Color3.fromRGB(57, 39, 82),

    Purple = Color3.fromRGB(153, 83, 255),
    PurpleDark = Color3.fromRGB(101, 48, 180),
    PurpleGlow = Color3.fromRGB(190, 130, 255),

    White = Color3.fromRGB(245, 240, 255),
    Muted = Color3.fromRGB(153, 142, 170),

    Green = Color3.fromRGB(76, 220, 150),
    Red = Color3.fromRGB(245, 91, 112)
}

--======================================================
-- STATE
--======================================================

local Settings = {
    KidESP = false,
    ChestESP = false,
    Flight = false,
    Compact = false
}

local MenuOpen = true
local Connections = {}

--======================================================
-- HELPERS
--======================================================

local function Create(className, properties, parent)
    local object = Instance.new(className)

    for key, value in pairs(properties) do
        object[key] = value
    end

    object.Parent = parent
    return object
end

local function Round(object, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, object)
end

local function Stroke(object, color, transparency)
    return Create("UIStroke", {
        Color = color,
        Thickness = 1,
        Transparency = transparency or 0
    }, object)
end

local function Tween(object, properties, duration)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.18,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        ),
        properties
    )

    animation:Play()
    return animation
end

--======================================================
-- SCREEN GUI
--======================================================

local Gui = Create("ScreenGui", {
    Name = "RobloxHax",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

--======================================================
-- MAIN WINDOW
--======================================================

local Main = Create("Frame", {
    Name = "MainWindow",
    Size = UDim2.fromOffset(350, 430),
    Position = UDim2.new(0.5, -175, 0.5, -215),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, Gui)

Round(Main, 13)
Stroke(Main, Theme.Border, 0.15)

-- Accent strip
local Accent = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 3),
    BackgroundColor3 = Theme.Purple,
    BorderSizePixel = 0
}, Main)

--======================================================
-- HEADER
--======================================================

local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 76),
    Position = UDim2.fromOffset(0, 3),
    BackgroundColor3 = Theme.Surface,
    BorderSizePixel = 0
}, Main)

local Logo = Create("Frame", {
    Size = UDim2.fromOffset(43, 43),
    Position = UDim2.fromOffset(15, 15),
    BackgroundColor3 = Theme.PurpleDark,
    BorderSizePixel = 0
}, Header)

Round(Logo, 10)

Create("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "RH",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBlack,
    TextSize = 17
}, Logo)

Create("TextLabel", {
    Size = UDim2.new(1, -100, 0, 25),
    Position = UDim2.fromOffset(68, 14),
    BackgroundTransparency = 1,
    Text = BRAND.Name,
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

Create("TextLabel", {
    Size = UDim2.new(1, -100, 0, 18),
    Position = UDim2.fromOffset(69, 39),
    BackgroundTransparency = 1,
    Text = BRAND.Subtitle,
    TextColor3 = Theme.Muted,
    Font = Enum.Font.GothamMedium,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -43, 0, 17),
    BackgroundColor3 = Theme.Surface2,
    Text = "×",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    BorderSizePixel = 0
}, Header)

Round(Close, 8)

--======================================================
-- STATUS CARD
--======================================================

local Status = Create("Frame", {
    Size = UDim2.new(1, -30, 0, 55),
    Position = UDim2.fromOffset(15, 91),
    BackgroundColor3 = Theme.Surface,
    BorderSizePixel = 0
}, Main)

Round(Status, 9)
Stroke(Status, Theme.Border, 0.4)

local StatusDot = Create("Frame", {
    Size = UDim2.fromOffset(8, 8),
    Position = UDim2.fromOffset(13, 17),
    BackgroundColor3 = Theme.Green,
    BorderSizePixel = 0
}, Status)

Round(StatusDot, 10)

Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.fromOffset(30, 8),
    BackgroundTransparency = 1,
    Text = "INTERFACE INITIALIZED",
    TextColor3 = Theme.White,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left
}, Status)

Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 16),
    Position = UDim2.fromOffset(30, 27),
    BackgroundTransparency = 1,
    Text = "Roblox-Hax  •  Version " .. BRAND.Version,
    TextColor3 = Theme.Muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Status)

--======================================================
-- SECTION LABEL
--======================================================

Create("TextLabel", {
    Size = UDim2.new(1, -30, 0, 20),
    Position = UDim2.fromOffset(15, 158),
    BackgroundTransparency = 1,
    Text = "FEATURE MODULES",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Main)

--======================================================
-- MODULE BUTTONS
--======================================================

local Container = Create("Frame", {
    Size = UDim2.new(1, -30, 0, 180),
    Position = UDim2.fromOffset(15, 184),
    BackgroundTransparency = 1
}, Main)

local Layout = Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Container)

local function CreateModule(title, description, setting)
    local Card = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = Theme.Surface,
        BorderSizePixel = 0
    }, Container)

    Round(Card, 8)
    Stroke(Card, Theme.Border, 0.65)

    Create("TextLabel", {
        Size = UDim2.new(1, -85, 0, 17),
        Position = UDim2.fromOffset(11, 3),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Card)

    Create("TextLabel", {
        Size = UDim2.new(1, -85, 0, 13),
        Position = UDim2.fromOffset(11, 21),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Card)

    local Toggle = Create("TextButton", {
        Size = UDim2.fromOffset(39, 21),
        Position = UDim2.new(1, -51, 0.5, -10),
        BackgroundColor3 = Theme.Surface2,
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0
    }, Card)

    Round(Toggle, 20)

    local Knob = Create("Frame", {
        Size = UDim2.fromOffset(15, 15),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Theme.Muted,
        BorderSizePixel = 0
    }, Toggle)

    Round(Knob, 20)

    local function Update()
        local enabled = Settings[setting]

        Tween(Toggle, {
            BackgroundColor3 = enabled
                and Theme.PurpleDark
                or Theme.Surface2
        })

        Tween(Knob, {
            Position = enabled
                and UDim2.fromOffset(21, 3)
                or UDim2.fromOffset(3, 3),

            BackgroundColor3 = enabled
                and Theme.White
                or Theme.Muted
        })
    end

    Toggle.Activated:Connect(function()
        Settings[setting] = not Settings[setting]
        Update()

        print(
            "[ROBLOX-HAX] "
            .. title
            .. ": "
            .. (Settings[setting] and "ON" or "OFF")
        )
    end)

    Update()
    return Card
end

CreateModule(
    "Kid ESP",
    "Visual markers for tagged game objects",
    "KidESP"
)

CreateModule(
    "Chest ESP",
    "Visual markers for tagged game objects",
    "ChestESP"
)

CreateModule(
    "Flight",
    "Flight module setting",
    "Flight"
)

--======================================================
-- FOOTER
--======================================================

local Footer = Create("Frame", {
    Size = UDim2.new(1, -30, 0, 40),
    Position = UDim2.new(0, 15, 1, -53),
    BackgroundColor3 = Theme.Surface,
    BorderSizePixel = 0
}, Main)

Round(Footer, 8)

Create("TextLabel", {
    Size = UDim2.new(1, -20, 1, 0),
    Position = UDim2.fromOffset(10, 0),
    BackgroundTransparency = 1,
    Text = "ROBLOX-HAX  /  BUILT DIFFERENT",
    TextColor3 = Theme.PurpleGlow,
    Font = Enum.Font.GothamBold,
    TextSize = 9
}, Footer)

--======================================================
-- FLOATING LAUNCHER
--======================================================

local Launcher = Create("TextButton", {
    Size = UDim2.fromOffset(54, 54),
    Position = UDim2.new(1, -75, 0.5, -27),
    BackgroundColor3 = Theme.PurpleDark,
    Text = "RH",
    TextColor3 = Theme.White,
    TextSize = 17,
    Font = Enum.Font.GothamBlack,
    BorderSizePixel = 0,
    AutoButtonColor = false
}, Gui)

Round(Launcher, 18)
Stroke(Launcher, Theme.PurpleGlow, 0.25)

Launcher.Activated:Connect(function()
    MenuOpen = not MenuOpen

    Tween(Main, {
        Size = MenuOpen
            and UDim2.fromOffset(350, 430)
            or UDim2.fromOffset(0, 0)
    }, 0.2)

    Main.Visible = true

    if not MenuOpen then
        task.delay(0.22, function()
            if not MenuOpen then
                Main.Visible = false
            end
        end)
    end
end)

Close.Activated:Connect(function()
    MenuOpen = false
    Main.Visible = false
end)

--======================================================
-- WINDOW DRAGGING
--======================================================

local Dragging = false
local DragInput
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        DragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and input == DragInput then
        local delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = false
    end
end)

--======================================================
-- RESPONSIVE MOBILE SIZE
--======================================================

local function UpdateResponsive()
    local viewport = workspace.CurrentCamera.ViewportSize

    if viewport.X < 500 then
        Main.Size = UDim2.new(0.9, 0, 0, 430)
        Main.Position = UDim2.new(0.05, 0, 0.5, -215)
    else
        Main.Size = UDim2.fromOffset(350, 430)
        Main.Position = UDim2.new(0.5, -175, 0.5, -215)
    end
end

UpdateResponsive()

workspace.CurrentCamera:GetPropertyChangedSignal(
    "ViewportSize"
):Connect(UpdateResponsive)

print("[ROBLOX-HAX] " .. BRAND.Name .. " v" .. BRAND.Version .. " initialized.")
