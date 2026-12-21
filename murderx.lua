-- MURDERX // by @zawwontop
-- Delta executor | Roblox MM2
-- UI styled to the reference frame: black, white border, angled corners, hazard bars

if game:GetService("CoreGui"):FindFirstChild("MURDERX") then
    game:GetService("CoreGui"):FindFirstChild("MURDERX"):Destroy()
end

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ============ CONFIG ============
local CFG = {
    Speed = { enabled = false, value = 32 },
    Jump = { enabled = false, value = 90 },
    ESP = { enabled = false, color = Color3.fromRGB(255, 255, 255) },
    Tracker = { enabled = false },
    AutoFarm = { enabled = false, delay = 0.6 },
    Fly = { enabled = false, speed = 60 },
    Hitbox = { enabled = false, size = Vector3.new(8, 8, 8) },
    Inventory = { enabled = false },
}

local TP_SPOTS = {
    "Lobby", "Main", "Spawn", "Kitchen", "Hallway", "Attic", "Basement",
}

-- ============ GUI ROOT ============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MURDERX"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 520, 0, 320)
Main.Position = UDim2.new(0.5, -260, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BackgroundTransparency = 0.08
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 2)

-- white outer border
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Thickness = 2
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Stroke.Parent = Main

-- ============ DECOR: angled corners + hazard bars ============
local function addTri(parent, pos, rot, sz, col)
    local f = Instance.new("Frame")
    f.BackgroundColor3 = col
    f.BorderSizePixel = 0
    f.Size = sz or UDim2.new(0, 18, 0, 2)
    f.Position = pos
    f.Rotation = rot or 0
    f.Parent = parent
    return f
end

