-- MURDERX V2 // by @zawwontop
-- Formal UI + Tracers + Role ID + Silent Aim + Hardened Layer
-- Delta Executor | Roblox MM2

-- ==================== ENV / ANTI-DETECT LAYER ====================
local _ENV = getfenv and getfenv() or _G
pcall(function() setthreadidentity(8) end)

local _S = {
    Players = game:GetService("Players"),
    Workspace = game:GetService("Workspace"),
    RunService = game:GetService("RunService"),
    UIS = game:GetService("UserInputService"),
    Tween = game:GetService("TweenService"),
    CG = game:GetService("CoreGui"),
    Lighting = game:GetService("Lighting"),
    Stats = game:GetService("Stats"),
    Http = game:GetService("HttpService"),
}

local LP = _S.Players.LocalPlayer
local Camera = _S.Workspace.CurrentCamera

if _S.CG:FindFirstChild("MURDERX_V2") then
    _S.CG:FindFirstChild("MURDERX_V2"):Destroy()
end
if getgenv and getgenv().MURDERX_CLEANUP then
    pcall(getgenv().MURDERX_CLEANUP)
end

local hook_ok = pcall(function()
    local _ = hookmetamethod
    local _ = getrawmetatable
    local _ = hookfunction
    local _ = checkcaller
    return true
end)

local rawmeta = hook_ok and getrawmetatable(game) or nil
local old_namecall = rawmeta and rawmeta.__namecall or nil

-- ==================== CONFIG ====================
local CFG = {
    Speed = { enabled = false, value = 28 },
    Jump = { enabled = false, value = 90 },
    ESP = { enabled = false, tracers = true, color = Color3.fromRGB(34, 211, 238) },
    Tracker = { enabled = false },
    AutoFarm = { enabled = false, delay = 0.7 },
    Fly = { enabled = false, speed = 55 },
    Hitbox = { enabled = false, size = Vector3.new(8, 8, 8) },
    Inventory = { enabled = false },
    SilentAim = {
        enabled = false,
        fov = 140,
        smoothing = 0.35,
        hitpart = "Head",
        wallcheck = false,
    },
}

local TARGET_SPOTS = {
    "Lobby", "Main", "Kitchen", "Hallway", "Attic", "Basement", "Spawn",
}

-- ==================== THEME ====================
local THEME = {
    bg        = Color3.fromRGB(10, 13, 18),
    panel     = Color3.fromRGB(15, 20, 27),
    panel2    = Color3.fromRGB(18, 24, 32),
    border    = Color3.fromRGB(45, 58, 72),
    accent    = Color3.fromRGB(34, 211, 238),
    text      = Color3.fromRGB(230, 237, 243),
    muted     = Color3.fromRGB(120, 138, 156),
    green     = Color3.fromRGB(74, 222, 128),
    red       = Color3.fromRGB(248, 113, 113),
    amber     = Color3.fromRGB(251, 191, 36),
    font      = Enum.Font.Gotham,
    font_b    = Enum.Font.GothamBold,
    mono      = Enum.Font.Code,
}

-- ==================== GUI ====================
local GUI = Instance.new("ScreenGui")
GUI.Name = "MURDERX_V2"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = _S.CG

local Win = Instance.new("Frame")
Win.Name = "Window"
Win.Size = UDim2.new(0, 560, 0, 410)
Win.Position = UDim2.new(0.5, -280, 0.5, -205)
Win.BackgroundColor3 = THEME.bg
Win.BackgroundTransparency = 0.04
Win.BorderSizePixel = 0
Win.Parent = GUI
Win.ClipsDescendants = true
Instance.new("UICorner", Win).CornerRadius = UDim.new(0, 8)
local WinStroke = Instance.new("UIStroke", Win)
WinStroke.Color = THEME.border
WinStroke.Thickness = 1
WinStroke.Transparency = 0.2

