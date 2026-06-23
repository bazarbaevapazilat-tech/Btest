-- ==========================================================
-- 💎 NAGI-HUB: PREMIUM COMPACT V16 (FINAL UI) 💎
-- ==========================================================
local UIS = game:GetService("UserInputService")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local screen = Instance.new("ScreenGui", PlayerGui)
screen.IgnoreGuiInset = true

-- Главная панель
local main = Instance.new("Frame", screen)
main.Size = UDim2.new(0, 180, 0, 140)
main.Position = UDim2.new(0.5, -90, 0.4, -70)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Active = false
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

-- Заголовок (Drag)
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "NAGI HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
title.Active = true
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

-- Логика перетаскивания
local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = main.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)

-- Кнопка активации (стильная)
local btn = Instance.new("TextButton", main)
btn.Size = UDim2.new(0.8, 0, 0, 50)
btn.Position = UDim2.new(0.1, 0, 0.4, 0)
btn.Text = "AUTO-WHEELIE: OFF"
btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

getgenv().AutoWheelie = false
btn.MouseButton1Click:Connect(function()
    getgenv().AutoWheelie = not getgenv().AutoWheelie
    btn.Text = getgenv().AutoWheelie and "AUTO: ON" or "AUTO: OFF"
    btn.BackgroundColor3 = getgenv().AutoWheelie and Color3.fromRGB(0, 150, 50) or Color3.fromRGB(50, 50, 60)
end)

-- Умный движок (имитирует удержание кнопки вилли)
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().AutoWheelie then
            -- Эмуляция нажатия кнопки "WHEELIE!"
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0)) 
        end
    end
end)
