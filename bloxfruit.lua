-- Blox Fruits — Fake Perm Fruit Gift Panel (visual prank only, client-side)
-- LocalScript in StarterPlayerScripts, or run in an executor

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========== CONFIG ==========
local SCRIPT_NAME = "PERM FRUIT GIFT PANEL"
local VERSION = "v2.0"
local FAKE_BALANCE = 13500       -- fake Robux wallet shown
local CURRENCY = "R$"
-- ============================

-- Perm fruit catalog with fake Robux prices
local FRUITS = {
    {name = "Dough",    price = 2400},
    {name = "Leopard",  price = 3000},
    {name = "Kitsune",  price = 4000},
    {name = "Dragon",   price = 3500},
    {name = "Venom",    price = 2450},
    {name = "Shadow",   price = 2900},
    {name = "Control",  price = 3200},
    {name = "Spirit",   price = 2550},
    {name = "Gas",      price = 3200},
    {name = "Buddha",   price = 1650},
    {name = "Mammoth",  price = 2700},
    {name = "T-Rex",    price = 2700},
    {name = "Gravity",  price = 2300},
    {name = "Portal",   price = 1900},
    {name = "Rumble",   price = 2100},
}

local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(22, 22, 22)
local WHITE = Color3.fromRGB(245, 245, 245)
local GREY = Color3.fromRGB(120, 120, 120)
local LINE = Color3.fromRGB(60, 60, 60)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PermFruitGiftPanel"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

-- ========== MAIN PANEL ==========
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 470, 0, 470)
panel.Position = UDim2.new(0.5, -235, 0.5, -235)
panel.BackgroundColor3 = BLACK
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = screenGui

local pCorner = Instance.new("UICorner")
pCorner.CornerRadius = UDim.new(0, 6)
pCorner.Parent = panel

local pStroke = Instance.new("UIStroke")
pStroke.Color = WHITE
pStroke.Thickness = 1.5
pStroke.Transparency = 0.15
pStroke.Parent = panel

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 54)
titleBar.BackgroundColor3 = WHITE
titleBar.BorderSizePixel = 0
titleBar.Parent = panel
local tbCorner = Instance.new("UICorner")
tbCorner.CornerRadius = UDim.new(0, 6)
tbCorner.Parent = titleBar
local tbFix = Instance.new("Frame")
tbFix.Size = UDim2.new(1, 0, 0, 10)
tbFix.Position = UDim2.new(0, 0, 1, -10)
tbFix.BackgroundColor3 = WHITE
tbFix.BorderSizePixel = 0
tbFix.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 0, 30)
title.Position = UDim2.new(0, 16, 0, 10)
title.BackgroundTransparency = 1
title.Text = SCRIPT_NAME
title.TextColor3 = BLACK
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = titleBar

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -100, 0, 16)
subtitle.Position = UDim2.new(0, 16, 0, 38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "BLACK EDITION  •  " .. VERSION
subtitle.TextColor3 = GREY
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.TextScaled = true
subtitle.Font = Enum.Font.Gotham
subtitle.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -42, 0, 12)
closeBtn.BackgroundColor3 = BLACK
closeBtn.Text = "×"
closeBtn.TextColor3 = WHITE
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar
local cbCorner = Instance.new("UICorner")
cbCorner.CornerRadius = UDim.new(0, 4)
cbCorner.Parent = closeBtn

-- Fake Robux wallet strip
local wallet = Instance.new("Frame")
wallet.Size = UDim2.new(1, -24, 0, 30)
wallet.Position = UDim2.new(0, 12, 0, 60)
wallet.BackgroundColor3 = DARK
wallet.BorderSizePixel = 0
wallet.Parent = panel
local wCorner = Instance.new("UICorner")
wCorner.CornerRadius = UDim.new(0, 4)
wCorner.Parent = wallet
local wStroke = Instance.new("UIStroke")
wStroke.Color = LINE
wStroke.Thickness = 1
wStroke.Parent = wallet

local balanceValue = FAKE_BALANCE
local walletLabel = Instance.new("TextLabel")
walletLabel.Size = UDim2.new(1, -16, 1, 0)
walletLabel.Position = UDim2.new(0, 8, 0, 0)
walletLabel.BackgroundTransparency = 1
walletLabel.Text = "BALANCE:  " .. CURRENCY .. " " .. balanceValue
walletLabel.TextColor3 = WHITE
walletLabel.TextXAlignment = Enum.TextXAlignment.Left
walletLabel.TextScaled = true
walletLabel.Font = Enum.Font.GothamBold
walletLabel.Parent = wallet

