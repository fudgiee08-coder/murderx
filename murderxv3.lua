-- MURDERX V3 // METALLIC EMO EDITION // by @zawwontop
-- Bulletproof Delta build | MM2 | ESP Tracers + Role ID + Silent Aim + Fly + Farm

pcall(function() setthreadidentity(8) end)
local _S = {
    Players = game:GetService("Players"),
    Workspace = game:GetService("Workspace"),
    RunService = game:GetService("RunService"),
    UIS = game:GetService("UserInputService"),
    Tween = game:GetService("TweenService"),
    CG = game:GetService("CoreGui"),
    Http = game:GetService("HttpService"),
}
local LP = _S.Players.LocalPlayer
local Camera = _S.Workspace.CurrentCamera

-- cleanup old
pcall(function()
    if _S.CG:FindFirstChild("MURDERX_V3") then _S.CG:FindFirstChild("MURDERX_V3"):Destroy() end
    if _S.CG:FindFirstChild("MURDERX_V2") then _S.CG:FindFirstChild("MURDERX_V2"):Destroy() end
    if getgenv().MURDERX_CLEANUP then pcall(getgenv().MURDERX_CLEANUP) end
end)

-- ==================== CONFIG ====================
local CFG = {
    Speed = { enabled = false, value = 32 },
    Jump = { enabled = false, value = 95 },
    ESP = { enabled = false, tracers = true },
    Tracker = { enabled = false },
    AutoFarm = { enabled = false, delay = 0.7 },
    Fly = { enabled = false, speed = 60 },
    Hitbox = { enabled = false, size = Vector3.new(8, 8, 8) },
    Inventory = { enabled = false },
    SilentAim = { enabled = false, fov = 150, hitpart = "Head", wallcheck = false },
}

-- ==================== THEME (METALLIC EMO) ====================
local T = {
    bg        = Color3.fromRGB(8, 9, 11),
    metal     = Color3.fromRGB(24, 26, 30),
    metal2    = Color3.fromRGB(34, 37, 43),
    chrome    = Color3.fromRGB(170, 176, 186),
    chromeHi  = Color3.fromRGB(220, 225, 232),
    chromeDk  = Color3.fromRGB(70, 75, 84),
    blood     = Color3.fromRGB(190, 18, 28),
    bloodHi   = Color3.fromRGB(239, 68, 68),
    text      = Color3.fromRGB(225, 228, 235),
    muted     = Color3.fromRGB(120, 126, 138),
    green     = Color3.fromRGB(74, 222, 128),
    red       = Color3.fromRGB(248, 113, 113),
    cyan      = Color3.fromRGB(34, 211, 238),
    font      = Enum.Font.Gotham,
    font_b    = Enum.Font.GothamBold,
    mono      = Enum.Font.Code,
}

-- ==================== SAFE HOOK LAYER ====================
local hooks = {}
local function tryHook(name, fn)
    local ok, err = pcall(fn)
    if ok then hooks[name] = true else hooks[name] = false end
end

local old_namecall, rawmeta
tryHook("meta", function()
    rawmeta = getrawmetatable(game)
    old_namecall = rawmeta.__namecall
    setreadonly(rawmeta, false)
end)

-- ==================== UI BUILD ====================
local GUI = Instance.new("ScreenGui")
GUI.Name = "MURDERX_V3"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = _S.CG

local function stroke(inst, col, th, trans)
    local s = Instance.new("UIStroke")
    s.Color = col or T.chrome
    s.Thickness = th or 1
    s.Transparency = trans or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = inst
    return s
end

local function corner(inst, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 4)
    c.Parent = inst
    return c
end

-- metallic gradient helper
local function metalGrad(inst, a, b)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, a or T.metal2),
        ColorSequenceKeypoint.new(0.45, b or T.metal),
        ColorSequenceKeypoint.new(0.55, a or T.metal2),
        ColorSequenceKeypoint.new(1, b or T.metal),
    })
    g.Rotation = 90
    g.Parent = inst
    return g
end

