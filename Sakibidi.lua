-- Roblox Luau - Circle Dash Script for Mobile
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local isLooping = false

-- ค่าคอนฟิกปรับแต่ง
local dashDelay = 0.35 -- ระยะห่างการกด Dash แต่ละรอบ (วินาที)
local rotationSpeed = 3 -- ความเร็วในการหมุนมุมกล้อง (ปรับเพิ่ม/ลดได้)

-- สร้างปุ่มกดบนหน้าจอมือถือ
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CircleDashGui"
screenGui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 110, 0, 50)
toggleButton.Position = UDim2.new(0.05, 0, 0.4, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
toggleButton.Text = "Circle Dash: OFF"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.Active = true
toggleButton.Draggable = true
toggleButton.Parent = screenGui

-- ฟังก์ชันหมุนมุมกล้องและตัวละคร
local cameraConnection
local function startRotation()
    cameraConnection = RunService.RenderStepped:Connect(function()
        if isLooping and workspace.CurrentCamera then
            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, math.rad(rotationSpeed), 0)
        end
    end)
end

-- ฟังก์ชันสแปม Dash ข้าง (กด A หรือ D ค้างไว้ขณะ Dash)
local function startCircleDash()
    task.spawn(function()
        startRotation()
        while isLooping do
            local character = player.Character
            if character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0 then
                -- จำลองการกดเคลื่อนที่ไปทางขวา (Key D) แล้วกด Dash (Key Q)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, game)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                
                task.wait(0.05)
                
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, game)
            end
            task.wait(dashDelay)
        end
        if cameraConnection then cameraConnection:Disconnect() end
    end)
end

-- สลับการทำงาน ปุ่มเปิด/ปิด
toggleButton.MouseButton1Click:Connect(function()
    isLooping = not isLooping
    if isLooping then
        toggleButton.Text = "Circle Dash: ON"
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 220, 50)
        startCircleDash()
    else
        toggleButton.Text = "Circle Dash: OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
        if cameraConnection then cameraConnection:Disconnect() end
    end
end)
