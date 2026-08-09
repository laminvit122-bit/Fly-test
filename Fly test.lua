--====================================--
--      FLY SCRIPT BY DEVSCRIPTS      --
--         MOBILE OPTIMIZED           --
--====================================--

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")

-- Настройки
local flyEnabled = false
local speed = 30
local minSpeed = 5
local maxSpeed = 150

-- Создаём GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FlyGUI_DevScripts"
screenGui.Parent = player.PlayerGui

-- Фоновое окно
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 180)
frame.Position = UDim2.new(0.5, -110, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BackgroundTransparency = 0.85
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(0, 200, 255)
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, -2)
title.BackgroundTransparency = 1
title.Text = "✈️ FLY BY DEVSCRIPTS"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Кнопка Toggle Fly
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.9, 0, 0, 35)
toggleBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
toggleBtn.Text = "🔴 FLY: ВЫКЛ"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.TextScaled = true
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = frame

-- Ползунок скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 0, 25)
speedLabel.Position = UDim2.new(0.05, 0, 0.58, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость: 30"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = frame

local speedSlider = Instance.new("TextBox")
speedSlider.Size = UDim2.new(0.45, 0, 0, 28)
speedSlider.Position = UDim2.new(0.5, 0, 0.56, 0)
speedSlider.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
speedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
speedSlider.Text = "30"
speedSlider.PlaceholderText = "5-150"
speedSlider.ClearTextOnFocus = false
speedSlider.TextScaled = true
speedSlider.Font = Enum.Font.Gotham
speedSlider.Parent = frame

-- Статус (плавное появление)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.8, 0, 0, 25)
status.Position = UDim2.new(0.1, 0, 0.85, 0)
status.BackgroundTransparency = 1
status.Text = "✅ Script by DevScripts loaded!"
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = frame

-- Плавное появление GUI
frame.BackgroundTransparency = 1
for i = 1, 20 do
    frame.BackgroundTransparency = 1 - (i / 20) * 0.85
    wait(0.02)
end

-- Тело полёта
local bodyVelocity = Instance.new("BodyVelocity")
bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)

-- Функция включения/выключения
local function toggleFly()
    flyEnabled = not flyEnabled
    if flyEnabled then
        bodyVelocity.Parent = root
        toggleBtn.Text = "🟢 FLY: ВКЛ"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        status.Text = "✈️ FLY АКТИВИРОВАН"
        status.TextColor3 = Color3.fromRGB(100, 255, 100)
    else
        bodyVelocity:Destroy()
        toggleBtn.Text = "🔴 FLY: ВЫКЛ"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
        status.Text = "⏹️ FLY ОТКЛЮЧЁН"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end

-- Нажатие на кнопку
toggleBtn.MouseButton1Click:Connect(toggleFly)

-- Клавиша F (для телефона - кнопка в Delta)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then
        toggleFly()
    end
end)

-- Изменение скорости
speedSlider.FocusLost:Connect(function()
    local newSpeed = tonumber(speedSlider.Text)
    if newSpeed then
        newSpeed = math.clamp(newSpeed, minSpeed, maxSpeed)
        speed = newSpeed
        speedSlider.Text = tostring(speed)
        speedLabel.Text = "Скорость: " .. speed
        status.Text = "⚡ Скорость: " .. speed
        status.TextColor3 = Color3.fromRGB(255, 255, 100)
        wait(0.5)
        status.Text = "✈️ FLY АКТИВИРОВАН"
        status.TextColor3 = Color3.fromRGB(100, 255, 100)
    else
        speedSlider.Text = tostring(speed)
    end
end)

-- Управление пальцем (джойстик)
local userInput = game:GetService("UserInputService")
local touchStarted = false
local touchPos = nil

userInput.TouchStarted:Connect(function(touch)
    touchStarted = true
    touchPos = touch.Position
end)

userInput.TouchEnded:Connect(function()
    touchStarted = false
    touchPos = nil
end)

userInput.TouchMoved:Connect(function(touch)
    if flyEnabled and root then
        local delta = touch.Position - touchPos
        if delta.Magnitude > 5 then
            local moveDir = Vector3.new(delta.X, 0, -delta.Y).Unit
            bodyVelocity.Velocity = (root.CFrame:VectorToWorldSpace(moveDir) * speed) + Vector3.new(0, 0, 0)
        else
            bodyVelocity.Velocity = root.CFrame.LookVector * speed
        end
        touchPos = touch.Position
    end
end)

-- Если не трогаете экран - летите вперёд
game:GetService("RunService").Heartbeat:Connect(function()
    if flyEnabled and root and not touchStarted then
        bodyVelocity.Velocity = root.CFrame.LookVector * speed
    end
end)

-- Анимация плавного появления текста
for i = 1, 30 do
    status.TextTransparency = 1 - (i / 30)
    wait(0.015)
end

print("✅ FLY SCRIPT BY DEVSCRIPTS ЗАГРУЖЕН!")