-- diamond plate / ribbed texture strip
local function ribbed(parent, size, pos, rot)
    local f = Instance.new("Frame")
    f.BackgroundTransparency = 1
    f.Size = size
    f.Position = pos
    f.Rotation = rot or 0
    f.Parent = parent
    local count = math.max(4, math.floor(size.X.Offset / 6))
    for i = 0, count do
        local bar = Instance.new("Frame")
        bar.BackgroundColor3 = T.chromeDk
        bar.BackgroundTransparency = 0.45
        bar.BorderSizePixel = 0
        bar.Size = UDim2.new(0, 2, 1, -4)
        bar.Position = UDim2.new(0, i * 6, 0, 2)
        bar.Rotation = 45
        bar.Parent = f
    end
    return f
end

-- main window
local Win = Instance.new("Frame")
Win.Name = "Window"
Win.Size = UDim2.new(0, 600, 0, 430)
Win.Position = UDim2.new(0.5, -300, 0.5, -215)
Win.BackgroundColor3 = T.bg
Win.BorderSizePixel = 0
Win.Parent = GUI
corner(Win, 2)
stroke(Win, T.chrome, 1.5, 0.1)
metalGrad(Win, T.metal2, T.metal)

-- outer drop shadow / rim
local Rim = Instance.new("Frame")
Rim.Size = UDim2.new(1, -8, 1, -8)
Rim.Position = UDim2.new(0, 4, 0, 4)
Rim.BackgroundTransparency = 1
Rim.Parent = Win
stroke(Rim, T.chromeDk, 1, 0.5)

-- top blood wire
local TopWire = Instance.new("Frame")
TopWire.Size = UDim2.new(1, 0, 0, 2)
TopWire.BackgroundColor3 = T.blood
TopWire.BorderSizePixel = 0
TopWire.Parent = Win

-- header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 58)
Header.BackgroundColor3 = T.metal
Header.BorderSizePixel = 0
Header.Parent = Win
metalGrad(Header, T.metal2, T.metal)
ribbed(Header, UDim2.new(0, 160, 0, 8), UDim2.new(1, -170, 0, 6), 0)
ribbed(Header, UDim2.new(0, 160, 0, 8), UDim2.new(1, -170, 0, 42), 0)

local Title = Instance.new("TextLabel")
Title.Text = "MURDERX"
Title.Font = T.font_b
Title.TextSize = 24
Title.TextColor3 = T.chromeHi
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0, 200, 0, 28)
Title.Position = UDim2.new(0, 20, 0, 8)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Sub = Instance.new("TextLabel")
Sub.Text = "V3 // METALLIC EMO // @zawwontop"
Sub.Font = T.mono
Sub.TextSize = 10
Sub.TextColor3 = T.muted
Sub.BackgroundTransparency = 1
Sub.Size = UDim2.new(0, 260, 0, 14)
Sub.Position = UDim2.new(0, 22, 0, 35)
Sub.TextXAlignment = Enum.TextXAlignment.Left
Sub.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Text = "✕"
CloseBtn.Font = T.font_b
CloseBtn.TextSize = 16
CloseBtn.TextColor3 = T.chrome
CloseBtn.BackgroundColor3 = T.bg
CloseBtn.BorderSizePixel = 0
CloseBtn.Size = UDim2.new(0, 28, 0, 24)
CloseBtn.Position = UDim2.new(1, -40, 0, 14)
CloseBtn.Parent = Header
corner(CloseBtn, 2)
stroke(CloseBtn, T.chromeDk, 1, 0.2)
CloseBtn.MouseButton1Click:Connect(function() Win.Visible = false end)

-- floating pill
local Pill = Instance.new("TextButton")
Pill.Text = "MURDERX"
Pill.Font = T.font_b
Pill.TextSize = 11
Pill.TextColor3 = T.chromeHi
Pill.BackgroundColor3 = T.metal
Pill.BorderSizePixel = 0
Pill.Size = UDim2.new(0, 92, 0, 28)
Pill.Position = UDim2.new(0, 14, 0, 14)
Pill.Parent = GUI
corner(Pill, 2)
stroke(Pill, T.blood, 1, 0.1)
metalGrad(Pill, T.metal2, T.metal)
Pill.MouseButton1Click:Connect(function() Win.Visible = not Win.Visible end)

