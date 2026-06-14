-- ULTRA HUB | FLY + FLING + ESP | ДЛЯ DELTA EXECUTOR
local gui = Instance.new("ScreenGui")
gui.Name = "UltraHub"
gui.ResetOnSpawn = false
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- КНОПКА МЕНЮ
local menuBtn = Instance.new("TextButton")
menuBtn.Size = UDim2.new(0, 70, 0, 70)
menuBtn.Position = UDim2.new(0.5, -35, 0.9, 0)
menuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
menuBtn.Text = "✅"
menuBtn.TextColor3 = Color3.new(1, 1, 1)
menuBtn.TextSize = 35
menuBtn.Font = Enum.Font.GothamBold
menuBtn.Parent = gui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = menuBtn

-- ГЛАВНОЕ МЕНЮ
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 480)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -240)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = gui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(0, 200, 0)
frameStroke.Thickness = 2
frameStroke.Transparency = 0.5
frameStroke.Parent = mainFrame

-- ЗАГОЛОВОК
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 45)
header.Position = UDim2.new(0, 0, 0, 0)
header.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
header.BackgroundTransparency = 0.2
header.Text = "ULTRA HUB | PRO"
header.TextColor3 = Color3.new(1, 1, 1)
header.TextScaled = true
header.Font = Enum.Font.GothamBold
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

-- КНОПКА ЗАКРЫТИЯ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -42, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BackgroundTransparency = 0.3
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 20
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeBtn

-- ВКЛАДКИ
local tabButtons = {}
local tabContents = {}
local tabs = {"ПОЛЁТ", "ФЛИНГ", "ВИЗУАЛ", "НАСТРОЙКИ"}

for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.25, 0, 0, 40)
    btn.Position = UDim2.new(0.25 * (i-1), 0, 0, 48)
    btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btn.BackgroundTransparency = 0.5
    btn.Text = tabName
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = mainFrame
    
    tabButtons[tabName] = btn
    
    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, -95)
    content.Position = UDim2.new(0, 0, 0, 92)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 3
    content.CanvasSize = UDim2.new(0, 0, 0, 400)
    content.Visible = (i == 1)
    content.Parent = mainFrame
    
    tabContents[tabName] = content
end

tabButtons["ПОЛЁТ"].BackgroundTransparency = 0.2

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function()
        for _, content in pairs(tabContents) do
            content.Visible = false
        end
        for _, button in pairs(tabButtons) do
            button.BackgroundTransparency = 0.5
        end
        tabContents[name].Visible = true
        btn.BackgroundTransparency = 0.2
    end)
end

-- ФУНКЦИИ СОЗДАНИЯ ЭЛЕМЕНТОВ
local function createToggle(parent, y, text, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 50)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 8)
    fCorner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0.05, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0.2, 0, 0.6, 0)
    toggleBtn.Position = UDim2.new(0.75, 0, 0.2, 0)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    toggleBtn.Text = "ВЫКЛ"
    toggleBtn.TextColor3 = Color3.new(1, 1, 1)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = toggleBtn
    
    local state = false
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            toggleBtn.Text = "ВКЛ"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        else
            toggleBtn.Text = "ВЫКЛ"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        end
        callback(state)
    end)
    
    return frame
end

local function createSlider(parent, y, text, minVal, maxVal, startVal, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 60)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 8)
    fCorner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 25)
    label.Position = UDim2.new(0.05, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. startVal
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    local track = Instance.new("Frame")
    track.Size = UDim2.new(0.9, 0, 0, 20)
    track.Position = UDim2.new(0.05, 0, 0.6, 0)
    track.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    track.BorderSizePixel = 0
    track.Parent = frame
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((startVal - minVal) / (maxVal - minVal), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    fill.BorderSizePixel = 0
    fill.Parent = track
    
    local trCorner = Instance.new("UICorner")
    trCorner.CornerRadius = UDim.new(1, 0)
    trCorner.Parent = track
    
    local value = startVal
    
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local percent = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
            value = math.floor(minVal + (maxVal - minVal) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            label.Text = text .. ": " .. value
            callback(value)
        end
    end)
    
    track.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local percent = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
            value = math.floor(minVal + (maxVal - minVal) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            label.Text = text .. ": " .. value
            callback(value)
        end
    end)
    
    return frame
end

local function createColorPicker(parent, y, text, startColor, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 50)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 8)
    fCorner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0.05, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    local display = Instance.new("Frame")
    display.Size = UDim2.new(0.1, 0, 0.5, 0)
    display.Position = UDim2.new(0.75, 0, 0.25, 0)
    display.BackgroundColor3 = startColor
    display.BorderSizePixel = 0
    display.Parent = frame
    
    local dispCorner = Instance.new("UICorner")
    dispCorner.CornerRadius = UDim.new(1, 0)
    dispCorner.Parent = display
    
    local colors = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(0, 200, 0),
        Color3.fromRGB(0, 100, 255),
        Color3.fromRGB(255, 200, 0),
        Color3.fromRGB(255, 0, 255),
        Color3.fromRGB(255, 255, 255),
    }
    local index = 1
    local currentColor = startColor
    
    display.MouseButton1Click:Connect(function()
        index = index % #colors + 1
        currentColor = colors[index]
        display.BackgroundColor3 = currentColor
        callback(currentColor)
    end)
    
    return frame