local walletNote = Instance.new("TextLabel")
walletNote.Size = UDim2.new(0, 120, 1, 0)
walletNote.Position = UDim2.new(1, -128, 0, 0)
walletNote.BackgroundTransparency = 1
walletNote.Text = "PERM FRUIT"
walletNote.TextColor3 = GREY
walletNote.TextXAlignment = Enum.TextXAlignment.Right
walletNote.TextScaled = true
walletNote.Font = Enum.Font.Gotham
walletNote.Parent = wallet

-- Tab row
local tabRow = Instance.new("Frame")
tabRow.Size = UDim2.new(1, -24, 0, 40)
tabRow.Position = UDim2.new(0, 12, 0, 98)
tabRow.BackgroundTransparency = 1
tabRow.Parent = panel

local tabNames = {"GIFT", "HISTORY", "SETTINGS"}
local tabs = {}
local tabPages = {}

local function makeTab(name, index)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1 / #tabNames, -6, 1, 0)
    btn.Position = UDim2.new((index - 1) / #tabNames, 3, 0, 0)
    btn.BackgroundColor3 = DARK
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = WHITE
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = tabRow
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = btn
    local s = Instance.new("UIStroke")
    s.Color = LINE
    s.Thickness = 1
    s.Parent = btn
    tabs[index] = btn
    return btn
end
for i, n in ipairs(tabNames) do makeTab(n, i) end

-- Content
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -24, 1, -200)
content.Position = UDim2.new(0, 12, 0, 148)
content.BackgroundColor3 = DARK
content.BorderSizePixel = 0
content.Parent = panel
local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 4)
contentCorner.Parent = content
local contentStroke = Instance.new("UIStroke")
contentStroke.Color = LINE
contentStroke.Thickness = 1
contentStroke.Parent = content

