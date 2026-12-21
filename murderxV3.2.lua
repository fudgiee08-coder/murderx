-- MURDERX V3.2 // MONO FORMAL // by @zawwontop
-- + Auto-Pickup + Auto-Stab / Auto-Shoot

pcall(function() setthreadidentity(8) end)

local _S = {
    Players = game:GetService("Players"),
    Workspace = game:GetService("Workspace"),
    RunService = game:GetService("RunService"),
    UIS = game:GetService("UserInputService"),
    Tween = game:GetService("TweenService"),
    CG = game:GetService("CoreGui"),
}

local LP = _S.Players.LocalPlayer
local Camera = _S.Workspace.CurrentCamera

pcall(function()
    for _, n in ipairs({"MURDERX_V3.2", "MURDERX_V3.1", "MURDERX_V3", "MURDERX_V2"}) do
        local old = _S.CG:FindFirstChild(n)
        if old then old:Destroy() end
    end
    if getgenv().MURDERX_CLEANUP then pcall(getgenv().MURDERX_CLEANUP) end
end)

local CFG = {
    Speed = { enabled = false, value = 32 },
    Jump = { enabled = false, value = 95 },
    Fly = { enabled = false, speed = 60 },
    Hitbox = { enabled = false, size = Vector3.new(8, 8, 8) },
    ESP = { enabled = false, tracers = true },
    Tracker = { enabled = false },
    SilentAim = { enabled = false, fov = 150, hitpart = "Head", wallcheck = false },
    AutoCombat = { enabled = false, stabRange = 14, shootRange = 220, delay = 0.08 },
    AutoPickup = { enabled = false, range = 90, delay = 0.35 },
    AutoFarm = { enabled = false, delay = 0.7 },
    Inventory = { enabled = false },
}

local T = {
    bg     = Color3.fromRGB(6, 6, 6),
    panel  = Color3.fromRGB(12, 12, 12),
    panel2 = Color3.fromRGB(18, 18, 18),
    line   = Color3.fromRGB(65, 65, 65),
    white  = Color3.fromRGB(245, 245, 245),
    gray   = Color3.fromRGB(145, 145, 145),
    dim    = Color3.fromRGB(85, 85, 85),
    green  = Color3.fromRGB(34, 197, 94),
    red    = Color3.fromRGB(220, 38, 38),
    blue   = Color3.fromRGB(59, 130, 246),
    font   = Enum.Font.Gotham,
    font_b = Enum.Font.GothamBold,
    mono   = Enum.Font.Code,
}

-- safe hooks
local hooks = { meta = false }
local rawmeta, old_namecall
pcall(function()
    rawmeta = getrawmetatable(game)
    old_namecall = rawmeta.__namecall
    setreadonly(rawmeta, false)
    hooks.meta = true
end)

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "MURDERX_V3.2"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = _S.CG

local function stroke(i, c, t, tr)
    local s = Instance.new("UIStroke")
    s.Color = c or T.line
    s.Thickness = t or 1
    s.Transparency = tr or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = i
    return s
end

local Win = Instance.new("Frame")
Win.Size = UDim2.new(0, 560, 0, 430)
Win.Position = UDim2.new(0.5, -280, 0.5, -215)
Win.BackgroundColor3 = T.bg
Win.BorderSizePixel = 0
Win.Parent = GUI
Instance.new("UICorner", Win).CornerRadius = UDim.new(0, 2)
stroke(Win, T.white, 1, 0.25)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 52)
Header.BackgroundColor3 = T.panel
Header.BorderSizePixel = 0
Header.Parent = Win
stroke(Header, T.line, 1, 0.4)

