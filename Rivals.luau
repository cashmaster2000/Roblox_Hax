-- ROBLOX-HAX // RIVALS AIMBOT + TRIGGERBOT + MOBILE SUPPORT
-- Brand: Roblox-Hax
-- Colors: Black & Purple

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera
local TouchInputService = game:GetService("TouchInputService")

-- ==========================================
-- ROBLOX-HAX CONFIGURATION
-- ==========================================
local Config = {
    -- Visuals
    ThemeColor = Color3.fromRGB(157, 0, 255), -- Neon Purple (#9d00ff)
    LockedColor = Color3.fromRGB(255, 50, 50), -- Red when locked
    BGColor = Color3.fromRGB(10, 10, 10),     -- Deep Black
    
    -- Aimbot Settings
    Enabled = true,
    Sensitivity = 0.12,                       -- Lower = smoother
    Smoothing = 0.15,                         -- Aim smoothing
    MaxDistance = 250,                        -- Max aim distance
    
    -- Triggerbot Settings
    TriggerEnabled = true,
    FireRate = 0.12                           -- Minimum seconds between shots
}

-- State Variables
local IsAiming = false
local CurrentTarget = nil
local LastFireTime = 0

-- ==========================================
-- MOBILE UI SETUP
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RobloxHaxMobileUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

-- Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 60, 0, 60)
ToggleBtn.Position = UDim2.new(0.5, -30, 0.05, 0) -- Top Center
ToggleBtn.BackgroundColor3 = Config.ThemeColor
ToggleBtn.Text = "AIM"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 18
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.BorderSizePixel = 0
ToggleBtn.AutoButtonColor = false
ToggleBtn.Parent = ScreenGui

ToggleBtn.MouseButton1Click:Connect(function()
    Config.Enabled = not Config.Enabled
    print("[ROBLOX-HAX] Aimbot/Triggerbot: " .. tostring(Config.Enabled))
end)

-- Fire Button (Optional for manual firing on mobile)
local FireBtn = Instance.new("TextButton")
FireBtn.Name = "FireBtn"
FireBtn.Size = UDim2.new(0, 80, 0, 80)
FireBtn.Position = UDim2.new(1, -100, 0.5, -40) -- Bottom Right
FireBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
FireBtn.Text = "FIRE"
FireBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FireBtn.TextSize = 20
FireBtn.Font = Enum.Font.SourceSansBold
FireBtn.BorderSizePixel = 0
FireBtn.AutoButtonColor = false
FireBtn.Parent = ScreenGui

FireBtn.MouseButton1Down:Connect(function()
    if Config.TriggerEnabled and CurrentTarget then
        local currentTime = tick()
        if currentTime - LastFireTime > Config.FireRate then
            -- Simulate Left Click
            UserInputService:SendKeyEvent(true, Enum.KeyCode.MouseButton1, false, false)
            UserInputService:SendKeyEvent(false, Enum.KeyCode.MouseButton1, false, false)
            LastFireTime = currentTime
        end
    end
end)

-- FOV Circle Setup
local fovCircle = Drawing.new("Circle")
fovCircle.Color = Config.ThemeColor
fovCircle.Thickness = 2
fovCircle.Transparency = 0.8
fovCircle.Filled = false
fovCircle.Visible = true
fovCircle.Radius = 100

-- ==========================================
-- AIMBOT LOGIC
-- ==========================================

-- Helper: Get Closest Enemy Head
local function GetClosestEnemy()
    local closest = nil
    local minDist = math.huge
    local camera = workspace.CurrentCamera
    
    if not camera then return nil end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local char = player.Character
            local head = char:FindFirstChild("Head")
            
            if head then
                local dist = (camera.CFrame.Position - head.Position).Magnitude
                
                if dist < Config.MaxDistance and dist < minDist then
                    -- Check if enemy is roughly in front of camera
                    local direction = (head.Position - camera.CFrame.Position).Unit
                    local cameraForward = camera.CFrame.LookVector
                    local dot = direction:Dot(cameraForward)
                    
                    if dot > 0.4 then 
                        minDist = dist
                        closest = {
                            Player = player,
                            Character = char,
                            Humanoid = char.Humanoid,
                            Head = head
                        }
                    end
                end
            end
        end
    end
    return closest
end

-- Main Game Loop
RunService.RenderStepped:Connect(function()
    -- Update FOV Circle Position (Center of Screen)
    local screenCenter = Vector2.new(
        Camera.ViewportSize.X / 2,
        Camera.ViewportSize.Y / 2
    )
    fovCircle.Position = screenCenter

    if not Config.Enabled then 
        IsAiming = false 
        CurrentTarget = nil
        fovCircle.Color = Config.ThemeColor
        return 
    end

    -- 1. Aimbot Logic
    local target = GetClosestEnemy()
    
    if target then
        IsAiming = true
        CurrentTarget = target
        
        -- Change FOV color to Red when locked
        fovCircle.Color = Config.LockedColor
        
        -- Smoothly move camera to target's head
        local camera = workspace.CurrentCamera
        local targetPos = target.Head.Position
        
        -- Calculate new CFrame
        local currentLook = camera.CFrame.LookVector
        local targetDir = (targetPos - camera.CFrame.Position).Unit
        
        -- Simple lerp for smoothness
        local newLook = currentLook:Lerp(targetDir, Config.Smoothing)
        
        camera.CFrame = CFrame.new(camera.CFrame.Position, camera.CFrame.Position + newLook)
        
    else
        IsAiming = false
        CurrentTarget = nil
        fovCircle.Color = Config.ThemeColor
    end

    -- 2. Triggerbot Logic (Auto-fire if enabled)
    if CurrentTarget and IsAiming and Config.TriggerEnabled then
        local currentTime = tick()
        if currentTime - LastFireTime > Config.FireRate then
            -- Simulate Left Click
            UserInputService:SendKeyEvent(true, Enum.KeyCode.MouseButton1, false, false)
            UserInputService:SendKeyEvent(false, Enum.KeyCode.MouseButton1, false, false)
            LastFireTime = currentTime
        end
    end
end)

print("[ROBLOX-HAX] Rivals Hax Loaded!")
print("[ROBLOX-HAX] Press 'AIM' button to Toggle Aimbot/Triggerbot")
print("[ROBLOX-HAX] FOV Circle: Purple = Idle, Red = Locked")
print("[ROBLOX-HAX] Use 'FIRE' button or auto-fire when locked")
