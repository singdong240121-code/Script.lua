-- Roblox Luau - Mobile Auto Dash with On-Screen UI Button
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local isLooping = false
local dashInterval = 0.4 -- ปรับความเร็วการ Dash (วินาที)

-- สร้าง GUI บนหน้าจอมือถือ
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MobileDashGui"
screenGui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 100, 0, 50)
toggleButton.Position = UDim2.new(0.05, 0, 0.4, 0) -- ตำแหน่งปุ่มบนหน้าจอ
toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
toggleButton.Text = "Dash: OFF"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 16
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.Parent = screenGui

-- ทำให้ปุ่มลากเปลี่ยนตำแหน่งบนหน้าจอได้
toggleButton.Active = true
toggleButton.Draggable = true

-- ฟังก์ชันรันการ Dash
local function startDashLoop()
    task.spawn(function()
        while isLooping do
            local character = player.Character
            if character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0 then
                -- จำลองการกดปุ่ม Q (หรือปุ่ม Dash ของตัวเกม)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                task.wait(0.05)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
            end
            task.wait(dashInterval)
        end
    end)
end

-- สลับการทำงานเมื่อแตะปุ่มบนหน้าจอ
toggleButton.MouseButton1Click:Connect(function()
    isLooping = not isLooping
    if isLooping then
        toggleButton.Text = "Dash: ON"
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 220, 50)
        startDashLoop()
    else
        toggleButton.Text = "Dash: OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    end
end)