local Title = Instance.new("TextLabel")
Title.Text = "MURDERX"
Title.Font = T.font_b
Title.TextSize = 20
Title.TextColor3 = T.white
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0, 200, 0, 24)
Title.Position = UDim2.new(0, 18, 0, 8)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Sub = Instance.new("TextLabel")
Sub.Text = "v3.2 // @zawwontop"
Sub.Font = T.mono
Sub.TextSize = 10
Sub.TextColor3 = T.gray
Sub.BackgroundTransparency = 1
Sub.Size = UDim2.new(0, 200, 0, 14)
Sub.Position = UDim2.new(0, 18, 0, 30)
Sub.TextXAlignment = Enum.TextXAlignment.Left
Sub.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Text = "×"
CloseBtn.Font = T.font_b
CloseBtn.TextSize = 18
CloseBtn.TextColor3 = T.gray
CloseBtn.BackgroundTransparency = 1
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0, 12)
CloseBtn.Parent = Header
CloseBtn.MouseButton1Click:Connect(function() Win.Visible = false end)

local Pill = Instance.new("TextButton")
Pill.Text = "MURDERX"
Pill.Font = T.font_b
Pill.TextSize = 11
Pill.TextColor3 = T.white
Pill.BackgroundColor3 = T.bg
Pill.BorderSizePixel = 0
Pill.Size = UDim2.new(0, 88, 0, 26)
Pill.Position = UDim2.new(0, 14, 0, 14)
Pill.Parent = GUI
Instance.new("UICorner", Pill).CornerRadius = UDim.new(0, 2)
stroke(Pill, T.white, 1, 0.35)
Pill.MouseButton1Click:Connect(function() Win.Visible = not Win.Visible end)

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -36, 0, 28)
TabBar.Position = UDim2.new(0, 18, 0, 62)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Win
local TL = Instance.new("UIListLayout")
TL.FillDirection = Enum.FillDirection.Horizontal
TL.Padding = UDim.new(0, 6)
TL.Parent = TabBar

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -36, 1, -136)
Content.Position = UDim2.new(0, 18, 0, 96)
Content.BackgroundColor3 = T.panel
Content.BorderSizePixel = 0
Content.Parent = Win
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 2)
stroke(Content, T.line, 1, 0.4)

local Pages, Tabs = {}, {}

local function newPage(i)
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, -10, 1, -10)
    p.Position = UDim2.new(0, 5, 0, 5)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = T.gray
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.Parent = Content
    p.Visible = (i == 1)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 5)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = p
    return p
end

Pages[1], Pages[2], Pages[3] = newPage(1), newPage(2), newPage(3)

local function tabBtn(name, idx)
    local b = Instance.new("TextButton")
    b.Text = name
    b.Font = T.font_b
    b.TextSize = 10
    b.TextColor3 = T.gray
    b.BackgroundColor3 = T.panel
    b.BorderSizePixel = 0
    b.Size = UDim2.new(0, 100, 0, 24)
    b.Parent = TabBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 2)
    stroke(b, T.line, 1, 0.5)
    b.MouseButton1Click:Connect(function()
        for i, p in ipairs(Pages) do p.Visible = (i == idx) end
        for i, tb in ipairs(Tabs) do
            tb.TextColor3 = (i == idx) and T.white or T.gray
            tb.BackgroundColor3 = (i == idx) and T.panel2 or T.panel
        end
    end)
    Tabs[idx] = b
end
tabBtn("MAIN", 1)
tabBtn("COMBAT", 2)
tabBtn("MISC", 3)
Tabs[1].TextColor3 = T.white
Tabs[1].BackgroundColor3 = T.panel2

local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 24)
Footer.Position = UDim2.new(0, 0, 1, -24)
Footer.BackgroundColor3 = T.panel
Footer.BorderSizePixel = 0
Footer.Parent = Win
stroke(Footer, T.line, 1, 0.5)

local FooterTxt = Instance.new("TextLabel")
FooterTxt.Text = "ready"
FooterTxt.Font = T.mono
FooterTxt.TextSize = 9
FooterTxt.TextColor3 = T.gray
FooterTxt.BackgroundTransparency = 1
FooterTxt.Size = UDim2.new(1, -16, 1, 0)
FooterTxt.Position = UDim2.new(0, 10, 0, 0)
FooterTxt.TextXAlignment = Enum.TextXAlignment.Left
FooterTxt.Parent = Footer