local TopAccent = Instance.new("Frame")
TopAccent.Size = UDim2.new(1, 0, 0, 2)
TopAccent.BackgroundColor3 = THEME.accent
TopAccent.BorderSizePixel = 0
TopAccent.Parent = Win

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 54)
Header.BackgroundColor3 = THEME.panel
Header.BackgroundTransparency = 0.15
Header.BorderSizePixel = 0
Header.Parent = Win

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 10, 0, 22)
StatusDot.BackgroundColor3 = THEME.green
StatusDot.BorderSizePixel = 0
StatusDot.Parent = Header
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local Title = Instance.new("TextLabel")
Title.Text = "MURDERX"
Title.Font = THEME.font_b
Title.TextSize = 22
Title.TextColor3 = THEME.accent
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0, 160, 0, 26)
Title.Position = UDim2.new(0, 26, 0, 10)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Sub = Instance.new("TextLabel")
Sub.Text = "v2.0  //  by @zawwontop"
Sub.Font = THEME.font
Sub.TextSize = 11
Sub.TextColor3 = THEME.muted
Sub.BackgroundTransparency = 1
Sub.Size = UDim2.new(0, 200, 0, 16)
Sub.Position = UDim2.new(0, 28, 0, 32)
Sub.TextXAlignment = Enum.TextXAlignment.Left
Sub.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Text = "×"
CloseBtn.Font = THEME.font_b
CloseBtn.TextSize = 20
CloseBtn.TextColor3 = THEME.muted
CloseBtn.BackgroundTransparency = 1
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 12)
CloseBtn.Parent = Header
CloseBtn.MouseButton1Click:Connect(function() Win.Visible = false end)

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Text = "MURDERX"
ToggleBtn.Font = THEME.font_b
ToggleBtn.TextSize = 12
ToggleBtn.TextColor3 = THEME.accent
ToggleBtn.BackgroundColor3 = THEME.bg
ToggleBtn.BackgroundTransparency = 0.1
ToggleBtn.Size = UDim2.new(0, 96, 0, 28)
ToggleBtn.Position = UDim2.new(0, 14, 0, 14)
ToggleBtn.Parent = GUI
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 6)
local TS = Instance.new("UIStroke", ToggleBtn)
TS.Color = THEME.accent
TS.Thickness = 1
TS.Transparency = 0.3
ToggleBtn.MouseButton1Click:Connect(function() Win.Visible = not Win.Visible end)

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -40, 0, 34)
TabBar.Position = UDim2.new(0, 20, 0, 62)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Win
local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 8)
TabLayout.Parent = TabBar

local Pages = {}
local TabButtons = {}

local function makeTab(name, idx)
    local b = Instance.new("TextButton")
    b.Text = name
    b.Font = THEME.font_b
    b.TextSize = 11
    b.TextColor3 = THEME.muted
    b.BackgroundColor3 = THEME.panel
    b.BorderSizePixel = 0
    b.Size = UDim2.new(0, 110, 0, 28)
    b.Parent = TabBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    local s = Instance.new("UIStroke", b)
    s.Color = THEME.border
    s.Thickness = 1
    b.MouseButton1Click:Connect(function()
        for i, p in ipairs(Pages) do p.Visible = (i == idx) end
        for i, tb in ipairs(TabButtons) do
            tb.TextColor3 = (i == idx) and THEME.accent or THEME.muted
            tb.BackgroundColor3 = (i == idx) and THEME.panel2 or THEME.panel
        end
    end)
    TabButtons[idx] = b
end

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -40, 1, -160)
Content.Position = UDim2.new(0, 20, 0, 104)
Content.BackgroundColor3 = THEME.panel
Content.BackgroundTransparency = 0.25
Content.BorderSizePixel = 0
Content.Parent = Win
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 6)
local CStroke = Instance.new("UIStroke", Content)
CStroke.Color = THEME.border
CStroke.Thickness = 1
CStroke.Transparency = 0.4

