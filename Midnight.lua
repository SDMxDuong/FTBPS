--[[ 
    MIDNIGHT SCRIPT - FIND THE BODY PARTS
    "V2: Pro Toggle & Anti-AFK"
]]
 
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer
 
-- 1. CLEANUP & UI SETUP
if game.CoreGui:FindFirstChild("Midnight_Candy_Sniper") then 
    game.CoreGui.Midnight_Candy_Sniper:Destroy() 
end
 
local sg = Instance.new("ScreenGui", game.CoreGui)
sg.Name = "Midnight_Candy_Sniper"
 
-- OPEN/CLOSE TOGGLE (Mobile Friendly)
local openBtn = Instance.new("TextButton", sg)
openBtn.Size = UDim2.new(0, 80, 0, 30)
openBtn.Position = UDim2.new(0, 10, 0.5, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
openBtn.Text = "MIDNIGHT"
openBtn.TextColor3 = Color3.fromRGB(0, 170, 255)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 12
Instance.new("UICorner", openBtn)
Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(0, 170, 255)
 
local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 300, 0, 380)
main.Position = UDim2.new(0.5, -150, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
main.Active = true
main.Draggable = true 
main.Visible = true
Instance.new("UICorner", main)
Instance.new("UIStroke", main).Color = Color3.fromRGB(0, 170, 255)
 
-- OPEN/CLOSE LOGIC
openBtn.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)
 
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 50)
title.Text = "MIDNIGHT CANDY SNIPER 🌙"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.BackgroundTransparency = 1
 
-- 2. MODES & CONFIG
local active = false
local currentDelay = 0.5 
local targetPath = workspace:WaitForChild("EventCurrencyCollect")
 
local function createSpeedBtn(name, y, delay, color)
    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    btn.Text = name .. " MODE (" .. delay .. "s)"
    btn.TextColor3 = color
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn)
    btn.MouseButton1Click:Connect(function() 
        currentDelay = delay 
        print("Midnight Set To: "..name)
    end)
end
 
createSpeedBtn("SLOW", 60, 1.0, Color3.fromRGB(100, 255, 100))
createSpeedBtn("NORMAL", 100, 0.5, Color3.fromRGB(100, 200, 255))
createSpeedBtn("FAST", 140, 0.1, Color3.fromRGB(255, 100, 100))
 
-- 3. AUTO-COLLECT LOOP
local toggleBtn = Instance.new("TextButton", main)
toggleBtn.Size = UDim2.new(0.9, 0, 0, 50)
toggleBtn.Position = UDim2.new(0.05, 0, 0, 200)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
toggleBtn.Text = "START AUTO-COLLECT"