local function makeToggle(parent, key, label, sub)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -8, 0, sub and 36 or 28)
    holder.BackgroundColor3 = T.panel2
    holder.BorderSizePixel = 0
    holder.Parent = parent
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 2)
    stroke(holder, T.line, 1, 0.6)

    local b = Instance.new("TextButton")
    b.Text = ""
    b.BackgroundTransparency = 1
    b.Size = UDim2.new(1, 0, 1, 0)
    b.Parent = holder

    local lbl = Instance.new("TextLabel")
    lbl.Text = label
    lbl.Font = T.font_b
    lbl.TextSize = 11
    lbl.TextColor3 = T.white
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -60, 0, 14)
    lbl.Position = UDim2.new(0, 10, 0, sub and 3 or 7)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    if sub then
        local s = Instance.new("TextLabel")
        s.Text = sub
        s.Font = T.font
        s.TextSize = 8
        s.TextColor3 = T.dim
        s.BackgroundTransparency = 1
        s.Size = UDim2.new(1, -60, 0, 10)
        s.Position = UDim2.new(0, 10, 0, 18)
        s.TextXAlignment = Enum.TextXAlignment.Left
        s.Parent = holder
    end

    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, 14, 0, 14)
    box.Position = UDim2.new(1, -24, 0.5, -7)
    box.BackgroundColor3 = T.bg
    box.BorderSizePixel = 0
    box.Parent = holder
    stroke(box, T.gray, 1, 0.3)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 8, 0, 8)
    dot.Position = UDim2.new(0.5, -4, 0.5, -4)
    dot.BackgroundColor3 = T.white
    dot.BorderSizePixel = 0
    dot.Visible = false
    dot.Parent = box

    b.MouseButton1Click:Connect(function()
        CFG[key].enabled = not CFG[key].enabled
        dot.Visible = CFG[key].enabled
        box.BackgroundColor3 = CFG[key].enabled and T.white or T.bg
        dot.BackgroundColor3 = CFG[key].enabled and T.bg or T.white
    end)
    return holder
end

local function makeSlider(parent, label, min, max, init, onChange)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -8, 0, 40)
    holder.BackgroundColor3 = T.panel2
    holder.BorderSizePixel = 0
    holder.Parent = parent
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 2)
    stroke(holder, T.line, 1, 0.6)

    local lbl = Instance.new("TextLabel")
    lbl.Text = label .. ": " .. tostring(math.floor(init))
    lbl.Font = T.font_b
    lbl.TextSize = 10
    lbl.TextColor3 = T.white
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -20, 0, 14)
    lbl.Position = UDim2.new(0, 10, 0, 4)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = holder

    local track = Instance.new("Frame")
    track.BackgroundColor3 = T.bg
    track.BorderSizePixel = 0
    track.Size = UDim2.new(1, -20, 0, 3)
    track.Position = UDim2.new(0, 10, 0, 26)
    track.Parent = holder

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = T.white
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new((init - min) / (max - min), 0, 1, 0)
    fill.Parent = track

    local knob = Instance.new("TextButton")
    knob.Text = ""
    knob.BackgroundColor3 = T.white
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

-- MAIN
makeToggle(Pages[1], "Speed", "Speed")
makeToggle(Pages[1], "Jump", "Jump Power")
makeToggle(Pages[1], "Fly", "Fly")
makeToggle(Pages[1], "Hitbox", "Hitbox Visualizer")
makeSlider(Pages[1], "Speed", 16, 120, 32, function(v) CFG.Speed.value = v end)
makeSlider(Pages[1], "Jump", 50, 250, 95, function(v) CFG.Jump.value = v end)
makeSlider(Pages[1], "Fly Speed", 20, 200, 60, function(v) CFG.Fly.speed = v end)