local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 30)
Footer.Position = UDim2.new(0, 0, 1, -34)
Footer.BackgroundColor3 = THEME.panel
Footer.BackgroundTransparency = 0.3
Footer.BorderSizePixel = 0
Footer.Parent = Win

local FooterTxt = Instance.new("TextLabel")
FooterTxt.Text = "silent aim: standby   |   tracers: standby   |   bypass: active"
FooterTxt.Font = THEME.mono
FooterTxt.TextSize = 10
FooterTxt.TextColor3 = THEME.muted
FooterTxt.BackgroundTransparency = 1
FooterTxt.Size = UDim2.new(1, -20, 1, 0)
FooterTxt.Position = UDim2.new(0, 10, 0, 0)
FooterTxt.TextXAlignment = Enum.TextXAlignment.Left
FooterTxt.Parent = Footer

local function newPage(i)
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = THEME.accent
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.Parent = Content
    p.Visible = (i == 1)
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 6)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = p
    return p
end

Pages[1] = newPage(1)
Pages[2] = newPage(2)
Pages[3] = newPage(3)
makeTab("MAIN", 1)
makeTab("COMBAT", 2)
makeTab("MISC", 3)
TabButtons[1].TextColor3 = THEME.accent
TabButtons[1].BackgroundColor3 = THEME.panel2

local function makeToggle(parent, key, label, sub)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -16, 0, 38)
    holder.BackgroundColor3 = THEME.panel2
    holder.BackgroundTransparency = 0.1
    holder.BorderSizePixel = 0
    holder.Parent = parent
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 4)

    local b = Instance.new("TextButton")
    b.Text = ""
    b.BackgroundTransparency = 1
    b.Size = UDim2.new(1, 0, 1, 0)
    b.Parent = holder

    local lbl = Instance.new("TextLabel")
    lbl.Text = label
    lbl.Font = THEME.font_b
    lbl.TextSize = 12
    lbl.TextColor3 = THEME.text
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -70, 0, 16)
    lbl.Position = UDim2.new(0, 12, 0, sub and 4 or 11)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    if sub then
        local s = Instance.new("TextLabel")
        s.Text = sub
        s.Font = THEME.font
        s.TextSize = 9
        s.TextColor3 = THEME.muted
        s.BackgroundTransparency = 1
        s.Size = UDim2.new(1, -70, 0, 12)
        s.Position = UDim2.new(0, 12, 0, 20)
        s.TextXAlignment = Enum.TextXAlignment.Left
        s.Parent = holder
    end

    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 34, 0, 18)
    pill.Position = UDim2.new(1, -44, 0.5, -9)
    pill.BackgroundColor3 = THEME.border
    pill.BorderSizePixel = 0
    pill.Parent = holder
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = THEME.text
    knob.BorderSizePixel = 0
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function render()
        local on = CFG[key].enabled
        _S.Tween:Create(pill, TweenInfo.new(0.15), {
            BackgroundColor3 = on and THEME.accent or THEME.border
        }):Play()
        _S.Tween:Create(knob, TweenInfo.new(0.15), {
            Position = on and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        }):Play()
    end

    b.MouseButton1Click:Connect(function()
        CFG[key].enabled = not CFG[key].enabled
        render()
    end)
    return holder
end