-- top-left angled white strips (like the photo's corner accents)
addTri(Main, UDim2.new(0, 6, 0, 6), 45, UDim2.new(0, 14, 0, 2), Color3.new(1,1,1))
addTri(Main, UDim2.new(0, 6, 0, 18), 45, UDim2.new(0, 24, 0, 2), Color3.new(1,1,1))

-- hazard stripes top-right
local function hazard(parent, pos, sz, rot, n)
    local holder = Instance.new("Frame")
    holder.BackgroundTransparency = 1
    holder.Size = sz
    holder.Position = pos
    holder.Rotation = rot or 0
    holder.Parent = parent
    for i = 0, n do
        local bar = Instance.new("Frame")
        bar.BackgroundColor3 = Color3.new(1,1,1)
        bar.BorderSizePixel = 0
        bar.Size = UDim2.new(0, 10, 1, -6)
        bar.Position = UDim2.new(0, i * 14, 0, 3)
        bar.Rotation = 35
        bar.Parent = holder
    end
    return holder
end
hazard(Main, UDim2.new(1, -150, 0, 8), UDim2.new(0, 140, 0, 26), 0, 10)

-- bottom hazard bar
local bh = Instance.new("Frame")
bh.BackgroundTransparency = 1
bh.Size = UDim2.new(0, 260, 0, 26)
bh.Position = UDim2.new(1, -270, 1, -34)
bh.Parent = Main
for i = 0, 17 do
    local bar = Instance.new("Frame")
    bar.BackgroundColor3 = Color3.new(1,1,1)
    bar.BorderSizePixel = 0
    bar.Size = UDim2.new(0, 8, 1, -8)
    bar.Position = UDim2.new(0, i * 14, 0, 4)
    bar.Rotation = 35
    bar.Parent = bh
end

-- white accent line top-left (photo's top-left bar)
local topBar = Instance.new("Frame")
topBar.BackgroundColor3 = Color3.new(1,1,1)
topBar.BorderSizePixel = 0
topBar.Size = UDim2.new(0, 150, 0, 6)
topBar.Position = UDim2.new(0, 20, 0, 14)
topBar.Parent = Main

-- dashed circle accents on left/right like photo
local function dashedCircle(parent, pos, r)
    for i = 0, 7 do
        local seg = Instance.new("Frame")
        seg.BackgroundColor3 = Color3.new(1,1,1)
        seg.BorderSizePixel = 0
        seg.Size = UDim2.new(0, 3, 0, 3)
        local ang = math.rad(i * 45)
        seg.Position = UDim2.new(0, pos.X + math.cos(ang) * r, 0, pos.Y + math.sin(ang) * r)
        seg.Parent = parent
    end
end
dashedCircle(Main, Vector2.new(28, 70), 8)
dashedCircle(Main, Vector2.new(28, 100), 8)
dashedCircle(Main, Vector2.new(28, 130), 8)
dashedCircle(Main, Vector2.new(492, 180), 8)
dashedCircle(Main, Vector2.new(492, 210), 8)
dashedCircle(Main, Vector2.new(492, 240), 8)

-- ============ HEADER ============
local Title = Instance.new("TextLabel")
Title.Text = "MURDERX"
Title.Font = Enum.Font.Code
Title.TextSize = 26
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0, 200, 0, 30)
Title.Position = UDim2.new(0, 190, 0, 18)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local Sub = Instance.new("TextLabel")
Sub.Text = "by @zawwontop"
Sub.Font = Enum.Font.Code
Sub.TextSize = 12
Sub.TextColor3 = Color3.fromRGB(180, 180, 180)
Sub.BackgroundTransparency = 1
Sub.Size = UDim2.new(0, 200, 0, 16)
Sub.Position = UDim2.new(0, 192, 0, 46)
Sub.TextXAlignment = Enum.TextXAlignment.Left
Sub.Parent = Main

-- ============ TOGGLE BUTTON ============
local OpenBtn = Instance.new("TextButton")
OpenBtn.Text = "MURDERX"
OpenBtn.Font = Enum.Font.Code
OpenBtn.TextSize = 14
OpenBtn.TextColor3 = Color3.new(1,1,1)
OpenBtn.BackgroundColor3 = Color3.new(0,0,0)
OpenBtn.BackgroundTransparency = 0.1
OpenBtn.Size = UDim2.new(0, 90, 0, 28)
OpenBtn.Position = UDim2.new(0, 12, 0, 12)
OpenBtn.Parent = ScreenGui
Instance.new("UIStroke", OpenBtn).Color = Color3.new(1,1,1)

OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- ============ FEATURE LIST (left column) ============
local listFrame = Instance.new("Frame")
listFrame.BackgroundTransparency = 1
listFrame.Size = UDim2.new(0, 240, 0, 210)
listFrame.Position = UDim2.new(0, 60, 0, 70)
listFrame.Parent = Main

local Scroll = Instance.new("ScrollingFrame")
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.Size = UDim2.new(1, 0, 1, 0)
Scroll.ScrollBarThickness = 2
Scroll.ScrollBarImageColor3 = Color3.new(1,1,1)
Scroll.Parent = listFrame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 6)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Scroll

local features = {
    { key = "Speed",        label = "Speed" },
    { key = "Jump",         label = "Jump Power" },
    { key = "ESP",          label = "ESP" },
    { key = "Tracker",      label = "Player Tracker" },
    { key = "AutoFarm",     label = "Auto Farm" },
    { key = "Fly",          label = "Fly" },
    { key = "Hitbox",       label = "Hitbox Visualizer" },
    { key = "Inventory",    label = "Inventory Viewer" },
}

local UI_BUTTONS = {}

local function makeToggle(parent, key, label)
    local b = Instance.new("TextButton")
    b.Text = "  [ ] " .. label
    b.Font = Enum.Font.Code
    b.TextSize = 14
    b.TextColor3 = Color3.new(1,1,1)
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.BackgroundColor3 = Color3.fromRGB(15,15,15)
    b.BackgroundTransparency = 0.2
    b.BorderSizePixel = 0
    b.Size = UDim2.new(1, -4, 0, 24)
    b.Parent = parent
    Instance.new("UIStroke", b).Color = Color3.fromRGB(80,80,80)
    b.MouseButton1Click:Connect(function()
        CFG[key].enabled = not CFG[key].enabled
        b.Text = (CFG[key].enabled and "  [x] " or "  [ ] ") .. label
        b.BackgroundColor3 = CFG[key].enabled and Color3.fromRGB(40,40,40) or Color3.fromRGB(15,15,15)
    end)
    UI_BUTTONS[key] = b
    return b