local function makeLabel(parent, text, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -24, 0, 18)
    l.Position = UDim2.new(0, 12, 0, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = GREY
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextScaled = true
    l.Font = Enum.Font.GothamBold
    l.Parent = parent
    return l
end

-- ========== GIFT PAGE ==========
local giftPage = Instance.new("Frame")
giftPage.Size = UDim2.new(1, 0, 1, 0)
giftPage.BackgroundTransparency = 1
giftPage.Parent = content
tabPages[1] = giftPage

makeLabel(giftPage, "SELECT PERM FRUIT", 12)

local selectedFruit = FRUITS[1].name
local selectedPrice = FRUITS[1].price

local fruitBtn = Instance.new("TextButton")
fruitBtn.Size = UDim2.new(1, -24, 0, 36)
fruitBtn.Position = UDim2.new(0, 12, 0, 34)
fruitBtn.BackgroundColor3 = BLACK
fruitBtn.Text = selectedFruit .. "  —  " .. CURRENCY .. selectedPrice .. "  ▾"
fruitBtn.TextColor3 = WHITE
fruitBtn.TextScaled = true
fruitBtn.Font = Enum.Font.GothamBold
fruitBtn.Parent = giftPage
local fbCorner = Instance.new("UICorner")
fbCorner.CornerRadius = UDim.new(0, 4)
fbCorner.Parent = fruitBtn
local fbStroke = Instance.new("UIStroke")
fbStroke.Color = LINE
fbStroke.Thickness = 1
fbStroke.Parent = fruitBtn

local fruitList = Instance.new("Frame")
fruitList.Size = UDim2.new(1, -24, 0, 0)
fruitList.Position = UDim2.new(0, 12, 0, 74)
fruitList.BackgroundColor3 = BLACK
fruitList.BorderSizePixel = 0
fruitList.ClipsDescendants = true
fruitList.Visible = false
fruitList.Parent = giftPage
local flCorner = Instance.new("UICorner")
flCorner.CornerRadius = UDim.new(0, 4)
flCorner.Parent = fruitList
local flStroke = Instance.new("UIStroke")
flStroke.Color = LINE
flStroke.Thickness = 1
flStroke.Parent = fruitList

local fruitScroll = Instance.new("ScrollingFrame")
fruitScroll.Size = UDim2.new(1, 0, 1, 0)
fruitScroll.BackgroundTransparency = 1
fruitScroll.BorderSizePixel = 0
fruitScroll.ScrollBarThickness = 3
fruitScroll.ScrollBarImageColor3 = GREY
fruitScroll.CanvasSize = UDim2.new(0, 0, 0, #FRUITS * 32)
fruitScroll.Parent = fruitList

local fruitLayout = Instance.new("UIListLayout")
fruitLayout.SortOrder = Enum.SortOrder.LayoutOrder
fruitLayout.Parent = fruitScroll

local function toggleFruitList()
    fruitList.Visible = not fruitList.Visible
    if fruitList.Visible then
        TweenService:Create(fruitList, TweenInfo.new(0.2), {Size = UDim2.new(1, -24, 0, math.min(#FRUITS * 32, 180))}):Play()
    else
        TweenService:Create(fruitList, TweenInfo.new(0.15), {Size = UDim2.new(1, -24, 0, 0)}):Play()
    end
end

for _, fruit in ipairs(FRUITS) do
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -4, 0, 30)
    item.BackgroundColor3 = BLACK
    item.BorderSizePixel = 0
    item.Text = "  " .. fruit.name .. "      " .. CURRENCY .. " " .. fruit.price
    item.TextColor3 = WHITE
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextScaled = true
    item.Font = Enum.Font.Gotham
    item.Parent = fruitScroll
    item.MouseEnter:Connect(function() item.BackgroundColor3 = DARK end)
    item.MouseLeave:Connect(function() item.BackgroundColor3 = BLACK end)
    item.MouseButton1Click:Connect(function()
        selectedFruit = fruit.name
        selectedPrice = fruit.price
        fruitBtn.Text = fruit.name .. "  —  " .. CURRENCY .. fruit.price .. "  ▾"
        toggleFruitList()
    end)
end
fruitBtn.MouseButton1Click:Connect(toggleFruitList)

-- Price summary
local priceBox = Instance.new("Frame")
priceBox.Size = UDim2.new(1, -24, 0, 60)
priceBox.Position = UDim2.new(0, 12, 1, -140)
priceBox.BackgroundColor3 = BLACK
priceBox.BorderSizePixel = 0
priceBox.Parent = giftPage
local prCorner = Instance.new("UICorner")
prCorner.CornerRadius = UDim.new(0, 4)
prCorner.Parent = priceBox
local prStroke = Instance.new("UIStroke")
prStroke.Color = LINE
prStroke.Thickness = 1
prStroke.Parent = priceBox

local priceLine1 = Instance.new("TextLabel")
priceLine1.Size = UDim2.new(1, -16, 0, 20)
priceLine1.Position = UDim2.new(0, 8, 0, 8)
priceLine1.BackgroundTransparency = 1
priceLine1.Text = "PERM " .. selectedFruit
priceLine1.TextColor3 = WHITE
priceLine1.TextXAlignment = Enum.TextXAlignment.Left
priceLine1.TextScaled = true
priceLine1.Font = Enum.Font.GothamBold
priceLine1.Parent = priceBox

local priceLine2 = Instance.new("TextLabel")
priceLine2.Size = UDim2.new(1, -16, 0, 22)
priceLine2.Position = UDim2.new(0, 8, 0, 30)
priceLine2.BackgroundTransparency = 1
priceLine2.Text = "TOTAL:  " .. CURRENCY .. " " .. selectedPrice
priceLine2.TextColor3 = WHITE
priceLine2.TextXAlignment = Enum.TextXAlignment.Left
priceLine2.TextScaled = true
priceLine2.Font = Enum.Font.GothamBlack
priceLine2.Parent = priceBox

local function refreshPrice()
    priceLine1.Text = "PERM " .. selectedFruit
    priceLine2.Text = "TOTAL:  " .. CURRENCY .. " " .. selectedPrice
end

-- SEND button
local sendBtn = Instance.new("TextButton")
sendBtn.Size = UDim2.new(1, -24, 0, 44)
sendBtn.Position = UDim2.new(0, 12, 1, -74)
sendBtn.BackgroundColor3 = WHITE
sendBtn.Text = "GIFT PERM FRUIT  —  PAY " .. CURRENCY .. " " .. selectedPrice
sendBtn.TextColor3 = BLACK
sendBtn.TextScaled = true
sendBtn.Font = Enum.Font.GothamBlack
sendBtn.Parent = giftPage
local sbCorner = Instance.new("UICorner")
sbCorner.CornerRadius = UDim.new(0, 4)
sbCorner.Parent = sendBtn

local function refreshSendBtn()
    sendBtn.Text = "GIFT PERM FRUIT  —  PAY " .. CURRENCY .. " " .. selectedPrice
end

-- ========== HISTORY PAGE ==========
local historyPage = Instance.new("Frame")
historyPage.Size = UDim2.new(1, 0, 1, 0)
historyPage.BackgroundTransparency = 1
historyPage.Visible = false
historyPage.Parent = content
tabPages[2] = historyPage

local historyList = Instance.new("ScrollingFrame")
historyList.Size = UDim2.new(1, -24, 1, -24)
historyList.Position = UDim2.new(0, 12, 0, 12)
historyList.BackgroundTransparency = 1
historyList.BorderSizePixel = 0
historyList.ScrollBarThickness = 3
historyList.ScrollBarImageColor3 = GREY
historyList.CanvasSize = UDim2.new(0, 0, 0, 0)
historyList.AutomaticCanvasSize = Enum.AutomaticSize.Y
historyList.Parent = historyPage

local historyLayout = Instance.new("UIListLayout")
historyLayout.SortOrder = Enum.SortOrder.LayoutOrder
historyLayout.Padding = UDim.new(0, 8)
historyLayout.Parent = historyList

local function addHistory(fruit, price, txn)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -6, 0, 54)
    row.BackgroundColor3 = BLACK
    row.BorderSizePixel = 0
    row.Parent = historyList
    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 4)
    rc.Parent = row
    local rs = Instance.new("UIStroke")
    rs.Color = LINE
    rs.Thickness = 1
    rs.Parent = row

    local top = Instance.new("TextLabel")
    top.Size = UDim2.new(1, -16, 0, 18)
    top.Position = UDim2.new(0, 8, 0, 4)
    top.BackgroundTransparency = 1
    top.Text = "PERM " .. fruit .. "  •  " .. CURRENCY .. " " .. price
    top.TextColor3 = WHITE
    top.TextXAlignment = Enum.TextXAlignment.Left
    top.TextScaled = true
    top.Font = Enum.Font.GothamBold
    top.Parent = row

    local mid = Instance.new("TextLabel")
    mid.Size = UDim2.new(1, -16, 0, 14)
    mid.Position = UDim2.new(0, 8, 0, 22)
    mid.BackgroundTransparency = 1
    mid.Text = "DELIVERED  •  " .. os.date("%H:%M:%S")
    mid.TextColor3 = GREY
    mid.TextXAlignment = Enum.TextXAlignment.Left
    mid.TextScaled = true
    mid.Font = Enum.Font.Gotham
    mid.Parent = row

    local bottom = Instance.new("TextLabel")
    bottom.Size = UDim2.new(1, -16, 0, 12)
    bottom.Position = UDim2.new(0, 8, 0, 36)
    bottom.BackgroundTransparency = 1
    bottom.Text = "TXN " .. txn
    bottom.TextColor3 = GREY
    bottom.TextXAlignment = Enum.TextXAlignment.Left
    bottom.TextScaled = true
    bottom.Font = Enum.Font.Gotham
    bottom.Parent = row
end

-- ========== SETTINGS PAGE ==========
local settingsPage = Instance.new("Frame")
settingsPage.Size = UDim2.new(1, 0, 1, 0)
settingsPage.BackgroundTransparency = 1
settingsPage.Visible = false
settingsPage.Parent = content
tabPages[3] = settingsPage

local function makeToggle(parent, labelText, y, defaultState)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -24, 0, 40)
    row.Position = UDim2.new(0, 12, 0, y)
    row.BackgroundColor3 = BLACK
    row.BorderSizePixel = 0
    row.Parent = parent
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = row
    local s = Instance.new("UIStroke")
    s.Color = LINE
    s.Thickness = 1
    s.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -70, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = WHITE
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextScaled = true
    lbl.Font = Enum.Font.Gotham
    lbl.Parent = row

    local state = defaultState
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 44, 0, 22)
    toggle.Position = UDim2.new(1, -54, 0.5, -11)
    toggle.BackgroundColor3 = state and WHITE or DARK
    toggle.Text = ""
    toggle.Parent = row
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(0, 11)
    tc.Parent = toggle
    local ts = Instance.new("UIStroke")
    ts.Color = LINE
    ts.Thickness = 1
    ts.Parent = toggle

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = state and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
    knob.BackgroundColor3 = state and BLACK or WHITE
    knob.BorderSizePixel = 0
    knob.Parent = toggle
    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(0, 8)
    kc.Parent = knob

    toggle.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(toggle, TweenInfo.new(0.15), {BackgroundColor3 = state and WHITE or DARK}):Play()
        TweenService:Create(knob, TweenInfo.new(0.15), {Position = state and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8), BackgroundColor3 = state and BLACK or WHITE}):Play()
    end)
    return toggle