local function makeSlider(parent, label, min, max, init, onChange)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -16, 0, 44)
    holder.BackgroundColor3 = THEME.panel2
    holder.BackgroundTransparency = 0.1
    holder.BorderSizePixel = 0
    holder.Parent = parent
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 4)

    local lbl = Instance.new("TextLabel")
    lbl.Text = label .. ": " .. tostring(math.floor(init))
    lbl.Font = THEME.font_b
    lbl.TextSize = 11
    lbl.TextColor3 = THEME.text
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -24, 0, 16)
    lbl.Position = UDim2.new(0, 12, 0, 4)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local track = Instance.new("Frame")
    track.BackgroundColor3 = THEME.border
    track.BorderSizePixel = 0
    track.Size = UDim2.new(1, -24, 0, 4)
    track.Position = UDim2.new(0, 12, 0, 28)
    track.Parent = holder
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = THEME.accent
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new((init - min) / (max - min), 0, 1, 0)
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("TextButton")
    knob.Text = ""
    knob.BackgroundColor3 = THEME.text
    knob.BorderSizePixel = 0
    knob.Size = UDim2.new(0, 10, 0, 10)
    knob.Position = UDim2.new((init - min) / (max - min), -5, 0.5, -5)
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    knob.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    _S.UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    _S.UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local pos = math.clamp((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
            local val = min + (max - min) * pos
            fill.Size = UDim2.new(pos, 0, 1, 0)
            knob.Position = UDim2.new(pos, -5, 0.5, -5)
            lbl.Text = label .. ": " .. tostring(math.floor(val))
            onChange(val)
        end
    end)
end

makeToggle(Pages[1], "Speed", "Speed", "Adjust movement speed")
makeToggle(Pages[1], "Jump", "Jump Power", "Modify jump height")
makeToggle(Pages[1], "Fly", "Fly", "Flight movement (WASD / Space / Ctrl)")
makeToggle(Pages[1], "Hitbox", "Hitbox Visualizer", "Display player hitboxes")
makeSlider(Pages[1], "Speed", 16, 120, 28, function(v) CFG.Speed.value = v end)
makeSlider(Pages[1], "Jump", 50, 250, 90, function(v) CFG.Jump.value = v end)
makeSlider(Pages[1], "Fly Speed", 20, 200, 55, function(v) CFG.Fly.speed = v end)

makeToggle(Pages[2], "SilentAim", "Silent Aim", "Internal aim resolver + hardened")
makeToggle(Pages[2], "ESP", "ESP + Tracers", "Highlight players + tracer lines")
makeToggle(Pages[2], "Tracker", "Player Tracker", "Role identification + distance")
makeSlider(Pages[2], "Aim FOV", 40, 300, 140, function(v) CFG.SilentAim.fov = v end)
makeSlider(Pages[2], "Aim Smooth", 0, 100, 35, function(v) CFG.SilentAim.smoothing = v / 100 end)

makeToggle(Pages[3], "AutoFarm", "Auto Farm", "Automate loot collection")
makeToggle(Pages[3], "Inventory", "Inventory Viewer", "View collectible information")

local tpLabel = Instance.new("TextLabel")
tpLabel.Text = "TELEPORT"
tpLabel.Font = THEME.font_b
tpLabel.TextSize = 11
tpLabel.TextColor3 = THEME.accent
tpLabel.BackgroundTransparency = 1
tpLabel.Size = UDim2.new(1, -16, 0, 18)
tpLabel.Position = UDim2.new(0, 8, 0, 0)
tpLabel.TextXAlignment = Enum.TextXAlignment.Left
tpLabel.Parent = Pages[3]

local tpGrid = Instance.new("Frame")
tpGrid.Size = UDim2.new(1, -16, 0, 80)
tpGrid.BackgroundTransparency = 1
tpGrid.Parent = Pages[3]

local tpLayout = Instance.new("UIGridLayout")
tpLayout.CellSize = UDim2.new(0, 96, 0, 24)
tpLayout.CellPadding = UDim2.new(0, 6, 0, 6)
tpLayout.Parent = tpGrid

local function teleportTo(name)
    for _, desc in ipairs(_S.Workspace:GetDescendants()) do
        if desc:IsA("BasePart") and string.find(string.lower(desc.Name), string.lower(name)) then
            local char = LP.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = CFrame.new(desc.Position + Vector3.new(0, 5, 0))
                return
            end
        end
    end
end

for _, spot in ipairs(TARGET_SPOTS) do
    local b = Instance.new("TextButton")
    b.Text = spot
    b.Font = THEME.mono
    b.TextSize = 10
    b.TextColor3 = THEME.text
    b.BackgroundColor3 = THEME.panel2
    b.BorderSizePixel = 0
    b.Parent = tpGrid
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    local s = Instance.new("UIStroke", b)
    s.Color = THEME.border
    s.Thickness = 1
    b.MouseButton1Click:Connect(function() teleportTo(spot) end)
end

local InvFrame = Instance.new("Frame")
InvFrame.Size = UDim2.new(0, 200, 0, 130)
InvFrame.Position = UDim2.new(0, 14, 0, 50)
InvFrame.BackgroundColor3 = THEME.bg
InvFrame.BackgroundTransparency = 0.1
InvFrame.BorderSizePixel = 0
InvFrame.Visible = false
InvFrame.Parent = GUI
Instance.new("UICorner", InvFrame).CornerRadius = UDim.new(0, 6)
local IS = Instance.new("UIStroke", InvFrame)
IS.Color = THEME.border
IS.Thickness = 1

local InvTitle = Instance.new("TextLabel")
InvTitle.Text = "INVENTORY"
InvTitle.Font = THEME.font_b
InvTitle.TextSize = 12
InvTitle.TextColor3 = THEME.accent
InvTitle.BackgroundTransparency = 1
InvTitle.Size = UDim2.new(1, 0, 0, 22)
InvTitle.Position = UDim2.new(0, 0, 0, 6)
InvTitle.Parent = InvFrame

local InvText = Instance.new("TextLabel")
InvText.Font = THEME.mono
InvText.TextSize = 10
InvText.TextColor3 = THEME.text
InvText.BackgroundTransparency = 1
InvText.Size = UDim2.new(1, -14, 1, -28)
InvText.Position = UDim2.new(0, 7, 0, 28)
InvText.TextXAlignment = Enum.TextXAlignment.Left
InvText.TextYAlignment = Enum.TextYAlignment.Top
InvText.Text = "reading..."
InvText.Parent = InvFrame

local dragging, dragStart, startPos
Win.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Win.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
_S.UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ==================== ROLE DETECTION ====================
local function getRole(plr)
    local char = plr.Character
    if not char then return "INNOCENT", THEME.muted end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") then
            local n = string.lower(obj.Name)
            if n:find("knife") or n:find("murder") then return "MURDERER", THEME.red end
            if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "SHERIFF", THEME.accent end
        end
    end
    local bag = plr:FindFirstChild("Backpack")
    if bag then
        for _, obj in ipairs(bag:GetChildren()) do
            if obj:IsA("Tool") then
                local n = string.lower(obj.Name)
                if n:find("knife") then return "MURDERER", THEME.red end
                if n:find("gun") or n:find("revolver") then return "SHERIFF", THEME.accent end
            end
        end
    end
    return "INNOCENT", THEME.muted
end

-- ==================== ESP + TRACERS ====================
local Drawing = Drawing or nil
local tracers = {}
local espBills = {}

local function clearTracers()
    for plr, line in pairs(tracers) do
        pcall(function() line:Remove() end)
        tracers[plr] = nil
    end
end

local function clearESP()
    for plr, b in pairs(espBills) do
        pcall(function() b:Destroy() end)
        espBills[plr] = nil
    end
    clearTracers()
end

local function makeESPFor(plr)
    if espBills[plr] then return end
    local bill = Instance.new("BillboardGui")
    bill.Name = plr.Name .. "_ESP"
    bill.Size = UDim2.new(0, 160, 0, 44)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Parent = GUI

    local role = Instance.new("TextLabel")
    role.Name = "Role"
    role.Size = UDim2.new(1, 0, 0, 16)
    role.Position = UDim2.new(0, 0, 0, 0)
    role.BackgroundTransparency = 1
    role.Font = THEME.font_b
    role.TextSize = 11
    role.TextStrokeTransparency = 0
    role.TextColor3 = THEME.text
    role.Parent = bill

    local name = Instance.new("TextLabel")
    name.Name = "Name"
    name.Size = UDim2.new(1, 0, 0, 16)
    name.Position = UDim2.new(0, 0, 0, 16)
    name.BackgroundTransparency = 1
    name.Font = THEME.font
    name.TextSize = 11
    name.TextStrokeTransparency = 0
    name.TextColor3 = THEME.text
    name.Parent = bill

    local dist = Instance.new("TextLabel")
    dist.Name = "Dist"
    dist.Size = UDim2.new(1, 0, 0, 14)
    dist.Position = UDim2.new(0, 0, 0, 30)
    dist.BackgroundTransparency = 1
    dist.Font = THEME.mono
    dist.TextSize = 9
    dist.TextStrokeTransparency = 0
    dist.TextColor3 = THEME.muted
    dist.Parent = bill

    espBills[plr] = bill
end

local function updateESP()
    if not CFG.ESP.enabled then
        clearESP()
        return
    end
    local vp = Camera.ViewportSize
    local origin = Vector2.new(vp.X / 2, vp.Y)
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
            makeESPFor(plr)
            local bill = espBills[plr]
            bill.Adornee = plr.Character.Head
            local roleText, roleCol = getRole(plr)
            if CFG.Tracker.enabled then
                bill.Role.Text = roleText
                bill.Role.TextColor3 = roleCol
            else
                bill.Role.Text = ""
            end
            bill.Name.Text = plr.Name
            local dist = math.floor((LP.Character.Head.Position - plr.Character.Head.Position).Magnitude)
            bill.Dist.Text = tostring(dist) .. " studs"

            if CFG.ESP.tracers and Drawing then
                local screenPos, onScreen = Camera:WorldToViewportPoint(plr.Character.Head.Position)
                if not tracers[plr] then
                    local line = Drawing.new("Line")
                    line.Thickness = 1.5
                    line.Transparency = 0.85
                    line.Color = roleCol
                    tracers[plr] = line
                end
                local line = tracers[plr]
                if onScreen then
                    line.Visible = true
                    line.From = origin
                    line.To = Vector2.new(screenPos.X, screenPos.Y)
                    line.Color = roleCol
                else
                    line.Visible = false
                end
            end
        end
    end
end

-- ==================== HITBOX ====================
local hitboxCache = {}
local function clearHitboxes()
    for plr, box in pairs(hitboxCache) do
        pcall(function() box:Destroy() end)
        hitboxCache[plr] = nil
    end
end

local function updateHitboxes()
    if not CFG.Hitbox.enabled then
        clearHitboxes()
        return
    end
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            if not hitboxCache[plr] or not hitboxCache[plr].Parent then
                local box = Instance.new("Part")
                box.Name = "MURDERX_HITBOX"
                box.Anchored = true
                box.CanCollide = false
                box.Transparency = 0.8
                box.Color = THEME.accent
                box.Material = Enum.Material.ForceField
                box.Size = CFG.Hitbox.size
                box.Parent = _S.Workspace
                hitboxCache[plr] = box
            end
            local box = hitboxCache[plr]
            box.Size = CFG.Hitbox.size
            box.CFrame = root.CFrame
        end
    end
end

-- ==================== SILENT AIM + HARDENED BYPASS ====================
local function getClosestTarget()
    local best, bestDist, bestHead = nil, CFG.SilentAim.fov, nil
    local mousePos = _S.UIS:GetMouseLocation()
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local head = plr.Character:FindFirstChild(CFG.SilentAim.hitpart) or plr.Character:FindFirstChild("Head")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                local sp, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist = (Vector2.new(sp.X, sp.Y) - mousePos).Magnitude
                    if dist < bestDist then
                        if CFG.SilentAim.wallcheck then
                            local ray = Ray.new(Camera.CFrame.Position, head.Position - Camera.CFrame.Position)
                            local hit = _S.Workspace:FindPartOnRay(ray, LP.Character)
                            if hit and not hit:IsDescendantOf(plr.Character) then
                                continue
                            end
                        end
                        best, bestDist, bestHead = plr, dist, head
                    end
                end
            end
        end
    end
    return best, bestHead
end

if hook_ok and rawmeta then
    rawmeta.__namecall = function(self, ...)
        if checkcaller() then
            return old_namecall(self, ...)
        end
        local method = getnamecallmethod()
        if CFG.SilentAim.enabled and not checkcaller() then
            if method == "FireServer" or method == "InvokeServer" then
                local t, h = getClosestTarget()
                if t and h then
                    local args = {...}
                    for i, v in ipairs(args) do
                        if typeof(v) == "CFrame" then
                            args[i] = CFrame.new(Camera.CFrame.Position, h.Position)
                        elseif typeof(v) == "Vector3" then
                            args[i] = h.Position
                        end
                    end
                    return old_namecall(self, unpack(args))
                end
            end
        end
        return old_namecall(self, ...)
    end
end

-- ==================== FLY ====================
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

-- ==================== AUTO FARM ====================
local function autoFarm()
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    for _, obj in ipairs(_S.Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name:lower():find("coin") or obj.Name:lower():find("gun") or obj.Name:lower():find("knife")) then
            char.HumanoidRootPart.CFrame = CFrame.new(obj.Position + Vector3.new(0, 2, 0))
            break
        end
    end
end

-- ==================== INVENTORY ====================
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
        if #items > 0 then table.insert(lines, "Tools: " .. table.concat(items, ", ")) end
    end
    InvText.Text = #lines > 0 and table.concat(lines, "\n") or "no data"
end

-- ==================== MAIN LOOP ====================
_S.RunService.Heartbeat:Connect(function()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = CFG.Speed.enabled and CFG.Speed.value or 16
        hum.JumpPower = CFG.Jump.enabled and CFG.Jump.value or 50
    end

    updateESP()
    updateHitboxes()

    if CFG.Inventory.enabled then
        InvFrame.Visible = true
        updateInventory()
    else
        InvFrame.Visible = false
    end

    if CFG.Fly.enabled and flyBV and flyBG then
        local cam = Camera.CFrame
        local move = Vector3.zero
        if _S.UIS:IsKeyDown(Enum.KeyCode.W) then move += cam.LookVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.S) then move -= cam.LookVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.A) then move -= cam.RightVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.D) then move += cam.RightVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
        if _S.UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
        flyBV.Velocity = move * CFG.Fly.speed
        flyBG.CFrame = cam
    end

    local statusParts = {}
    statusParts[#statusParts + 1] = "silent aim: " .. (CFG.SilentAim.enabled and "active" or "standby")
    statusParts[#statusParts + 1] = "tracers: " .. (CFG.ESP.enabled and CFG.ESP.tracers and "active" or "standby")
    statusParts[#statusParts + 1] = "bypass: " .. (hook_ok and "active" or "limited")
    FooterTxt.Text = table.concat(statusParts, "   |   ")
end)

task.spawn(function()
    while task.wait(CFG.AutoFarm.delay) do
        if CFG.AutoFarm.enabled then pcall(autoFarm) end
    end
end)

_S.UIS.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F and not _S.UIS:GetFocusedTextBox() then
        CFG.Fly.enabled = not CFG.Fly.enabled
        setFly(CFG.Fly.enabled)
    end
end)

LP.CharacterAdded:Connect(function()
    task.wait(1)
    if CFG.Fly.enabled then setFly(true) end
end)

getgenv().MURDERX_CLEANUP = function()
    clearESP()
    clearHitboxes()
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end
    if GUI then GUI:Destroy() end
end

_G.MURDERX_DESTROY = getgenv().MURDERX_CLEANUP