end

for _, f in ipairs(features) do
    makeToggle(Scroll, f.key, f.label)
end

-- ============ RIGHT PANEL (sliders / info) ============
local right = Instance.new("Frame")
right.BackgroundTransparency = 1
right.Size = UDim2.new(0, 210, 0, 210)
right.Position = UDim2.new(1, -230, 0, 70)
right.Parent = Main

-- Speed slider
local function makeSlider(parent, label, min, max, init, yoff, onChange)
    local lbl = Instance.new("TextLabel")
    lbl.Text = label .. ": " .. tostring(init)
    lbl.Font = Enum.Font.Code
    lbl.TextSize = 12
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, 0, 0, 16)
    lbl.Position = UDim2.new(0, 0, 0, yoff)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent

    local track = Instance.new("Frame")
    track.BackgroundColor3 = Color3.fromRGB(50,50,50)
    track.BorderSizePixel = 0
    track.Size = UDim2.new(1, -4, 0, 4)
    track.Position = UDim2.new(0, 2, 0, yoff + 20)
    track.Parent = parent

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = Color3.new(1,1,1)
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new((init - min) / (max - min), 0, 1, 0)
    fill.Parent = track

    local knob = Instance.new("TextButton")
    knob.Text = ""
    knob.BackgroundColor3 = Color3.new(1,1,1)
    knob.BorderSizePixel = 0
    knob.Size = UDim2.new(0, 8, 0, 8)
    knob.Position = UDim2.new((init - min) / (max - min), -4, 0.5, -4)
    knob.Parent = track

    local dragging = false
    knob.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local pos = math.clamp((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
            local val = min + (max - min) * pos
            fill.Size = UDim2.new(pos, 0, 1, 0)
            knob.Position = UDim2.new(pos, -4, 0.5, -4)
            lbl.Text = label .. ": " .. tostring(math.floor(val))
            onChange(val)
        end
    end)
end

makeSlider(right, "Speed", 16, 120, 32, 0, function(v)
    CFG.Speed.value = v
    if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
        LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = CFG.Speed.enabled and v or 16
    end
end)
makeSlider(right, "Jump", 50, 250, 90, 50, function(v)
    CFG.Jump.value = v
    if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
        LP.Character:FindFirstChildOfClass("Humanoid").JumpPower = CFG.Jump.enabled and v or 50
    end
end)
makeSlider(right, "Fly Speed", 20, 200, 60, 100, function(v)
    CFG.Fly.speed = v
end)

-- ============ TELEPORT SECTION ============
local tpLabel = Instance.new("TextLabel")
tpLabel.Text = "TELEPORT"
tpLabel.Font = Enum.Font.Code
tpLabel.TextSize = 13
tpLabel.TextColor3 = Color3.new(1,1,1)
tpLabel.BackgroundTransparency = 1
tpLabel.Size = UDim2.new(1, 0, 0, 16)
tpLabel.Position = UDim2.new(0, 0, 0, 150)
tpLabel.TextXAlignment = Enum.TextXAlignment.Left
tpLabel.Parent = right

local tpList = Instance.new("Frame")
tpList.BackgroundTransparency = 1
tpList.Size = UDim2.new(1, 0, 0, 60)
tpList.Position = UDim2.new(0, 0, 0, 170)
tpList.Parent = right

local tpGrid = Instance.new("UIGridLayout")
tpGrid.CellSize = UDim2.new(0, 60, 0, 22)
tpGrid.CellPadding = UDim2.new(0, 4, 0, 4)
tpGrid.Parent = tpList

local function teleportTo(name)
    local target
    for _, desc in ipairs(Workspace:GetDescendants()) do
        if desc:IsA("BasePart") and string.lower(desc.Name):find(string.lower(name)) then
            target = desc
            break
        end
    end
    local char = LP.Character
    if target and char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(target.Position + Vector3.new(0, 5, 0))
    end
end

for _, spot in ipairs(TP_SPOTS) do
    local b = Instance.new("TextButton")
    b.Text = spot
    b.Font = Enum.Font.Code
    b.TextSize = 10
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.BorderSizePixel = 0
    b.Parent = tpList
    Instance.new("UIStroke", b).Color = Color3.fromRGB(90,90,90)
    b.MouseButton1Click:Connect(function() teleportTo(spot) end)
end

-- ============ DRAG ============
local dragging, dragInput, dragStart, startPos
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
Main.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                  startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ============ FEATURE LOGIC ============
local espFolder = Instance.new("Folder")
espFolder.Name = "MURDERX_ESP"
espFolder.Parent = CoreGui

local espCache = {}
local hitboxCache = {}

local function makeESP(plr)
    if espCache[plr] then return end
    local bill = Instance.new("BillboardGui")
    bill.Name = plr.Name .. "_ESP"
    bill.Adornee = plr.Character and plr.Character:FindFirstChild("Head")
    bill.Size = UDim2.new(0, 120, 0, 30)
    bill.StudsOffset = Vector3.new(0, 2.5, 0)
    bill.AlwaysOnTop = true
    bill.Parent = espFolder

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.TextColor3 = Color3.new(1,1,1)
    txt.Font = Enum.Font.Code
    txt.TextSize = 13
    txt.TextStrokeTransparency = 0
    txt.Parent = bill
    espCache[plr] = { bill = bill, txt = txt }
end

local function clearESP()
    for plr, data in pairs(espCache) do
        if data.bill then data.bill:Destroy() end
    end
    espCache = {}
end

local function updateESP()
    if not CFG.ESP.enabled then
        clearESP()
        return
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
            makeESP(plr)
            local data = espCache[plr]
            data.bill.Adornee = plr.Character.Head
            local dist = math.floor((LP.Character.Head.Position - plr.Character.Head.Position).Magnitude)
            data.txt.Text = string.format("%s [%d]", plr.Name, dist)
        end
    end
end

-- Player tracker: update billboard with role hint if tool present
local function getRoleTag(plr)
    local char = plr.Character
    if not char then return "" end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") then
            local n = string.lower(obj.Name)
            if n:find("knife") then return " [MURDERER]" end
            if n:find("gun") or n:find("revolver") then return " [SHERIFF]" end
        end
    end
    return ""
end

-- Hitbox visualizer
local function updateHitboxes()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            if not hitboxCache[plr] or not hitboxCache[plr].Parent then
                local box = Instance.new("Part")
                box.Name = "MURDERX_HITBOX"
                box.Anchored = true
                box.CanCollide = false
                box.Transparency = 0.8
                box.Color = Color3.new(1,1,1)
                box.Material = Enum.Material.ForceField
                box.Size = CFG.Hitbox.size
                box.Parent = Workspace
                hitboxCache[plr] = box
            end
            local box = hitboxCache[plr]
            box.Size = CFG.Hitbox.size
            box.CFrame = root.CFrame
        end
    end
    for plr, box in pairs(hitboxCache) do
        if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
            box:Destroy()
            hitboxCache[plr] = nil
        end
    end
end

local function clearHitboxes()
    for _, box in pairs(hitboxCache) do box:Destroy() end
    hitboxCache = {}
end

-- Fly
local flyBV, flyBG
local function setFly(on)
    if on then
        local char = LP.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local root = char.HumanoidRootPart
        flyBV = root:FindFirstChild("MURDERX_FLY") or Instance.new("BodyVelocity")
        flyBV.Name = "MURDERX_FLY"
        flyBV.Velocity = Vector3.zero
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Parent = root
        flyBG = root:FindFirstChild("MURDERX_GYRO") or Instance.new("BodyGyro")
        flyBG.Name = "MURDERX_GYRO"
        flyBG.P = 1e4
        flyBG.D = 500
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.Parent = root
    else
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyBG then flyBG:Destroy() flyBG = nil end
    end
end

-- Auto farm (simple loot pickup loop)
local function autoFarm()
    if not CFG.AutoFarm.enabled then return end
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name:lower():find("coin") or obj.Name:lower():find("gun") or obj.Name:lower():find("knife")) then
            char.HumanoidRootPart.CFrame = CFrame.new(obj.Position + Vector3.new(0, 2, 0))
            break
        end
    end
