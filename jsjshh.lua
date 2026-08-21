-- Roblox Luau - Front Pivot Circle Dash (The Strongest Battlegrounds)
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local isLooping = false
local dashInterval = 0.28 -- ความถี่ในการกด Dash

-- GUI หน้าจอมือถือ
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FrontPivotDashGui"
screenGui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 130, 0, 50)
toggleButton.Position = UDim2.new(0.05, 0, 0.4, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
toggleButton.Text = "PIVOT DASH: OFF"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 13
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.Active = true
toggleButton.Draggable = true
toggleButton.Parent = screenGui

-- ฟังก์ชันรัน Front Pivot Loop Dash
local function startPivotDash()
    task.spawn(function()
        while isLooping do
            local character = player.Character
            local camera = workspace.CurrentCamera
            
            if character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0 and camera then
                -- 1. กดเดินหน้า (W)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
                
                -- 2. สะบัดมุมกล้องดึงแรงเหวี่ยง (Pivot)
                camera.CFrame = camera.CFrame * CFrame.Angles(0, math.rad(-25), 0)
                
                -- 3. กด Dash (Q) ในขณะที่กำลังพุ่งไปข้างหน้า
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                task.wait(0.04)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                
                -- 4. ปล่อยปุ่มเดิน
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
            end
            
            task.wait(dashInterval)
        end
    end)
end

-- สลับเปิด/ปิด
toggleButton.MouseButton1Click:Connect(function()
    isLooping = not isLooping
    if isLooping then
        toggleButton.Text = "PIVOT DASH: ON"
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 220, 50)
        startPivotDash()
    else
        toggleButton.Text = "PIVOT DASH: OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    end
end)