-- tab bar
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -40, 0, 32)
TabBar.Position = UDim2.new(0, 20, 0, 68)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Win
local TL = Instance.new("UIListLayout")
TL.FillDirection = Enum.FillDirection.Horizontal
TL.Padding = UDim.new(0, 6)
TL.Parent = TabBar

local Pages, Tabs = {}, {}
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -40, 1, -164)
Content.Position = UDim2.new(0, 20, 0, 108)
Content.BackgroundColor3 = T.metal
Content.BorderSizePixel = 0
Content.Parent = Win
corner(Content, 2)
stroke(Content, T.chromeDk, 1, 0.3)
metalGrad(Content, T.metal2, T.metal)

local function newPage(i)
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, -8, 1, -8)
    p.Position = UDim2.new(0, 4, 0, 4)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = T.blood
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.Parent = Content
    p.Visible = (i == 1)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 6)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = p
    return p
end

Pages[1] = newPage(1)
Pages[2] = newPage(2)
Pages[3] = newPage(3)

local function tabBtn(name, idx)
    local b = Instance.new("TextButton")
    b.Text = name
    b.Font = T.font_b
    b.TextSize = 11
    b.TextColor3 = T.chrome
    b.BackgroundColor3 = T.metal
    b.BorderSizePixel = 0
    b.Size = UDim2.new(0, 110, 0, 26)
    b.Parent = TabBar
    corner(b, 2)
    stroke(b, T.chromeDk, 1, 0.3)
    b.MouseButton1Click:Connect(function()
        for i, p in ipairs(Pages) do p.Visible = (i == idx) end
        for i, tb in ipairs(Tabs) do
            tb.TextColor3 = (i == idx) and T.bloodHi or T.chrome
            tb.BackgroundColor3 = (i == idx) and T.metal2 or T.metal
        end
    end)
    Tabs[idx] = b
end
tabBtn("MAIN", 1)
tabBtn("COMBAT", 2)
tabBtn("MISC", 3)
Tabs[1].TextColor3 = T.bloodHi

-- footer status bar
local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 28)
Footer.Position = UDim2.new(0, 0, 1, -32)
Footer.BackgroundColor3 = T.metal
Footer.BorderSizePixel = 0
Footer.Parent = Win
metalGrad(Footer, T.metal2, T.metal)

local FooterTxt = Instance.new("TextLabel")
FooterTxt.Text = "ready // @zawwontop"
FooterTxt.Font = T.mono
FooterTxt.TextSize = 10
FooterTxt.TextColor3 = T.muted
FooterTxt.BackgroundTransparency = 1
FooterTxt.Size = UDim2.new(1, -20, 1, 0)
FooterTxt.Position = UDim2.new(0, 12, 0, 0)
FooterTxt.TextXAlignment = Enum.TextXAlignment.Left
FooterTxt.Parent = Footer