end

local function createThemePicker(parent, y)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 55)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 8)
    fCorner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 22)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "🎨 ЦВЕТ МЕНЮ"
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    local themes = {
        {name = "🔴", color = Color3.fromRGB(220, 50, 50)},
        {name = "🟢", color = Color3.fromRGB(0, 200, 0)},
        {name = "🔵", color = Color3.fromRGB(0, 150, 255)},
        {name = "⚪", color = Color3.fromRGB(255, 255, 255)},
        {name = "⚫", color = Color3.fromRGB(30, 30, 40)},
    }
    
    for i, theme in ipairs(themes) do
        local themeBtn = Instance.new("TextButton")
        themeBtn.Size = UDim2.new(0.17, 0, 0.45, 0)
        themeBtn.Position = UDim2.new(0.02 + (i-1) * 0.19, 0, 0.55, 0)
        themeBtn.BackgroundColor3 = theme.color
        themeBtn.BackgroundTransparency = 0.2
        themeBtn.Text = theme.name
        themeBtn.TextColor3 = Color3.new(1, 1, 1)
        themeBtn.TextScaled = true
        themeBtn.Font = Enum.Font.GothamBold
        themeBtn.Parent = frame
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 8)
        btnCorner.Parent = themeBtn
        
        themeBtn.MouseButton1Click:Connect(function()
            menuBtn.BackgroundColor3 = theme.color
            header.BackgroundColor3 = theme.color
            frameStroke.Color = theme.color
            for _, btn in pairs(tabButtons) do
                btn.BackgroundColor3 = theme.color
            end
        end)
    end
    
    return frame
end

-- ВИРТУАЛЬНЫЙ ДЖОЙСТИК
local joyActive = false
local joyDir = Vector2.new(0, 0)
local joyCenter = nil
local joyRad = 60

local joyBg = Instance.new("ImageButton")
joyBg.Size = UDim2.new(0, 120, 0, 120)
joyBg.Position = UDim2.new(0.1, 0, 0.72, 0)
joyBg.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
joyBg.BackgroundTransparency = 0.6
joyBg.Image = "rbxassetid://3926305904"
joyBg.ImageTransparency = 0.9
joyBg.Visible = false
joyBg.Parent = gui

local joyBgCorner = Instance.new("UICorner")
joyBgCorner.CornerRadius = UDim.new(1, 0)
joyBgCorner.Parent = joyBg

local joyKnob = Instance.new("ImageButton")
joyKnob.Size = UDim2.new(0, 50, 0, 50)
joyKnob.Position = UDim2.new(0.5, -25, 0.5, -25)
joyKnob.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
joyKnob.BackgroundTransparency = 0.3
joyKnob.Image = "rbxassetid://3926305904"
joyKnob.ImageColor3 = Color3.new(1, 1, 1)
joyKnob.ImageTransparency = 0.5
joyKnob.Parent = joyBg

local joyKnobCorner = Instance.new("UICorner")
joyKnobCorner.CornerRadius = UDim.new(1, 0)
joyKnobCorner.Parent = joyKnob

joyBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joyActive = true
        joyCenter = Vector2.new(joyBg.AbsolutePosition.X + 60, joyBg.AbsolutePosition.Y + 60)
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if joyActive and input.UserInputType == Enum.UserInputType.Touch then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - joyCenter
        local dist = math.min(delta.Magnitude, joyRad)
        local dir = delta.Unit
        joyDir = dir * (dist / joyRad)
        local offset = joyDir * joyRad
        joyKnob.Position = UDim2.new(0.5, offset.X - 25, 0.5, offset.Y - 25)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joyActive = false
        joyDir = Vector2.new(0, 0)
        joyKnob.Position = UDim2.new(0.5, -25, 0.5, -25)
    end
end)

-- ОСНОВНАЯ ЛОГИКА
local player = game.Players.LocalPlayer
local flying = false
local flinging = false
local espEnabled = false
local flySpeed = 75
local flingPower = 200
local flingRadius = 35
local espColor = Color3.fromRGB(255, 0, 0)

local flyConn = nil
local flingConn = nil
local espConn = nil
local bodyVel = nil
local noclipConn = nil
local flingCd = {}
local espBoxes = {}