-- COMBAT
makeToggle(Pages[2], "SilentAim", "Silent Aim")
makeToggle(Pages[2], "AutoCombat", "Auto-Stab / Auto-Shoot")
makeToggle(Pages[2], "ESP", "ESP + Tracers")
makeToggle(Pages[2], "Tracker", "Player Tracker")
makeSlider(Pages[2], "Aim FOV", 40, 300, 150, function(v) CFG.SilentAim.fov = v end)
makeSlider(Pages[2], "Stab Range", 6, 30, 14, function(v) CFG.AutoCombat.stabRange = v end)
makeSlider(Pages[2], "Shoot Range", 40, 400, 220, function(v) CFG.AutoCombat.shootRange = v end)

-- MISC
makeToggle(Pages[3], "AutoPickup", "Auto-Pickup / Vacuum")
makeToggle(Pages[3], "AutoFarm", "Auto Farm")
makeToggle(Pages[3], "Inventory", "Inventory Viewer")
makeSlider(Pages[3], "Pickup Range", 20, 200, 90, function(v) CFG.AutoPickup.range = v end)

local tpLbl = Instance.new("TextLabel")
tpLbl.Text = "TELEPORT"
tpLbl.Font = T.font_b
tpLbl.TextSize = 10
tpLbl.TextColor3 = T.gray
tpLbl.BackgroundTransparency = 1
tpLbl.Size = UDim2.new(1, -8, 0, 16)
tpLbl.Position = UDim2.new(0, 6, 0, 0)
tpLbl.TextXAlignment = Enum.TextXAlignment.Left
tpLbl.Parent = Pages[3]

local tpGrid = Instance.new("Frame")
tpGrid.Size = UDim2.new(1, -8, 0, 68)
tpGrid.BackgroundTransparency = 1
tpGrid.Parent = Pages[3]
local TPL = Instance.new("UIGridLayout")
TPL.CellSize = UDim2.new(0, 96, 0, 20)
TPL.CellPadding = UDim2.new(0, 5, 0, 5)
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
    b.TextSize = 9
    b.TextColor3 = T.white
    b.BackgroundColor3 = T.panel2
    b.BorderSizePixel = 0
    b.Parent = tpGrid
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 2)
    stroke(b, T.line, 1, 0.5)
    b.MouseButton1Click:Connect(function() tpTo(spot) end)
end

local InvFrame = Instance.new("Frame")
InvFrame.Size = UDim2.new(0, 200, 0, 120)
InvFrame.Position = UDim2.new(0, 14, 0, 48)
InvFrame.BackgroundColor3 = T.bg
InvFrame.BorderSizePixel = 0
InvFrame.Visible = false
InvFrame.Parent = GUI
Instance.new("UICorner", InvFrame).CornerRadius = UDim.new(0, 2)
stroke(InvFrame, T.white, 1, 0.3)

local InvTitle = Instance.new("TextLabel")
InvTitle.Text = "INVENTORY"
InvTitle.Font = T.font_b
InvTitle.TextSize = 10
InvTitle.TextColor3 = T.white
InvTitle.BackgroundTransparency = 1
InvTitle.Size = UDim2.new(1, 0, 0, 18)
InvTitle.Position = UDim2.new(0, 0, 0, 5)
InvTitle.Parent = InvFrame

local InvText = Instance.new("TextLabel")
InvText.Font = T.mono
InvText.TextSize = 9
InvText.TextColor3 = T.gray
InvText.BackgroundTransparency = 1
InvText.Size = UDim2.new(1, -12, 1, -24)
InvText.Position = UDim2.new(0, 6, 0, 24)
InvText.TextXAlignment = Enum.TextXAlignment.Left
InvText.TextYAlignment = Enum.TextYAlignment.Top
InvText.Text = ""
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