end

makeToggle(settingsPage, "PLAY SOUND", 14, true)
makeToggle(settingsPage, "SHOW ANIMATION", 62, true)
makeToggle(settingsPage, "AUTO CLOSE PANEL", 110, false)
makeToggle(settingsPage, "SHOW BALANCE STRIP", 158, true)

-- ========== TAB SWITCH ==========
local function switchTab(index)
    for i = 1, #tabPages do
        tabPages[i].Visible = (i == index)
        tabs[i].BackgroundColor3 = (i == index) and WHITE or DARK
        tabs[i].TextColor3 = (i == index) and BLACK or WHITE
        tabs[i].UIStroke.Color = (i == index) and WHITE or LINE
    end
end
for i, btn in ipairs(tabs) do
    btn.MouseButton1Click:Connect(function() switchTab(i) end)
end
switchTab(1)

-- ========== FAKE ROBUX INVOICE + CONFIRM ==========
local function makeTxnId()
    local chars = "ABCDEFGHJKLMNPQRSTUVWXYZ0123456789"
    local id = ""
    for i = 1, 12 do
        local n = math.random(1, #chars)
        id = id .. chars:sub(n, n)
    end
    return id
end

local function showConfirmation(fruit, price)
    if balanceValue < price then
        -- insufficient fake funds toast
        local toast = Instance.new("Frame")
        toast.Size = UDim2.new(0, 340, 0, 56)
        toast.Position = UDim2.new(0.5, -170, 0.85, 0)
        toast.BackgroundColor3 = BLACK
        toast.BorderSizePixel = 0
        toast.Parent = screenGui
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = toast
        local ts = Instance.new("UIStroke")
        ts.Color = WHITE
        ts.Thickness = 1.5
        ts.Parent = toast
        local tl = Instance.new("TextLabel")
        tl.Size = UDim2.new(1, -20, 1, 0)
        tl.Position = UDim2.new(0, 10, 0, 0)
        tl.BackgroundTransparency = 1
        tl.Text = "INSUFFICIENT BALANCE — NEED " .. CURRENCY .. " " .. price
        tl.TextColor3 = WHITE
        tl.TextScaled = true
        tl.Font = Enum.Font.GothamBold
        tl.Parent = toast
        task.wait(2)
        toast:Destroy()
        return
    end

    local txn = makeTxnId()

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.5
    overlay.BorderSizePixel = 0
    overlay.Parent = screenGui

    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, 340, 0, 290)
    box.Position = UDim2.new(0.5, -170, 0.5, -145)
    box.BackgroundColor3 = BLACK
    box.BorderSizePixel = 0
    box.Parent = overlay
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = box
    local bs = Instance.new("UIStroke")
    bs.Color = WHITE
    bs.Thickness = 1.5
    bs.Parent = box

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -24, 0, 28)
    hdr.Position = UDim2.new(0, 12, 0, 14)
    hdr.BackgroundTransparency = 1
    hdr.Text = "ROBUX PURCHASE — INVOICE"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextScaled = true
    hdr.Font = Enum.Font.GothamBlack
    hdr.Parent = box

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -24, 0, 1)
    divider.Position = UDim2.new(0, 12, 0, 48)
    divider.BackgroundColor3 = LINE
    divider.BorderSizePixel = 0
    divider.Parent = box

    local function row(y, left, right)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(0.55, -12, 0, 20)
        l.Position = UDim2.new(0, 12, 0, y)
        l.BackgroundTransparency = 1
        l.Text = left
        l.TextColor3 = GREY
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextScaled = true
        l.Font = Enum.Font.Gotham
        l.Parent = box

        local r = Instance.new("TextLabel")
        r.Size = UDim2.new(0.45, -12, 0, 20)
        r.Position = UDim2.new(0.55, 0, 0, y)
        r.BackgroundTransparency = 1
        r.Text = right
        r.TextColor3 = WHITE
        r.TextXAlignment = Enum.TextXAlignment.Right
        r.TextScaled = true
        r.Font = Enum.Font.GothamBold
        r.Parent = box
    end

    row(56, "ITEM", "PERM " .. fruit)
    row(78, "QTY", "1")
    row(100, "PRICE", CURRENCY .. " " .. price)
    row(122, "TAX (0%)", CURRENCY .. " 0")
    row(144, "TOTAL", CURRENCY .. " " .. price)
    row(166, "BALANCE AFTER", CURRENCY .. " " .. (balanceValue - price))
    row(188, "TXN ID", txn)

    local body = Instance.new("TextLabel")
    body.Size = UDim2.new(1, -24, 0, 30)
    body.Position = UDim2.new(0, 12, 0, 214)
    body.BackgroundTransparency = 1
    body.Text = "You are about to gift PERM " .. fruit .. " to a player."
    body.TextColor3 = GREY
    body.TextXAlignment = Enum.TextXAlignment.Left
    body.TextScaled = true
    body.Font = Enum.Font.Gotham
    body.Parent = box

    local confirm = Instance.new("TextButton")
    confirm.Size = UDim2.new(0.5, -18, 0, 38)
    confirm.Position = UDim2.new(0, 12, 1, -50)
    confirm.BackgroundColor3 = WHITE
    confirm.Text = "CONFIRM"
    confirm.TextColor3 = BLACK
    confirm.TextScaled = true
    confirm.Font = Enum.Font.GothamBlack
    confirm.Parent = box
    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(0, 4)
    cc.Parent = confirm

    local cancel = Instance.new("TextButton")
    cancel.Size = UDim2.new(0.5, -18, 0, 38)
    cancel.Position = UDim2.new(0.5, 6, 1, -50)
    cancel.BackgroundColor3 = DARK
    cancel.Text = "CANCEL"
    cancel.TextColor3 = WHITE
    cancel.TextScaled = true
    cancel.Font = Enum.Font.GothamBold
    cancel.Parent = box
    local canc = Instance.new("UICorner")
    canc.CornerRadius = UDim.new(0, 4)
    canc.Parent = cancel
    local cans = Instance.new("UIStroke")
    cans.Color = LINE
    cans.Thickness = 1
    cans.Parent = cancel

    cancel.MouseButton1Click:Connect(function() overlay:Destroy() end)

    confirm.MouseButton1Click:Connect(function()
        overlay:Destroy()

        -- deduct fake balance
        balanceValue = balanceValue - price
        walletLabel.Text = "BALANCE:  " .. CURRENCY .. " " .. balanceValue

        addHistory(fruit, price, txn)

        -- success toast
        local toast = Instance.new("Frame")
        toast.Size = UDim2.new(0, 360, 0, 64)
        toast.Position = UDim2.new(0.5, -180, 0.85, 0)
        toast.BackgroundColor3 = BLACK
        toast.BorderSizePixel = 0
        toast.Parent = screenGui
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = toast
        local ts = Instance.new("UIStroke")
        ts.Color = WHITE
        ts.Thickness = 1.5
        ts.Parent = toast

        local tl = Instance.new("TextLabel")
        tl.Size = UDim2.new(1, -20, 1, 0)
        tl.Position = UDim2.new(0, 10, 0, 0)
        tl.BackgroundTransparency = 1
        tl.Text = "✓  PERM " .. fruit .. " GIFTED — " .. CURRENCY .. " " .. price
        tl.TextColor3 = WHITE
        tl.TextScaled = true
        tl.Font = Enum.Font.GothamBold
        tl.Parent = toast

        TweenService:Create(toast, TweenInfo.new(0.3), {Position = UDim2.new(0.5, -180, 0.78, 0)}):Play()
        task.wait(3)
        TweenService:Create(toast, TweenInfo.new(0.3), {Position = UDim2.new(0.5, -180, 0.9, 0), BackgroundTransparency = 1}):Play()
        task.wait(0.3)
        toast:Destroy()
    end)
end

sendBtn.MouseButton1Click:Connect(function()
    showConfirmation(selectedFruit, selectedPrice)
end)

-- refresh price labels whenever fruit changes (hook into list click)
for _, child in ipairs(fruitScroll:GetChildren()) do
    if child:IsA("TextButton") then
        child.MouseButton1Click:Connect(function()
            refreshPrice()
            refreshSendBtn()
        end)
    end
end

-- ========== DRAG ==========
local dragging, dragInput, dragStart, startPos
panel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
panel.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        panel.Visible = not panel.Visible
    end
end)