end

-- Inventory viewer (reads leaderstats)
local invFrame = Instance.new("Frame")
invFrame.Name = "InventoryViewer"
invFrame.Size = UDim2.new(0, 180, 0, 120)
invFrame.Position = UDim2.new(0, 12, 0, 50)
invFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
invFrame.BackgroundTransparency = 0.15
invFrame.Visible = false
invFrame.Parent = ScreenGui
Instance.new("UIStroke", invFrame).Color = Color3.new(1,1,1)

local invTitle = Instance.new("TextLabel")
invTitle.Text = "INVENTORY"
invTitle.Font = Enum.Font.Code
invTitle.TextSize = 13
invTitle.TextColor3 = Color3.new(1,1,1)
invTitle.BackgroundTransparency = 1
invTitle.Size = UDim2.new(1, 0, 0, 20)
invTitle.Position = UDim2.new(0, 0, 0, 4)
invTitle.Parent = invFrame

local invText = Instance.new("TextLabel")
invText.Font = Enum.Font.Code
invText.TextSize = 11
invText.TextColor3 = Color3.fromRGB(220,220,220)
invText.BackgroundTransparency = 1
invText.Size = UDim2.new(1, -10, 1, -24)
invText.Position = UDim2.new(0, 5, 0, 24)
invText.TextXAlignment = Enum.TextXAlignment.Left
invText.TextYAlignment = Enum.TextYAlignment.Top
invText.Text = "reading..."
invText.Parent = invFrame

