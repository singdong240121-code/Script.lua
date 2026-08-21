-- Roblox Luau - Orbital Loop Dash Tech (Battlegrounds Style)
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local isLooping = false
local dashInterval = 0.3 -- ปรับความถี่การแดช

-- สร้าง GUI บนจอ
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LoopDashGui"
screenGui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 120, 0, 50)
toggleButton.Position = UDim2.new(0.05, 0, 0.4, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
toggleButton.Text = "Loop Dash: OFF"
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.Draggable = true
toggleButton.Active = true
toggleButton.Parent = screenGui

-- ฟังก์ชันหลัก: หมุนวนตัวละคร
local function startLoopDash()
    task.spawn(function()
        while isLooping do
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                -- 1. ล็อกทิศทางด้วยการกดปุ่มเดินข้าง (A หรือ D)
                -- 2. กระตุ้นการ Dash (Q)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, game)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                
                -- หันกล้องเล็กน้อยเพื่อสร้างแรงเหวี่ยง (สำคัญมาก)
                local camera = workspace.CurrentCamera
                camera.CFrame = camera.CFrame * CFrame.Angles(0, math.rad(-15), 0)
                
                task.wait(0.05)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, game)
            end
            task.wait(dashInterval)
        end
    end)
end

-- กดปุ่ม Toggle
toggleButton.MouseButton1Click:Connect(function()
    isLooping = not isLooping
    if isLooping then
        toggleButton.Text = "Loop Dash: ON"
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        startLoopDash()
    else
        toggleButton.Text = "Loop Dash: OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    end
end)