-- components
local function makeToggle(parent, key, label, sub)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -12, 0, 38)
    holder.BackgroundColor3 = T.metal2
    holder.BorderSizePixel = 0
    holder.Parent = parent
    corner(holder, 2)
    stroke(holder, T.chromeDk, 1, 0.4)

    local b = Instance.new("TextButton")
    b.Text = ""
    b.BackgroundTransparency = 1
    b.Size = UDim2.new(1, 0, 1, 0)
    b.Parent = holder

    local lbl = Instance.new("TextLabel")
    lbl.Text = label
    lbl.Font = T.font_b
    lbl.TextSize = 12
    lbl.TextColor3 = T.text
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -70, 0, 16)
    lbl.Position = UDim2.new(0, 12, 0, sub and 4 or 11)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    if sub then
        local s = Instance.new("TextLabel")
        s.Text = sub
        s.Font = T.font
        s.TextSize = 9
        s.TextColor3 = T.muted
        s.BackgroundTransparency = 1
        s.Size = UDim2.new(1, -70, 0, 12)
        s.Position = UDim2.new(0, 12, 0, 20)
        s.TextXAlignment = Enum.TextXAlignment.Left
        s.Parent = holder
    end

    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 32, 0, 16)
    pill.Position = UDim2.new(1, -44, 0.5, -8)
    pill.BackgroundColor3 = T.bg
    pill.BorderSizePixel = 0
    pill.Parent = holder
    corner(pill, 8)
    stroke(pill, T.chromeDk, 1, 0.3)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new(0, 2, 0.5, -6)
    knob.BackgroundColor3 = T.chromeDk
    knob.BorderSizePixel = 0
    knob.Parent = pill
    corner(knob, 6)

    local function render()
        local on = CFG[key].enabled
        _S.Tween:Create(pill, TweenInfo.new(0.15), { BackgroundColor3 = on and T.blood or T.bg }):Play()
        _S.Tween:Create(knob, TweenInfo.new(0.15), {
            BackgroundColor3 = on and T.chromeHi or T.chromeDk,
            Position = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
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
    holder.Size = UDim2.new(1, -12, 0, 42)
    holder.BackgroundColor3 = T.metal2
    holder.BorderSizePixel = 0
    holder.Parent = parent
    corner(holder, 2)
    stroke(holder, T.chromeDk, 1, 0.4)

    local lbl = Instance.new("TextLabel")
    lbl.Text = label .. ": " .. tostring(math.floor(init))
    lbl.Font = T.font_b
    lbl.TextSize = 11
    lbl.TextColor3 = T.text
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -24, 0, 16)
    lbl.Position = UDim2.new(0, 12, 0, 4)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local track = Instance.new("Frame")
    track.BackgroundColor3 = T.bg
    track.BorderSizePixel = 0
    track.Size = UDim2.new(1, -24, 0, 4)
    track.Position = UDim2.new(0, 12, 0, 28)
    track.Parent = holder
    corner(track, 2)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = T.blood
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new((init - min) / (max - min), 0, 1, 0)
    fill.Parent = track
    corner(fill, 2)

    local knob = Instance.new("TextButton")
    knob.Text = ""
    knob.BackgroundColor3 = T.chromeHi
    knob.BorderSizePixel = 0
    knob.Size = UDim2.new(0, 8, 0, 8)
    knob.Position = UDim2.new((init - min) / (max - min), -4, 0.5, -4)
    knob.Parent = track
    corner(knob, 4)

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
            local pos = math.clamp((i.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
            local val = min + (max - min) * pos
            fill.Size = UDim2.new(pos, 0, 1, 0)
            knob.Position = UDim2.new(pos, -4, 0.5, -4)
            lbl.Text = label .. ": " .. tostring(math.floor(val))
            onChange(val)
        end
    end)
end

-- populate pages
makeToggle(Pages[1], "Speed", "Speed", "Adjust movement speed")
makeToggle(Pages[1], "Jump", "Jump Power", "Modify jump height")
makeToggle(Pages[1], "Fly", "Fly", "WASD + Space/Ctrl flight")
makeToggle(Pages[1], "Hitbox", "Hitbox Visualizer", "Display player hitboxes")
makeSlider(Pages[1], "Speed", 16, 120, 32, function(v) CFG.Speed.value = v end)
makeSlider(Pages[1], "Jump", 50, 250, 95, function(v) CFG.Jump.value = v end)
makeSlider(Pages[1], "Fly Speed", 20, 200, 60, function(v) CFG.Fly.speed = v end)

makeToggle(Pages[2], "SilentAim", "Silent Aim", "Internal aim resolver")
makeToggle(Pages[2], "ESP", "ESP + Tracers", "Highlight players + tracer lines")
makeToggle(Pages[2], "Tracker", "Player Tracker", "Innocent / Sheriff / Killer")
makeSlider(Pages[2], "Aim FOV", 40, 300, 150, function(v) CFG.SilentAim.fov = v end)

makeToggle(Pages[3], "AutoFarm", "Auto Farm", "Automate loot collection")
makeToggle(Pages[3], "Inventory", "Inventory Viewer", "View collectible information")

-- teleport grid
local tpLbl = Instance.new("TextLabel")
tpLbl.Text = "TELEPORT"
tpLbl.Font = T.font_b
tpLbl.TextSize = 11
tpLbl.TextColor3 = T.bloodHi
tpLbl.BackgroundTransparency = 1
tpLbl.Size = UDim2.new(1, -12, 0, 18)
tpLbl.Position = UDim2.new(0, 6, 0, 0)
tpLbl.TextXAlignment = Enum.TextXAlignment.Left
tpLbl.Parent = Pages[3]

local tpGrid = Instance.new("Frame")
tpGrid.Size = UDim2.new(1, -12, 0, 72)
tpGrid.BackgroundTransparency = 1
tpGrid.Parent = Pages[3]
local TPL = Instance.new("UIGridLayout")
TPL.CellSize = UDim2.new(0, 100, 0, 22)
TPL.CellPadding = UDim2.new(0, 6, 0, 6)
TPL.Parent = tpGrid

local function tpTo(name)
    for _, d in ipairs(_S.Workspace:GetDescendants()) do
        if d:IsA("BasePart") and string.find(string.lower(d.Name), string.lower(name)) then
            local ch = LP.Character
            if ch and ch:FindFirstChild("HumanoidRootPart") then
                ch.HumanoidRootPart.CFrame = CFrame.new(d.Position + Vector3.new(0, 5, 0))
                return
            end
        end
    end
end

for _, spot in ipairs({"Lobby", "Main", "Kitchen", "Hallway", "Attic", "Spawn"}) do
    local b = Instance.new("TextButton")
    b.Text = spot
    b.Font = T.mono
    b.TextSize = 10
    b.TextColor3 = T.text
    b.BackgroundColor3 = T.metal2
    b.BorderSizePixel = 0
    b.Parent = tpGrid
    corner(b, 2)
    stroke(b, T.chromeDk, 1, 0.4)
    b.MouseButton1Click:Connect(function() tpTo(spot) end)
end

-- inventory viewer
local InvFrame = Instance.new("Frame")
InvFrame.Size = UDim2.new(0, 210, 0, 130)
InvFrame.Position = UDim2.new(0, 14, 0, 50)
InvFrame.BackgroundColor3 = T.bg
InvFrame.BorderSizePixel = 0
InvFrame.Visible = false
InvFrame.Parent = GUI
corner(InvFrame, 2)
stroke(InvFrame, T.chrome, 1, 0.2)
metalGrad(InvFrame, T.metal2, T.metal)

local InvTitle = Instance.new("TextLabel")
InvTitle.Text = "INVENTORY"
InvTitle.Font = T.font_b
InvTitle.TextSize = 11
InvTitle.TextColor3 = T.bloodHi
InvTitle.BackgroundTransparency = 1
InvTitle.Size = UDim2.new(1, 0, 0, 20)
InvTitle.Position = UDim2.new(0, 0, 0, 5)
InvTitle.Parent = InvFrame

local InvText = Instance.new("TextLabel")
InvText.Font = T.mono
InvText.TextSize = 10
InvText.TextColor3 = T.text
InvText.BackgroundTransparency = 1
InvText.Size = UDim2.new(1, -14, 1, -26)
InvText.Position = UDim2.new(0, 7, 0, 26)
InvText.TextXAlignment = Enum.TextXAlignment.Left
InvText.TextYAlignment = Enum.TextYAlignment.Top
InvText.Text = "reading..."
InvText.Parent = InvFrame

-- drag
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
local function roleOf(plr)
    local ch = plr.Character
    if not ch then return "INNOCENT", T.muted end
    for _, o in ipairs(ch:GetChildren()) do
        if o:IsA("Tool") then
            local n = string.lower(o.Name)
            if n:find("knife") or n:find("murder") then return "KILLER", T.bloodHi end
            if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "SHERIFF", T.cyan end
        end
    end
    local bag = plr:FindFirstChild("Backpack")
    if bag then
        for _, o in ipairs(bag:GetChildren()) do
            if o:IsA("Tool") then
                local n = string.lower(o.Name)
                if n:find("knife") then return "KILLER", T.bloodHi end
                if n:find("gun") or n:find("revolver") then return "SHERIFF", T.cyan end
            end
        end
    end
    return "INNOCENT", T.muted
end

-- ==================== ESP + TRACERS ====================
local Drawing = (typeof(Drawing) == "table") and Drawing or nil
local tracers, espBills = {}, {}

local function clearTracers()
    for p, l in pairs(tracers) do
        pcall(function() l:Remove() end)
        tracers[p] = nil
    end
end

local function clearESP()
    for p, b in pairs(espBills) do
        pcall(function() b:Destroy() end)
        espBills[p] = nil
    end
    clearTracers()
end

local function makeESPFor(plr)
    if espBills[plr] then return end
    local bill = Instance.new("BillboardGui")
    bill.Name = plr.Name .. "_M3"
    bill.Size = UDim2.new(0, 160, 0, 44)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Parent = GUI

    local role = Instance.new("TextLabel")
    role.Size = UDim2.new(1, 0, 0, 15)
    role.BackgroundTransparency = 1
    role.Font = T.font_b
    role.TextSize = 11
    role.TextStrokeTransparency = 0
    role.TextColor3 = T.text
    role.Parent = bill

    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1, 0, 0, 15)
    nm.Position = UDim2.new(0, 0, 0, 15)
    nm.BackgroundTransparency = 1
    nm.Font = T.font
    nm.TextSize = 11
    nm.TextStrokeTransparency = 0
    nm.TextColor3 = T.text
    nm.Parent = bill

    local dist = Instance.new("TextLabel")
    dist.Size = UDim2.new(1, 0, 0, 14)
    dist.Position = UDim2.new(0, 0, 0, 30)
    dist.BackgroundTransparency = 1
    dist.Font = T.mono
    dist.TextSize = 9
    dist.TextStrokeTransparency = 0
    dist.TextColor3 = T.muted
    dist.Parent = bill

    espBills[plr] = { bill = bill, role = role, name = nm, dist = dist }
end

local function updateESP()
    if not CFG.ESP.enabled then clearESP() return end
    local vp = Camera.ViewportSize
    local origin = Vector2.new(vp.X / 2, vp.Y)

    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
            makeESPFor(plr)
            local e = espBills[plr]
            e.bill.Adornee = plr.Character.Head
            local rtxt, rcol = roleOf(plr)
            e.role.Text = CFG.Tracker.enabled and rtxt or ""
            e.role.TextColor3 = rcol
            e.name.Text = plr.Name
            local d = math.floor((LP.Character.Head.Position - plr.Character.Head.Position).Magnitude)
            e.dist.Text = d .. " studs"

            if CFG.ESP.tracers and Drawing then
                local sp, on = Camera:WorldToViewportPoint(plr.Character.Head.Position)
                if not tracers[plr] then
                    local line = Drawing.new("Line")
                    line.Thickness = 1.5
                    line.Transparency = 0.85
                    line.Color = rcol
                    tracers[plr] = line
                end
                local l = tracers[plr]
                l.Visible = on
                if on then
                    l.From = origin
                    l.To = Vector2.new(sp.X, sp.Y)
                    l.Color = rcol
                end
            end
        end
    end
end

-- hitbox
local hbCache = {}
local function clearHB()
    for p, b in pairs(hbCache) do
        pcall(function() b:Destroy() end)
        hbCache[p] = nil
    end
end

local function updateHB()
    if not CFG.Hitbox.enabled then clearHB() return end
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            if not hbCache[plr] or not hbCache[plr].Parent then
                local box = Instance.new("Part")
                box.Name = "M3_HITBOX"
                box.Anchored = true
                box.CanCollide = false
                box.Transparency = 0.82
                box.Color = T.blood
                box.Material = Enum.Material.ForceField
                box.Size = CFG.Hitbox.size
                box.Parent = _S.Workspace
                hbCache[plr] = box
            end
            hbCache[plr].Size = CFG.Hitbox.size
            hbCache[plr].CFrame = root.CFrame
        end
    end
end

-- ==================== SILENT AIM ====================
local function closestTarget()
    local best, bestD, bestH = nil, CFG.SilentAim.fov, nil
    local mp = _S.UIS:GetMouseLocation()
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local head = plr.Character:FindFirstChild(CFG.SilentAim.hitpart) or plr.Character:FindFirstChild("Head")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                local sp, on = Camera:WorldToViewportPoint(head.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - mp).Magnitude
                    if d < bestD then
                        if CFG.SilentAim.wallcheck then
                            local ray = Ray.new(Camera.CFrame.Position, head.Position - Camera.CFrame.Position)
                            local hit = _S.Workspace:FindPartOnRay(ray, LP.Character)
                            if hit and not hit:IsDescendantOf(plr.Character) then
                                -- skip
                            else
                                best, bestD, bestH = plr, d, head
                            end
                        else
                            best, bestD, bestH = plr, d, head
                        end
                    end
                end
            end
        end
    end
    return best, bestH
end

if hooks["meta"] and old_namecall then
    tryHook("namecall", function()
        rawmeta.__namecall = function(self, ...)
            if checkcaller() then return old_namecall(self, ...) end
            local m = getnamecallmethod()
            if CFG.SilentAim.enabled and (m == "FireServer" or m == "InvokeServer") then
                local t, h = closestTarget()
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
            return old_namecall(self, ...)
        end
    end)
end

-- ==================== FLY ====================
local flyBV, flyBG
local function setFly(on)
    if on then
        local ch = LP.Character
        if not ch or not ch:FindFirstChild("HumanoidRootPart") then return end
        local root = ch.HumanoidRootPart
        flyBV = root:FindFirstChild("M3_FLY") or Instance.new("BodyVelocity")
        flyBV.Name = "M3_FLY"
        flyBV.Velocity = Vector3.zero
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Parent = root
        flyBG = root:FindFirstChild("M3_GYRO") or Instance.new("BodyGyro")
        flyBG.Name = "M3_GYRO"
        flyBG.P = 1e4
        flyBG.D = 500
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.Parent = root
    else
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyBG then flyBG:Destroy() flyBG = nil end
    end
end

-- ==================== AUTOFARM ====================
local function autoFarm()
    local ch = LP.Character
    if not ch or not ch:FindFirstChild("HumanoidRootPart") then return end
    for _, o in ipairs(_S.Workspace:GetDescendants()) do
        if o:IsA("BasePart") and (o.Name:lower():find("coin") or o.Name:lower():find("gun") or o.Name:lower():find("knife")) then
            ch.HumanoidRootPart.CFrame = CFrame.new(o.Position + Vector3.new(0, 2, 0))
            return
        end
    end
end

-- ==================== INVENTORY ====================
local function updateInv()
    local lines = {}
    local ls = LP:FindFirstChild("leaderstats")
    if ls then
        for _, s in ipairs(ls:GetChildren()) do
            table.insert(lines, s.Name .. ": " .. tostring(s.Value))
        end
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

-- ==================== LOOP ====================
_S.RunService.Heartbeat:Connect(function()
    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = CFG.Speed.enabled and CFG.Speed.value or 16
        hum.JumpPower = CFG.Jump.enabled and CFG.Jump.value or 50
    end

    updateESP()
    updateHB()

    InvFrame.Visible = CFG.Inventory.enabled
    if CFG.Inventory.enabled then updateInv() end

    if CFG.Fly.enabled and flyBV and flyBG then
        local cam = Camera.CFrame
        local mv = Vector3.zero
        if _S.UIS:IsKeyDown(Enum.KeyCode.W) then mv += cam.LookVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.S) then mv -= cam.LookVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.A) then mv -= cam.RightVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.D) then mv += cam.RightVector end
        if _S.UIS:IsKeyDown(Enum.KeyCode.Space) then mv += Vector3.new(0, 1, 0) end
        if _S.UIS:IsKeyDown(Enum.KeyCode.LeftControl) then mv -= Vector3.new(0, 1, 0) end
        flyBV.Velocity = mv * CFG.Fly.speed
        flyBG.CFrame = cam
    end

    FooterTxt.Text = string.format("silent: %s  //  tracers: %s  //  hook: %s  //  @zawwontop",
        CFG.SilentAim.enabled and "ON" or "off",
        (CFG.ESP.enabled and CFG.ESP.tracers) and "ON" or "off",
        hooks["meta"] and "live" or "limited")
end)

task.spawn(function()
    while task.wait(CFG.AutoFarm.delay) do
        if CFG.AutoFarm.enabled then pcall(autoFarm) end
    end
end)

_S.UIS.InputBegan:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.F and not _S.UIS:GetFocusedTextBox() then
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
    clearHB()
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end
    if GUI then GUI:Destroy() end
end
_G.MURDERX_DESTROY = getgenv().MURDERX_CLEANUP