local function updateInventory()
    local lines = {}
    for _, stat in ipairs(LP:FindFirstChild("leaderstats") and LP.leaderstats:GetChildren() or {}) do
        table.insert(lines, stat.Name .. ": " .. tostring(stat.Value))
    end
    local bag = LP:FindFirstChild("Backpack")
    if bag then
        local items = {}
        for _, it in ipairs(bag:GetChildren()) do
            if it:IsA("Tool") then table.insert(items, it.Name) end
        end
        if #items > 0 then
            table.insert(lines, "Tools: " .. table.concat(items, ", "))
        end
    end
    invText.Text = #lines > 0 and table.concat(lines, "\n") or "no data"
end

-- ============ LOOP ============
RunService.Heartbeat:Connect(function()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    -- Speed
    if hum then
        hum.WalkSpeed = CFG.Speed.enabled and CFG.Speed.value or 16
        hum.JumpPower = CFG.Jump.enabled and CFG.Jump.value or 50
    end

    -- ESP
    updateESP()
    if CFG.ESP.enabled and CFG.Tracker.enabled then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and espCache[plr] then
                espCache[plr].txt.Text = plr.Name .. getRoleTag(plr) ..
                    " [" .. math.floor((LP.Character.Head.Position - plr.Character.Head.Position).Magnitude) .. "]"
            end
        end
    end

    -- Hitbox
    if CFG.Hitbox.enabled then updateHitboxes() else clearHitboxes() end

    -- Fly
    if CFG.Fly.enabled and flyBV and flyBG then
        local cam = Camera.CFrame
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
        flyBV.Velocity = move * CFG.Fly.speed
        flyBG.CFrame = cam
    end

    -- Inventory visibility
    invFrame.Visible = CFG.Inventory.enabled
    if CFG.Inventory.enabled then updateInventory() end
end)

-- Auto farm tick
task.spawn(function()
    while task.wait(CFG.AutoFarm.delay) do
        if CFG.AutoFarm.enabled then
            pcall(autoFarm)
        end
    end
end)

-- Fly toggle hook
local flyBtn = UI_BUTTONS["Fly"]
if flyBtn then
    local orig = flyBtn.MouseButton1Click
    flyBtn.MouseButton1Click:Connect(function()
        task.wait(0.05)
        setFly(CFG.Fly.enabled)
    end)
end

-- Character respawn: re-apply
LP.CharacterAdded:Connect(function()
    task.wait(1)
    if CFG.Fly.enabled then setFly(true) end
end)

-- cleanup on unload
_G.MURDERX_DESTROY = function()
    clearESP()
    clearHitboxes()
    if ScreenGui then ScreenGui:Destroy() end
end