local function getChar()
    local char = player.Character
    if not char or not char.Parent then return false end
    local hum = char:FindFirstChild("Humanoid")
    local rp = char:FindFirstChild("HumanoidRootPart")
    if not hum or not rp or hum.Health <= 0 then return false end
    return char, hum, rp
end

local function setNoclip(state)
    if noclipConn then noclipConn:Disconnect() end
    if state then
        noclipConn = game:GetService("RunService").Heartbeat:Connect(function()
            local char = getChar()
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end

local function enableFly()
    local char, hum, rp = getChar()
    if not char then return false end
    local states = {
        Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown,
        Enum.HumanoidStateType.Climbing, Enum.HumanoidStateType.GettingUp,
        Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics,
        Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll,
        Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Seated,
        Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming
    }
    for _, state in pairs(states) do hum:SetStateEnabled(state, false) end
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
    hum.PlatformStand = true
    if bodyVel then bodyVel:Destroy() end
    bodyVel = Instance.new("BodyVelocity")
    bodyVel.MaxForce = Vector3.new(1e8, 1e8, 1e8)
    bodyVel.Parent = rp
    setNoclip(true)
    rp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    return true
end

local function disableFly()
    setNoclip(false)
    if bodyVel then bodyVel:Destroy() end
    local char, hum, rp = getChar()
    if char then
        local states = {
            Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown,
            Enum.HumanoidStateType.Climbing, Enum.HumanoidStateType.GettingUp,
            Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics,
            Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll,
            Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Seated,
            Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming
        }
        for _, state in pairs(states) do hum:SetStateEnabled(state, true) end
        hum:ChangeState(Enum.HumanoidStateType.Landed)
        hum.PlatformStand = false
    end
end

local function startFlyLoop()
    if flyConn then flyConn:Disconnect() end
    flyConn = game:GetService("RunService").Heartbeat:Connect(function()
        if not flying then return end
        local char, hum, rp = getChar()
        if not char then
            disableFly()
            flying = false
            joyBg.Visible = false
            return
        end
        if (not bodyVel or bodyVel.Parent == nil) and rp then
            bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(1e8, 1e8, 1e8)
            bodyVel.Parent = rp
        end
        local cam = workspace.CurrentCamera
        if cam and rp then
            local move = Vector3.new(joyDir.X * flySpeed, joyDir.Y * flySpeed, 0)
            local final = cam.CFrame.RightVector * move.X + cam.CFrame.UpVector * -move.Y
            if bodyVel then bodyVel.Velocity = final end
        end
        if rp then rp.AssemblyAngularVelocity = Vector3.new(0, 0, 0) end
    end)
end

local function flingPlayer(target)
    local char = target.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    local rp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
    if not hum or hum.Health <= 0 or not rp then return end
    local _, _, playerRp = getChar()
    if not playerRp then return end
    if flingCd[target] and tick() - flingCd[target] < 0.3 then return end
    local dist = (rp.Position - playerRp.Position).Magnitude
    if dist > flingRadius then return end
    flingCd[target] = tick()
    local dir = (rp.Position - playerRp.Position).Unit
    dir = dir + Vector3.new(math.random(-20,20)/100, math.random(50,120)/100, math.random(-20,20)/100)
    dir = dir.Unit
    local vel = dir * flingPower
    for _, v in pairs(rp:GetChildren()) do
        if v:IsA("BodyVelocity") or v:IsA("BodyForce") then v:Destroy() end
    end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bv.Velocity = vel
    bv.Parent = rp
    rp.Velocity = vel
    rp.AssemblyLinearVelocity = vel
    task.delay(0.4, function() if bv and bv.Parent then bv:Destroy() end end)
end

local function findPlayers()
    local _, _, playerRp = getChar()
    if not playerRp then return {} end
    local list = {}
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p ~= player then
            local char = p.Character
            if char and char.Parent then
                local hum = char:FindFirstChild("Humanoid")
                local rp = char:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and rp then
                    if (rp.Position - playerRp.Position).Magnitude <= flingRadius then
                        table.insert(list, p)
                    end
                end
            end
        end
    end
    return list
end

local function startFlingLoop()
    if flingConn then flingConn:Disconnect() end
    flingConn = game:GetService("RunService").Heartbeat:Connect(function()
        if not flinging then return end
        local targets = findPlayers()
        for _, t in pairs(targets) do
            pcall(flingPlayer, t)
        end
    end)
end

local function stopFling()
    if flingConn then flingConn:Disconnect() end
    flingCd = {}
end

local function createEsp(p)
    if espBoxes[p] then
        for _, obj in pairs(espBoxes[p]) do pcall(function() obj:Destroy() end) end
        espBoxes[p] = nil
    end
    local char = p.Character
    if not char then return end
    local rp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
    if not rp then return end
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(3.5, 4.5, 1.8)
    box.Color3 = espColor
    box.Transparency = 0.5
    box.AlwaysOnTop = true
    box.Adornee = rp
    box.Parent = gui
    local tag = Instance.new("TextLabel")
    tag.Size = UDim2.new(0, 100, 0, 20)
    tag.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    tag.BackgroundTransparency = 0.4
    tag.Text = p.Name
    tag.TextColor3 = espColor
    tag.TextScaled = true
    tag.Font = Enum.Font.GothamBold
    tag.Parent = gui
    espBoxes[p] = {box, tag}
end

local function updateEsp()
    if not espEnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p ~= player then
            local char = p.Character
            if char and char.Parent then
                local rp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
                if rp then
                    if not espBoxes[p] then createEsp(p) end
                    local box, tag = unpack(espBoxes[p])
                    if box then
                        box.Color3 = espColor
                        tag.TextColor3 = espColor
                        local pos, on = cam:WorldToViewportPoint(rp.Position)
                        if on then
                            tag.Visible = true
                            tag.Position = UDim2.new(0, pos.X - 50, 0, pos.Y - 60)
                        else
                            tag.Visible = false
                        end
                    end
                else
                    if espBoxes[p] then
                        for _, obj in pairs(espBoxes[p]) do pcall(function() obj:Destroy() end) end
                        espBoxes[p] = nil
                    end
                end
            else
                if espBoxes[p] then
                    for _, obj in pairs(espBoxes[p]) do pcall(function() obj:Destroy() end) end
                    espBoxes[p] = nil
                end
            end
        end
    end
end

local function startEsp()
    if espConn then espConn:Disconnect() end
    espConn = game:GetService("RunService").RenderStepped:Connect(updateEsp)
end

local function stopEsp()
    if espConn then espConn:Disconnect() end
    for _, objs in pairs(espBoxes) do
        for _, obj in pairs(objs) do pcall(function() obj:Destroy() end) end
    end
    espBoxes = {}
end

-- ЗАПОЛНЕНИЕ ВКЛАДОК
local flyContent = tabContents["ПОЛЁТ"]
local flingContent = tabContents["ФЛИНГ"]
local visualContent = tabContents["ВИЗУАЛ"]
local settingsContent = tabContents["НАСТРОЙКИ"]

local y = 10

createToggle(flyContent, y, "✈️ РЕЖИМ ПОЛЁТА", function(state)
    flying = state
    if flying then
        enableFly()
        startFlyLoop()
        joyBg.Visible = true
    else
        disableFly()
        joyBg.Visible = false
    end
end)
y = y + 60

createSlider(flyContent, y, "⚡ СКОРОСТЬ", 20, 200, 75, function(v)
    flySpeed = v
end)
y = y + 70

createToggle(flingContent, 10, "💥 РЕЖИМ ФЛИНГА", function(state)
    flinging = state
    if flinging then
        startFlingLoop()
    else
        stopFling()
    end
end)

createSlider(flingContent, 70, "💪 СИЛА", 80, 400, 200, function(v)
    flingPower = v
end)

createSlider(flingContent, 140, "📍 РАДИУС", 10, 70, 35, function(v)
    flingRadius = v
end)

createToggle(visualContent, 10, "👁️ ESP НА ИГРОКОВ", function(state)
    espEnabled = state
    if espEnabled then
        startEsp()
    else
        stopEsp()
    end
end)

createColorPicker(visualContent, 70, "🎨 ЦВЕТ ESP", Color3.fromRGB(255, 0, 0), function(color)
    espColor = color
    for _, objs in pairs(espBoxes) do
        if objs[1] then objs[1].Color3 = espColor end
        if objs[2] then objs[2].TextColor3 = espColor end
    end
end)

createThemePicker(settingsContent, 10)

-- ОТКРЫТИЕ МЕНЮ
local menuOpen = false

menuBtn.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    mainFrame.Visible = menuOpen
end)

closeBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    mainFrame.Visible = false
end)

-- ПЕРЕТАСКИВАНИЕ КНОПКИ
local dragging = false
local dragStart = nil
local btnPos = nil

menuBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        btnPos = menuBtn.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        local newX = math.clamp(btnPos.X.Offset + delta.X, 10, gui.AbsoluteSize.X - 80)
        local newY = math.clamp(btnPos.Y.Offset + delta.Y, 50, gui.AbsoluteSize.Y - 150)
        menuBtn.Position = UDim2.new(0, newX, 0, newY)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- РЕСПАВН
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if flying then
        enableFly()
        startFlyLoop()
        joyBg.Visible = true
    end
    if espEnabled then
        stopEsp()
        startEsp()
    end
end)

print("✅ ULTRA HUB ЗАГРУЖЕН! Нажми на зелёную кнопку ✅ снизу экрана")
