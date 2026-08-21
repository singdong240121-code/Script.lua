-- Roblox Luau - Fast Snap Pivot Circle Dash (Battlegrounds Tech)
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local isLooping = false

local turnSpeed = 0.25
local dashDelay = 0.25 

-- สร้าง GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FastSnapDashGui"
screenGui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 140, 0, 50)
toggleButton.Position = UDim2.new(0.05, 0, 0.4, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(255, 100, 50) -- สีส้มสว่าง
toggleButton.Text = "SNAP DASH: OFF"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Active = true
toggleButton.Draggable = true
toggleButton.Parent = screenGui

-- ฟังก์ชัน Fast Pivot
local function startSnapDash()
    task.spawn(function()
        while isLooping do
            local character = player.Character
            local camera = workspace.CurrentCamera
            
            if character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0 and camera then
                -- 1. กดเดินหน้า (W)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
                
                -- 2. สะบัดมุมกล้องแบบ Snap (ความเร็วสูง)
                camera.CFrame = camera.CFrame * CFrame.Angles(0, math.rad(-turnSpeed), 0)
                
                -- 3. กด Dash ทันที
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                task.wait(0.03) -- จังหวะกดสั้นลงเพื่อให้แดชคมขึ้น
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                
                -- 4. ปล่อยปุ่มเดิน
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
            end
            
            task.wait(dashDelay)
        end
    end)
end

-- สลับเปิด/ปิด
toggleButton.MouseButton1Click:Connect(function()
    isLooping = not isLooping
    if isLooping then
        toggleButton.Text = "SNAP DASH: ON"
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        startSnapDash()
    else
        toggleButton.Text = "SNAP DASH: OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(255, 100, 50)
    end
end)