-- role detection
local function roleOf(plr)
    local ch = plr.Character
    if not ch then return "INNOCENT", T.green end
    for _, o in ipairs(ch:GetChildren()) do
        if o:IsA("Tool") then
            local n = string.lower(o.Name)
            if n:find("knife") or n:find("murder") then return "KILLER", T.red end
            if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "SHERIFF", T.blue end
        end
    end
    local bag = plr:FindFirstChild("Backpack")
    if bag then
        for _, o in ipairs(bag:GetChildren()) do
            if o:IsA("Tool") then
                local n = string.lower(o.Name)
                if n:find("knife") then return "KILLER", T.red end
                if n:find("gun") or n:find("revolver") then return "SHERIFF", T.blue end
            end
        end
    end
    return "INNOCENT", T.green
end

local function localRole()
    local r = roleOf(LP)
    if r == "KILLER" then return "killer" end
    if r == "SHERIFF" then return "sheriff" end
    return "innocent"
end

-- ESP + Tracers
local Drawing = (typeof(Drawing) == "table") and Drawing or nil
local tracers, espBills = {}, {}

local function clearESP()
    for p, b in pairs(espBills) do pcall(function() b:Destroy() end) end
    espBills = {}
    for p, l in pairs(tracers) do pcall(function() l:Remove() end) end
    tracers = {}
end

local function makeESPFor(plr)
    if espBills[plr] then return end
    local bill = Instance.new("BillboardGui")
    bill.Size = UDim2.new(0, 150, 0, 36)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Parent = GUI

    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1, 0, 0, 14)
    nm.BackgroundTransparency = 1
    nm.Font = T.font_b
    nm.TextSize = 11
    nm.TextStrokeTransparency = 0
    nm.Parent = bill

    local dist = Instance.new("TextLabel")
    dist.Size = UDim2.new(1, 0, 0, 12)
    dist.Position = UDim2.new(0, 0, 0, 16)
    dist.BackgroundTransparency = 1
    dist.Font = T.mono
    dist.TextSize = 9
    dist.TextStrokeTransparency = 0
    dist.TextColor3 = T.gray
    dist.Parent = bill

    espBills[plr] = { bill = bill, name = nm, dist = dist }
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
            e.name.Text = CFG.Tracker.enabled and (plr.Name .. "  [" .. rtxt .. "]") or plr.Name
            e.name.TextColor3 = rcol
            local d = math.floor((LP.Character.Head.Position - plr.Character.Head.Position).Magnitude)
            e.dist.Text = d .. " studs"

            if CFG.ESP.tracers and Drawing then
                local sp, on = Camera:WorldToViewportPoint(plr.Character.Head.Position)
                if not tracers[plr] then
                    local line = Drawing.new("Line")
                    line.Thickness = 1.5
                    line.Transparency = 0.85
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
    for p, b in pairs(hbCache) do pcall(function() b:Destroy() end) end
    hbCache = {}
end

local function updateHB()
    if not CFG.Hitbox.enabled then clearHB() return end
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            if not hbCache[plr] or not hbCache[plr].Parent then
                local box = Instance.new("Part")
                box.Name = "MURDERX_HB"
                box.Anchored = true
                box.CanCollide = false
                box.Transparency = 0.85
                box.Color = T.white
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

-- target helpers
local function closestTarget(maxRange, useFov)
    local best, bestD, bestH = nil, useFov and CFG.SilentAim.fov or maxRange, nil
    local mp = _S.UIS:GetMouseLocation()
    for _, plr in ipairs(_S.Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                if useFov then
                    local sp, on = Camera:WorldToViewportPoint(head.Position)
                    if on then
                        local d = (Vector2.new(sp.X, sp.Y) - mp).Magnitude
                        if d < bestD then
                            best, bestD, bestH = plr, d, head
                        end
                    end
                else
                    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                    if root then
                        local d = (root.Position - head.Position).Magnitude
                        if d < bestD then
                            best, bestD, bestH = plr, d, head
                        end
                    end
                end
            end
        end
    end
    return best, bestH
end

-- silent aim hook
if hooks.meta and old_namecall then
    pcall(function()
        rawmeta.__namecall = function(self, ...)
            if checkcaller() then return old_namecall(self, ...) end
            local m = getnamecallmethod()
            if CFG.SilentAim.enabled and (m == "FireServer" or m == "InvokeServer") then
                local t, h = closestTarget(CFG.SilentAim.fov, true)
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

-- auto-stab / auto-shoot
local function findHeldTool()
    local ch = LP.Character
    if not ch then return nil end
    for _, o in ipairs(ch:GetChildren()) do
        if o:IsA("Tool") then return o end
    end
    return nil
end

local function toolKind(tool)
    if not tool then return nil end
    local n = string.lower(tool.Name)
    if n:find("knife") or n:find("murder") then return "knife" end
    if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "gun" end
    return nil
end

local function triggerTool(tool, targetHead)
    if not tool or not targetHead then return end
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = CFrame.new(root.Position, Vector3.new(targetHead.Position.X, root.Position.Y, targetHead.Position.Z))
    end
    pcall(function()
        if tool.Activate then tool:Activate() end
    end)
end

-- fly
local flyBV, flyBG
local function setFly(on)
    if on then
        local ch = LP.Character
        if not ch or not ch:FindFirstChild("HumanoidRootPart") then return end
        local root = ch.HumanoidRootPart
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

-- auto pickup / vacuum
local function isPickupPart(o)
    if not o:IsA("BasePart") then return false end
    if o:IsDescendantOf(LP.Character) then return false end
    local n = string.lower(o.Name)
    if n:find("coin") or n:find("gun") or n:find("knife") or n:find("loot") or n:find("item") then
        return true
    end
    if o:FindFirstChildOfClass("ClickDetector") or o:FindFirstChildOfClass("ProximityPrompt") then
        return true
    end
    return false
end

local function autoPickup()
    local ch = LP.Character
    local root = ch and ch:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local range = CFG.AutoPickup.range
    for _, o in ipairs(_S.Workspace:GetDescendants()) do
        if isPickupPart(o) then
            local d = (root.Position - o.Position).Magnitude
            if d <= range then
                pcall(function()
                    o.CFrame = root.CFrame
                end)
                local prompt = o:FindFirstChildOfClass("ProximityPrompt")
                if prompt then pcall(function() fireproximityprompt(prompt) end) end
                local cd = o:FindFirstChildOfClass("ClickDetector")
                if cd then pcall(function() fireclickdetector(cd) end) end
            end
        end
    end
end

-- legacy autofarm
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
    InvText.Text = #lines > 0 and table.concat(lines, "\n") or "none"
end

-- main loop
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

    FooterTxt.Text = string.format("aim:%s  combat:%s  esp:%s  pickup:%s",
        CFG.SilentAim.enabled and "on" or "off",
        CFG.AutoCombat.enabled and "on" or "off",
        CFG.ESP.enabled and "on" or "off",
        CFG.AutoPickup.enabled and "on" or "off")
end)

-- auto combat loop
task.spawn(function()
    while task.wait(CFG.AutoCombat.delay) do
        if CFG.AutoCombat.enabled then
            pcall(function()
                local tool = findHeldTool()
                local kind = toolKind(tool)
                if kind == "knife" then
                    local t, h = closestTarget(CFG.AutoCombat.stabRange, false)
                    if t and h then triggerTool(tool, h) end
                elseif kind == "gun" then
                    local t, h = closestTarget(CFG.AutoCombat.shootRange, false)
                    if t and h then triggerTool(tool, h) end
                end
            end)
        end
    end
end)

-- pickup loop
task.spawn(function()
    while task.wait(CFG.AutoPickup.delay) do
        if CFG.AutoPickup.enabled then pcall(autoPickup) end
    end
end)

-- autofarm loop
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