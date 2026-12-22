-- Blox Fruits — Visual Gift Prank (shop-style gift flow + fruit artwork)
-- Client-side visual simulation only. No real Robux is charged and no gift is sent.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========== CONFIG ==========
local START_BALANCE = 700000
local ROBUX_BLUE = Color3.fromRGB(0, 162, 255)
local BUY_BLUE_DARK = Color3.fromRGB(45, 92, 215)
local BUY_BLUE_BRIGHT = Color3.fromRGB(58, 118, 255)
local GOLD = Color3.fromRGB(245, 195, 45)
local WHITE = Color3.fromRGB(245, 245, 245)
local GREY = Color3.fromRGB(145, 145, 145)
local ROW_BG = Color3.fromRGB(36, 36, 36)
-- ============================

local FRUITS = {
    {name = "Rocket",         price = 50,   t1 = 80,    p1 = "₱70.00",    t2 = 4500,  p2 = "₱3,400.00",   fill = 0.58, icon = "🚀"},
    {name = "Spin",           price = 75,   t1 = 80,    p1 = "₱70.00",    t2 = 4500,  p2 = "₱3,400.00",   fill = 0.52, icon = "🌀"},
    {name = "Blade",          price = 100,  t1 = 160,   p1 = "₱140.00",   t2 = 240,   p2 = "₱210.00",     fill = 0.48, icon = "🔪"},
    {name = "Spring",         price = 180,  t1 = 240,   p1 = "₱210.00",   t2 = 320,   p2 = "₱280.00",     fill = 0.55, icon = "🌪️"},
    {name = "Bomb",           price = 220,  t1 = 240,   p1 = "₱210.00",   t2 = 320,   p2 = "₱280.00",     fill = 0.55, icon = "💣"},
    {name = "Smoke",          price = 250,  t1 = 320,   p1 = "₱280.00",   t2 = 400,   p2 = "₱350.00",     fill = 0.50, icon = "💨"},
    {name = "Spike",          price = 380,  t1 = 400,   p1 = "₱350.00",   t2 = 1200,  p2 = "₱1,020.00",   fill = 0.65, icon = "🌵"},
    {name = "Flame",          price = 550,  t1 = 560,   p1 = "₱490.00",   t2 = 800,   p2 = "₱680.00",     fill = 0.22, icon = "🔥"},
    {name = "Ice",            price = 750,  t1 = 800,   p1 = "₱680.00",   t2 = 1200,  p2 = "₱1,020.00",   fill = 0.08, icon = "❄️"},
    {name = "Sand",           price = 850,  t1 = 960,   p1 = "₱840.00",   t2 = 1200,  p2 = "₱1,020.00",   fill = 0.12, icon = "🏜️"},
    {name = "Dark",           price = 950,  t1 = 960,   p1 = "₱840.00",   t2 = 1200,  p2 = "₱1,020.00",   fill = 0.10, icon = "🌑"},
    {name = "Eagle",          price = 975,  t1 = 1200,  p1 = "₱1,020.00", t2 = 1700,  p2 = "₱1,360.00",   fill = 0.62, icon = "🦅"},
    {name = "Diamond",        price = 1000, t1 = 1200,  p1 = "₱1,020.00", t2 = 1700,  p2 = "₱1,360.00",   fill = 0.55, icon = "💎"},
    {name = "Light",          price = 1100, t1 = 1200,  p1 = "₱1,020.00", t2 = 1700,  p2 = "₱1,360.00",   fill = 0.42, icon = "✨"},
    {name = "Rubber",         price = 1200, t1 = 1200,  p1 = "₱1,020.00", t2 = 1700,  p2 = "₱1,360.00",   fill = 0.42, icon = "🥊"},
    {name = "Ghost",          price = 1275, t1 = 1700,  p1 = "₱1,360.00", t2 = 3150,  p2 = "₱2,450.00",   fill = 0.08, icon = "👻"},
    {name = "Magma",          price = 1300, t1 = 1700,  p1 = "₱1,360.00", t2 = 3150,  p2 = "₱2,450.00",   fill = 0.52, icon = "🌋"},
    {name = "Quake",          price = 1500, t1 = 1700,  p1 = "₱1,360.00", t2 = 3150,  p2 = "₱2,450.00",   fill = 0.48, icon = "💥"},
    {name = "Human: Buddha",  price = 1650, t1 = 1700,  p1 = "₱1,360.00", t2 = 3150,  p2 = "₱2,450.00",   fill = 0.18, icon = "🧘"},
    {name = "Love",           price = 1700, t1 = 1700,  p1 = "₱1,360.00", t2 = 3150,  p2 = "₱2,450.00",   fill = 0.42, icon = "💗"},
    {name = "Spider",         price = 1800, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.14, icon = "🕷️"},
    {name = "Sound",          price = 1900, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.10, icon = "🎵"},
    {name = "Phoenix",        price = 2000, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.38, icon = "🦤"},
    {name = "Portal",         price = 2000, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.38, icon = "🌀"},
    {name = "Lightning",      price = 2100, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.32, icon = "⚡"},
    {name = "Pain",           price = 2200, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.14, icon = "💢"},
    {name = "Blizzard",       price = 2250, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.30, icon = "🌨️"},
    {name = "T-Rex",          price = 2350, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.48, icon = "🦖"},
    {name = "Mammoth",        price = 2350, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.38, icon = "🦣"},
    {name = "Gravity",        price = 2300, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.32, icon = "🌌"},
    {name = "Shadow",         price = 2425, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.12, icon = "🌑"},
    {name = "Dough",          price = 2400, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.36, icon = "🍩"},
    {name = "Permanent Gas Fruit", price = 2500, t1 = 3150, p1 = "₱2,450.00", t2 = 4500, p2 = "₱3,400.00", fill = 0.12, icon = "🧪"},
    {name = "Tiger",          price = 3000, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.08, icon = "🐯"},
    {name = "Yeti",           price = 3000, t1 = 3150,  p1 = "₱2,450.00", t2 = 4500,  p2 = "₱3,400.00",   fill = 0.12, icon = "❄️"},
    {name = "Magnet",         price = 3500, t1 = 4500,  p1 = "₱3,400.00", t2 = 10000, p2 = "₱6,800.00",   fill = 0.48, icon = "🧲"},
    {name = "Control",        price = 4000, t1 = 4500,  p1 = "₱3,400.00", t2 = 10000, p2 = "₱6,800.00",   fill = 0.10, icon = "🎛️"},
    {name = "Kitsune",        price = 4000, t1 = 4500,  p1 = "₱3,400.00", t2 = 10000, p2 = "₱6,800.00",   fill = 0.18, icon = "🦊"},
    {name = "Dragon",         price = 5000, t1 = 22500, p1 = "₱13,600.00", t2 = 10000, p2 = "₱6,800.00", fill = 0.48, icon = "🐉"},
}

local fruitMap = {}
for _, f in ipairs(FRUITS) do fruitMap[f.name] = f end

-- Fruit artwork used by the visual gift preview.
local IMAGE_ROOT = "https://raw.githubusercontent.com/blackxscripts/blox-fruits/main/"
local FRUIT_IMAGES = {
    Rocket = IMAGE_ROOT .. "Rocket_Fruit.png", Spin = IMAGE_ROOT .. "Spin_Fruit.png",
    Blade = IMAGE_ROOT .. "Blade_Fruit.png", Spring = IMAGE_ROOT .. "Spring_Fruit.png",
    Bomb = IMAGE_ROOT .. "Bomb_Fruit.png", Smoke = IMAGE_ROOT .. "Smoke_Fruit.png",
    Spike = IMAGE_ROOT .. "Spike_Fruit.png", Flame = IMAGE_ROOT .. "Flame_Fruit.png",
    Ice = IMAGE_ROOT .. "Ice_Fruit.png", Sand = IMAGE_ROOT .. "Sand_Fruit.png",
    Dark = IMAGE_ROOT .. "Dark_Fruit.png", Eagle = IMAGE_ROOT .. "Falcon_Fruit.png",
    Diamond = IMAGE_ROOT .. "Diamond_Fruit.png", Light = IMAGE_ROOT .. "Light_Fruit.png",
    Rubber = IMAGE_ROOT .. "Rubber_Fruit.png", Ghost = IMAGE_ROOT .. "Ghost_Fruit.png",
    Magma = IMAGE_ROOT .. "Magma_Fruit.png", Quake = IMAGE_ROOT .. "Quake_Fruit.png",
    ["Human: Buddha"] = IMAGE_ROOT .. "Buddha_Fruit.png", Love = IMAGE_ROOT .. "Love_Fruit.png",
    Spider = IMAGE_ROOT .. "Spider_Fruit.png", Sound = IMAGE_ROOT .. "Sound_Fruit.png",
    Phoenix = IMAGE_ROOT .. "Phoenix_Fruit.png", Portal = IMAGE_ROOT .. "Portal_Fruit.png",
    Lightning = IMAGE_ROOT .. "Lightning_Fruit.png", Pain = IMAGE_ROOT .. "Pain_Fruit.png",
    Blizzard = IMAGE_ROOT .. "Blizzard_Fruit.png", ["T-Rex"] = IMAGE_ROOT .. "T-Rex_Fruit.png",
    Mammoth = IMAGE_ROOT .. "Mammoth_Fruit.png", Gravity = IMAGE_ROOT .. "Gravity_Fruit.png",
    Shadow = IMAGE_ROOT .. "Shadow_Fruit.png", Dough = IMAGE_ROOT .. "Dough_Fruit.png",
    ["Permanent Gas Fruit"] = IMAGE_ROOT .. "Gas_Fruit.png", Tiger = IMAGE_ROOT .. "Tiger_Fruit.png",
    Yeti = IMAGE_ROOT .. "Yeti_Fruit.png", Magnet = IMAGE_ROOT .. "Magnet_Fruit.png",
    Control = IMAGE_ROOT .. "Control_Fruit.png", Kitsune = IMAGE_ROOT .. "Kitsune_Fruit.png",
    Dragon = IMAGE_ROOT .. "Dragon_Fruit.png",
}

local function addFruitArtwork(parent, entry, size, position)
    if not parent or not entry then return nil end
    local image = Instance.new("ImageLabel")
    image.Name = "FruitArtwork"
    image.Size = size
    image.Position = position
    image.BackgroundTransparency = 1
    image.ScaleType = Enum.ScaleType.Fit
    image.Image = FRUIT_IMAGES[entry.name] or ""
    image.Parent = parent
    return image
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeBFGlobalGift"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

local balanceValue = START_BALANCE
local selectedEntry = FRUITS[1]
local activePopup = nil

local function fmt(n)
    local s = tostring(math.floor(n))
    local out = ""
    while #s > 3 do
        out = "," .. s:sub(-3) .. out
        s = s:sub(1, -4)
    end
    return s .. out
end

-- ========== 700K ROBUX WALLET COUNTER ==========
local wallet = Instance.new("Frame")
wallet.Name = "Wallet"
wallet.Size = UDim2.new(0, 155, 0, 30)
wallet.Position = UDim2.new(0, 12, 0, 12)
wallet.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
wallet.BackgroundTransparency = 0.1
wallet.BorderSizePixel = 0
wallet.Parent = screenGui
local wCorner = Instance.new("UICorner")
wCorner.CornerRadius = UDim.new(0, 6)
wCorner.Parent = wallet

local rIcon = Instance.new("Frame")
rIcon.Size = UDim2.new(0, 18, 0, 18)
rIcon.Position = UDim2.new(0, 6, 0.5, -9)
rIcon.BackgroundColor3 = ROBUX_BLUE
rIcon.BorderSizePixel = 0
rIcon.Parent = wallet
local rICorner = Instance.new("UICorner")
rICorner.CornerRadius = UDim.new(0, 4)
rICorner.Parent = rIcon

local rILabel = Instance.new("TextLabel")
rILabel.Size = UDim2.new(1, 0, 1, 0)
rILabel.BackgroundTransparency = 1
rILabel.Text = "R$"
rILabel.TextColor3 = WHITE
rILabel.TextScaled = false
rILabel.TextSize = 10
rILabel.Font = Enum.Font.GothamBlack
rILabel.Parent = rIcon

local walletLbl = Instance.new("TextLabel")
walletLbl.Size = UDim2.new(1, -28, 1, 0)
walletLbl.Position = UDim2.new(0, 26, 0, 0)
walletLbl.BackgroundTransparency = 1
walletLbl.Text = fmt(balanceValue)
walletLbl.TextColor3 = WHITE
walletLbl.TextXAlignment = Enum.TextXAlignment.Left
walletLbl.TextScaled = false
walletLbl.TextSize = 12
walletLbl.Font = Enum.Font.GothamBold
walletLbl.Parent = wallet

local function updateWallet()
    walletLbl.Text = fmt(balanceValue)
end
updateWallet()

-- ========== PIC 1: ACCURATE "Send a Gift" MODAL ==========
local function openGlobalGift()
    if activePopup and activePopup.Parent then activePopup:Destroy() end

    local modal = Instance.new("Frame")
    modal.Name = "GlobalGiftModal"
    modal.Size = UDim2.new(0, 250, 0, 342)
    modal.Position = UDim2.new(0.5, -125, 0.5, -171)
    modal.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    modal.BorderSizePixel = 0
    modal.Parent = screenGui
    activePopup = modal

    local mStroke = Instance.new("UIStroke")
    mStroke.Color = Color3.fromRGB(225, 190, 50)
    mStroke.Thickness = 2
    mStroke.Parent = modal

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -6, 0, 28)
    title.Position = UDim2.new(0, 3, 0, 3)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    title.BorderSizePixel = 0
    title.Text = "Send a Gift"
    title.TextColor3 = WHITE
    title.TextScaled = false
    title.TextSize = 16
    title.Font = Enum.Font.GothamBlack
    title.Parent = modal

    local tabs = Instance.new("Frame")
    tabs.Size = UDim2.new(1, -6, 0, 22)
    tabs.Position = UDim2.new(0, 3, 0, 34)
    tabs.BackgroundColor3 = Color3.fromRGB(235, 200, 55)
    tabs.BorderSizePixel = 0
    tabs.Parent = modal

    local serverTab = Instance.new("TextButton")
    serverTab.Size = UDim2.new(0.5, 0, 1, 0)
    serverTab.BackgroundColor3 = Color3.fromRGB(245, 210, 65)
    serverTab.Text = "Server"
    serverTab.TextColor3 = Color3.fromRGB(20, 20, 20)
    serverTab.TextScaled = false
    serverTab.TextSize = 12
    serverTab.Font = Enum.Font.GothamBold
    serverTab.Parent = tabs

    local globalTab = Instance.new("TextButton")
    globalTab.Size = UDim2.new(0.5, 0, 1, 0)
    globalTab.Position = UDim2.new(0.5, 0, 0, 0)
    globalTab.BackgroundColor3 = Color3.fromRGB(235, 195, 45)
    globalTab.Text = "Global"
    globalTab.TextColor3 = Color3.fromRGB(20, 20, 20)
    globalTab.TextScaled = false
    globalTab.TextSize = 12
    globalTab.Font = Enum.Font.GothamBold
    globalTab.Parent = tabs

    local search = Instance.new("TextBox")
    search.Size = UDim2.new(1, -6, 0, 20)
    search.Position = UDim2.new(0, 3, 0, 59)
    search.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
    search.PlaceholderText = "(search user)"
    search.Text = ""
    search.TextColor3 = WHITE
    search.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
    search.TextScaled = false
    search.TextSize = 11
    search.Font = Enum.Font.Gotham
    search.Parent = modal

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -6, 0, 170)
    list.Position = UDim2.new(0, 3, 0, 81)
    list.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 2
    list.ScrollBarImageColor3 = Color3.fromRGB(120, 120, 120)
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = modal

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 3)
    layout.Parent = list

    local targetPlayer = nil
    local noteBoxRef = nil

    local fallbackUsers = {
        {DisplayName = "jh_walwal", Name = "jh_walwal"},
        {DisplayName = "jbkbp1", Name = "jbkbp1"},
        {DisplayName = "AmyShaw0423", Name = "AmyShaw0423"},
    }

    local function clearNoteBox()
        if noteBoxRef and noteBoxRef.Parent then
            noteBoxRef:Destroy()
            noteBoxRef = nil
        end
    end

    local function updateFooter()
        local f = modal:FindFirstChild("GiftFooter")
        if not f then return end
        if targetPlayer then
            f.Text = "Gifting [" .. targetPlayer.Name .. "] <Permanent " .. selectedEntry.name .. ">"
        else
            f.Text = "Gifting <Permanent " .. selectedEntry.name .. ">"
        end
    end

    local function makeRow(userObj, order)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -4, 0, 34)
        row.BackgroundColor3 = ROW_BG
        row.BorderSizePixel = 0
        row.Text = ""
        row.AutoButtonColor = false
        row.LayoutOrder = order
        row.Parent = list

        local avFrame = Instance.new("Frame")
        avFrame.Size = UDim2.new(0, 26, 0, 26)
        avFrame.Position = UDim2.new(0, 4, 0.5, -13)
        avFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        avFrame.BorderSizePixel = 0
        avFrame.Parent = row
        local avC = Instance.new("UICorner")
        avC.CornerRadius = UDim.new(0, 4)
        avC.Parent = avFrame

        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.Parent = avFrame
        if userObj and userObj.UserId then
            pcall(function()
                img.Image = Players:GetUserThumbnailAsync(userObj.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
            end)
        end

        local n = Instance.new("TextLabel")
        n.Size = UDim2.new(1, -36, 0, 14)
        n.Position = UDim2.new(0, 34, 0, 2)
        n.BackgroundTransparency = 1
        n.Text = userObj.DisplayName
        n.TextColor3 = WHITE
        n.TextXAlignment = Enum.TextXAlignment.Left
        n.TextScaled = false
        n.TextSize = 11
        n.Font = Enum.Font.GothamBold
        n.Parent = row

        local u = Instance.new("TextLabel")
        u.Size = UDim2.new(1, -36, 0, 11)
        u.Position = UDim2.new(0, 34, 0, 17)
        u.BackgroundTransparency = 1
        u.Text = "@" .. userObj.Name
        u.TextColor3 = Color3.fromRGB(170, 170, 170)
        u.TextXAlignment = Enum.TextXAlignment.Left
        u.TextScaled = false
        u.TextSize = 9
        u.Font = Enum.Font.Gotham
        u.Parent = row

        row.MouseButton1Click:Connect(function()
            targetPlayer = userObj
            for _, c in ipairs(list:GetChildren()) do
                if c:IsA("TextButton") then c.BackgroundColor3 = ROW_BG end
            end
            row.BackgroundColor3 = Color3.fromRGB(0, 255, 45)
            updateFooter()
            clearNoteBox()

            local noteBox = Instance.new("Frame")
            noteBox.Size = UDim2.new(1, -4, 0, 86)
            noteBox.BackgroundColor3 = Color3.fromRGB(64, 64, 64)
            noteBox.BorderSizePixel = 0
            noteBox.LayoutOrder = order + 1
            noteBox.Parent = list
            noteBoxRef = noteBox

            local noteInput = Instance.new("TextBox")
            noteInput.Size = UDim2.new(1, -8, 1, -22)
            noteInput.Position = UDim2.new(0, 4, 0, 4)
            noteInput.BackgroundTransparency = 1
            noteInput.Text = ""
            noteInput.PlaceholderText = "Leave a gift note for\n[" .. userObj.Name .. "].."
            noteInput.PlaceholderColor3 = Color3.fromRGB(225, 225, 225)
            noteInput.TextColor3 = WHITE
            noteInput.TextXAlignment = Enum.TextXAlignment.Left
            noteInput.TextYAlignment = Enum.TextYAlignment.Top
            noteInput.TextScaled = false
            noteInput.TextSize = 11
            noteInput.Font = Enum.Font.Gotham
            noteInput.ClearTextOnFocus = false
            noteInput.Parent = noteBox

            local charLbl = Instance.new("TextLabel")
            charLbl.Size = UDim2.new(0, 100, 0, 12)
            charLbl.Position = UDim2.new(1, -104, 1, -14)
            charLbl.BackgroundTransparency = 1
            charLbl.Text = "Characters 0/50"
            charLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
            charLbl.TextXAlignment = Enum.TextXAlignment.Right
            charLbl.TextScaled = false
            charLbl.TextSize = 9
            charLbl.Font = Enum.Font.Gotham
            charLbl.Parent = noteBox

            noteInput:GetPropertyChangedSignal("Text"):Connect(function()
                local len = math.min(50, #noteInput.Text)
                charLbl.Text = "Characters " .. len .. "/50"
            end)
        end)
    end

    local function populate(filter)
        clearNoteBox()
        for _, c in ipairs(list:GetChildren()) do
            if c:IsA("TextButton") then c:Destroy() end
        end
        filter = (filter or ""):lower()
        local order = 0
        local count = 0
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and (p.DisplayName:lower():find(filter, 1, true) or p.Name:lower():find(filter, 1, true)) then
                order = order + 1
                makeRow(p, order)
                count = count + 1
            end
        end
        if count == 0 then
            for _, u in ipairs(fallbackUsers) do
                if u.DisplayName:lower():find(filter, 1, true) then
                    order = order + 1
                    makeRow(u, order)
                end
            end
        end
    end

    populate("")
    search:GetPropertyChangedSignal("Text"):Connect(function() populate(search.Text) end)

    local payRow = Instance.new("TextButton")
    payRow.Size = UDim2.new(0, 168, 0, 28)
    payRow.Position = UDim2.new(0, 3, 1, -56)
    payRow.BackgroundColor3 = Color3.fromRGB(245, 205, 55)
    payRow.BorderSizePixel = 0
    payRow.Text = "       " .. fmt(selectedEntry.price)
    payRow.TextColor3 = Color3.fromRGB(15, 15, 15)
    payRow.TextScaled = false
    payRow.TextSize = 13
    payRow.Font = Enum.Font.GothamBlack
    payRow.Parent = modal
    addFruitArtwork(payRow, selectedEntry, UDim2.new(0, 22, 0, 22), UDim2.new(0, 5, 0.5, -11))

    local cancelBtn = Instance.new("TextButton")
    cancelBtn.Size = UDim2.new(0, 72, 0, 28)
    cancelBtn.Position = UDim2.new(1, -75, 1, -56)
    cancelBtn.BackgroundColor3 = Color3.fromRGB(245, 210, 65)
    cancelBtn.Text = "Cancel"
    cancelBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
    cancelBtn.TextScaled = false
    cancelBtn.TextSize = 12
    cancelBtn.Font = Enum.Font.GothamBlack
    cancelBtn.Parent = modal

    local footer = Instance.new("TextLabel")
    footer.Name = "GiftFooter"
    footer.Size = UDim2.new(1, -6, 0, 22)
    footer.Position = UDim2.new(0, 3, 1, -26)
    footer.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    footer.BorderSizePixel = 0
    footer.Text = "Gifting <Permanent " .. selectedEntry.name .. ">"
    footer.TextColor3 = WHITE
    footer.TextScaled = false
    footer.TextSize = 11
    footer.Font = Enum.Font.GothamBold
    footer.Parent = modal

    local function closeModalNow()
        local tweenOut = TweenService:Create(modal, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 200, 0, 0),
            Position = UDim2.new(0.5, -100, 0.5, 0),
            BackgroundTransparency = 1
        })
        tweenOut:Play()
        tweenOut.Completed:Connect(function()
            if modal and modal.Parent then modal:Destroy() end
            if activePopup == modal then activePopup = nil end
        end)
    end

    payRow.MouseButton1Click:Connect(function()
        if not targetPlayer or balanceValue < selectedEntry.price then return end
        updateFooter()
        closeModalNow()
        task.wait(0.12)
        openGiftRobuxPopup(targetPlayer)
    end)

    cancelBtn.MouseButton1Click:Connect(closeModalNow)
end

-- ========== PIC 2: VIDEO-STYLE "BUY ROBUX AND ITEM" VISUAL POPUP ==========
function openGiftRobuxPopup(targetPlayer)
    if activePopup and activePopup.Parent then activePopup:Destroy() end
    local e = selectedEntry

    local overlay = Instance.new("Frame")
    overlay.Name = "GiftPurchaseOverlay"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.43
    overlay.BorderSizePixel = 0
    overlay.ZIndex = 20
    overlay.Parent = screenGui
    activePopup = overlay

    local popup = Instance.new("Frame")
    popup.Name = "BuyRobuxAndItemPrompt"
    popup.AnchorPoint = Vector2.new(0.5, 0.5)
    popup.Size = UDim2.new(0.92, 0, 0, 326)
    popup.Position = UDim2.fromScale(0.5, 0.5)
    popup.BackgroundColor3 = Color3.fromRGB(27, 28, 33)
    popup.BorderSizePixel = 0
    popup.ZIndex = 21
    popup.Parent = overlay
    local sizeLimit = Instance.new("UISizeConstraint")
    sizeLimit.MinSize = Vector2.new(300, 326)
    sizeLimit.MaxSize = Vector2.new(440, 326)
    sizeLimit.Parent = popup
    local pc = Instance.new("UICorner")
    pc.CornerRadius = UDim.new(0, 18)
    pc.Parent = popup

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -82, 0, 34)
    hdr.Position = UDim2.fromOffset(18, 12)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Buy Robux and item"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextSize = 19
    hdr.Font = Enum.Font.GothamBold
    hdr.ZIndex = 22
    hdr.Parent = popup

    local walletText = Instance.new("TextLabel")
    walletText.Size = UDim2.fromOffset(52, 26)
    walletText.Position = UDim2.new(1, -82, 0, 13)
    walletText.BackgroundTransparency = 1
    walletText.Text = "◈ 0"
    walletText.TextColor3 = WHITE
    walletText.TextSize = 15
    walletText.Font = Enum.Font.GothamBold
    walletText.TextXAlignment = Enum.TextXAlignment.Right
    walletText.ZIndex = 22
    walletText.Parent = popup

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(30, 30)
    closeBtn.Position = UDim2.new(1, -40, 0, 9)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = Color3.fromRGB(225, 225, 230)
    closeBtn.TextSize = 29
    closeBtn.Font = Enum.Font.Gotham
    closeBtn.ZIndex = 23
    closeBtn.Parent = popup

    local itemIcon = Instance.new("Frame")
    itemIcon.Size = UDim2.fromOffset(66, 66)
    itemIcon.Position = UDim2.fromOffset(18, 55)
    itemIcon.BackgroundColor3 = Color3.fromRGB(45, 46, 53)
    itemIcon.BorderSizePixel = 0
    itemIcon.ZIndex = 22
    itemIcon.Parent = popup
    local iconStroke = Instance.new("UIStroke")
    iconStroke.Color = Color3.fromRGB(105, 105, 115)
    iconStroke.Thickness = 1.5
    iconStroke.Parent = itemIcon
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(0, 5)
    iconCorner.Parent = itemIcon
    local artwork = addFruitArtwork(itemIcon, e, UDim2.fromScale(1, 1), UDim2.fromScale(0, 0))
    if artwork then artwork.ZIndex = 23 end

    local itemName = Instance.new("TextLabel")
    itemName.Size = UDim2.new(1, -105, 0, 25)
    itemName.Position = UDim2.fromOffset(98, 62)
    itemName.BackgroundTransparency = 1
    itemName.Text = e.name
    itemName.TextColor3 = WHITE
    itemName.TextXAlignment = Enum.TextXAlignment.Left
    itemName.TextSize = 17
    itemName.Font = Enum.Font.GothamBold
    itemName.ZIndex = 22
    itemName.Parent = popup

    local itemPrice = Instance.new("TextLabel")
    itemPrice.Size = UDim2.new(1, -105, 0, 23)
    itemPrice.Position = UDim2.fromOffset(98, 88)
    itemPrice.BackgroundTransparency = 1
    itemPrice.Text = "◈ " .. fmt(e.price)
    itemPrice.TextColor3 = Color3.fromRGB(235, 235, 240)
    itemPrice.TextXAlignment = Enum.TextXAlignment.Left
    itemPrice.TextSize = 16
    itemPrice.Font = Enum.Font.GothamBold
    itemPrice.ZIndex = 22
    itemPrice.Parent = popup

    local function makeOption(y, amount, peso, featured)
        local option = Instance.new("TextButton")
        option.Size = UDim2.new(1, -36, 0, 52)
        option.Position = UDim2.fromOffset(18, y)
        option.BackgroundColor3 = featured and Color3.fromRGB(39, 40, 47) or Color3.fromRGB(31, 32, 38)
        option.BorderSizePixel = 0
        option.Text = ""
        option.AutoButtonColor = false
        option.ZIndex = 22
        option.Parent = popup
        local oc = Instance.new("UICorner")
        oc.CornerRadius = UDim.new(0, 10)
        oc.Parent = option
        if not featured then
            local os = Instance.new("UIStroke")
            os.Color = Color3.fromRGB(225, 225, 230)
            os.Thickness = 1.5
            os.Parent = option
        end
        local amountLabel = Instance.new("TextLabel")
        amountLabel.Size = UDim2.new(0.55, -12, 1, 0)
        amountLabel.Position = UDim2.fromOffset(14, 0)
        amountLabel.BackgroundTransparency = 1
        amountLabel.Text = "◈  " .. fmt(amount)
        amountLabel.TextColor3 = WHITE
        amountLabel.TextSize = 18
        amountLabel.Font = Enum.Font.GothamBold
        amountLabel.TextXAlignment = Enum.TextXAlignment.Left
        amountLabel.ZIndex = 23
        amountLabel.Parent = option
        local priceLabel = Instance.new("TextLabel")
        priceLabel.Size = UDim2.new(0.45, -14, 1, 0)
        priceLabel.Position = UDim2.new(0.55, 0, 0, 0)
        priceLabel.BackgroundTransparency = 1
        priceLabel.Text = peso
        priceLabel.TextColor3 = WHITE
        priceLabel.TextSize = 16
        priceLabel.Font = Enum.Font.GothamBold
        priceLabel.TextXAlignment = Enum.TextXAlignment.Right
        priceLabel.ZIndex = 23
        priceLabel.Parent = option
        if featured then
            local tag = Instance.new("TextLabel")
            tag.Size = UDim2.fromOffset(65, 20)
            tag.Position = UDim2.new(0.48, 0, 0.5, -10)
            tag.BackgroundColor3 = Color3.fromRGB(67, 69, 79)
            tag.Text = "✦ For you"
            tag.TextColor3 = Color3.fromRGB(235, 235, 240)
            tag.TextSize = 9
            tag.Font = Enum.Font.GothamMedium
            tag.ZIndex = 24
            tag.Parent = option
            local tc = Instance.new("UICorner")
            tc.CornerRadius = UDim.new(1, 0)
            tc.Parent = tag
        end
        return option
    end

    makeOption(137, e.t1, e.p1, false)
    makeOption(193, e.t2, e.p2, true)

    local buyBtn = Instance.new("TextButton")
    buyBtn.Size = UDim2.new(1, -36, 0, 42)
    buyBtn.Position = UDim2.fromOffset(18, 252)
    buyBtn.BackgroundColor3 = Color3.fromRGB(48, 91, 230)
    buyBtn.Text = "Buy"
    buyBtn.TextColor3 = WHITE
    buyBtn.TextSize = 16
    buyBtn.Font = Enum.Font.GothamBold
    buyBtn.AutoButtonColor = true
    buyBtn.ZIndex = 22
    buyBtn.Parent = popup
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 9)
    bc.Parent = buyBtn

    local footer = Instance.new("TextLabel")
    footer.Size = UDim2.new(1, -36, 0, 20)
    footer.Position = UDim2.fromOffset(18, 298)
    footer.BackgroundTransparency = 1
    footer.Text = "Visual preview only — no Robux is charged."
    footer.TextColor3 = Color3.fromRGB(165, 166, 174)
    footer.TextSize = 9
    footer.Font = Enum.Font.Gotham
    footer.TextXAlignment = Enum.TextXAlignment.Left
    footer.ZIndex = 22
    footer.Parent = popup

    local function closePrompt()
        if overlay and overlay.Parent then overlay:Destroy() end
        if activePopup == overlay then activePopup = nil end
    end
    closeBtn.MouseButton1Click:Connect(closePrompt)
    buyBtn.MouseButton1Click:Connect(function()
        buyBtn.Active = false
        buyBtn.Text = "Processing..."
        task.wait(0.85)
        if overlay and overlay.Parent then overlay:Destroy() end
        if activePopup == overlay then activePopup = nil end
        openPurchaseCompletedPopup(e, targetPlayer)
    end)
end

-- Compact purchase-completed dialog, matching the video sequence.
function openPurchaseCompletedPopup(entry, targetPlayer)
    if activePopup and activePopup.Parent then activePopup:Destroy() end

    local overlay = Instance.new("Frame")
    overlay.Name = "GiftCompletedOverlay"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.42
    overlay.BorderSizePixel = 0
    overlay.ZIndex = 20
    overlay.Parent = screenGui
    activePopup = overlay

    local popup = Instance.new("Frame")
    popup.Name = "PurchaseCompletedPopup"
    popup.AnchorPoint = Vector2.new(0.5, 0.5)
    popup.Size = UDim2.fromOffset(224, 130)
    popup.Position = UDim2.fromScale(0.5, 0.5)
    popup.BackgroundColor3 = Color3.fromRGB(31, 32, 38)
    popup.BorderSizePixel = 0
    popup.ZIndex = 21
    popup.Parent = overlay
    local pc = Instance.new("UICorner")
    pc.CornerRadius = UDim.new(0, 8)
    pc.Parent = popup

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -40, 0, 24)
    hdr.Position = UDim2.fromOffset(10, 5)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Purchase completed"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextSize = 11
    hdr.Font = Enum.Font.GothamMedium
    hdr.ZIndex = 22
    hdr.Parent = popup

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(20, 20)
    closeBtn.Position = UDim2.new(1, -25, 0, 5)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WHITE
    closeBtn.TextSize = 18
    closeBtn.Font = Enum.Font.Gotham
    closeBtn.ZIndex = 22
    closeBtn.Parent = popup

    local check = Instance.new("TextLabel")
    check.Size = UDim2.fromOffset(30, 30)
    check.Position = UDim2.new(0.5, -15, 0, 34)
    check.BackgroundTransparency = 1
    check.Text = "✓"
    check.TextColor3 = WHITE
    check.TextSize = 27
    check.Font = Enum.Font.GothamMedium
    check.ZIndex = 22
    check.Parent = popup

    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(1, -16, 0, 20)
    msg.Position = UDim2.fromOffset(8, 67)
    msg.BackgroundTransparency = 1
    msg.Text = "You have successfully gifted " .. entry.name .. "."
    msg.TextColor3 = Color3.fromRGB(220, 220, 225)
    msg.TextSize = 8
    msg.Font = Enum.Font.Gotham
    msg.ZIndex = 22
    msg.Parent = popup

    local okBtn = Instance.new("TextButton")
    okBtn.Size = UDim2.new(1, -20, 0, 22)
    okBtn.Position = UDim2.fromOffset(10, 94)
    okBtn.BackgroundColor3 = Color3.fromRGB(45, 91, 225)
    okBtn.Text = "OK"
    okBtn.TextColor3 = WHITE
    okBtn.TextSize = 10
    okBtn.Font = Enum.Font.GothamBold
    okBtn.ZIndex = 22
    okBtn.Parent = popup
    local okCorner = Instance.new("UICorner")
    okCorner.CornerRadius = UDim.new(0, 5)
    okCorner.Parent = okBtn

    local oldBalance = balanceValue
    balanceValue = math.max(0, balanceValue - entry.price)
    local started = os.clock()
    local duration = 0.65
    local conn
    conn = RunService.RenderStepped:Connect(function()
        local a = math.clamp((os.clock() - started) / duration, 0, 1)
        walletLbl.Text = fmt(oldBalance + (balanceValue - oldBalance) * a)
        if a >= 1 then
            conn:Disconnect()
            walletLbl.Text = fmt(balanceValue)
        end
    end)

    local function closeAll()
        if overlay and overlay.Parent then overlay:Destroy() end
        if activePopup == overlay then activePopup = nil end
    end
    closeBtn.MouseButton1Click:Connect(closeAll)
    okBtn.MouseButton1Click:Connect(closeAll)
end

-- ========== DETECT THE FRUIT ATTACHED TO THE CLICKED SHOP CARD ==========
local fruitNames = {}
for _, f in ipairs(FRUITS) do
    fruitNames[string.lower(f.name)] = f.name
    local short = f.name:gsub("Permanent ", ""):gsub(" Fruit", ""):gsub("Human: ", "")
    fruitNames[string.lower(short)] = f.name
end

local function fruitNameFromText(value)
    if type(value) ~= "string" then return nil end
    local cleaned = value:gsub("^%s+", ""):gsub("%s+$", "")
    return fruitNames[string.lower(cleaned)]
end

local function getSelectedFruitFromShop(clickedButton)
    -- First inspect the clicked Gift/Buy button's own card and its parents.
    local node = clickedButton
    for _ = 1, 7 do
        if not node then break end
        for _, child in ipairs(node:GetDescendants()) do
            if child:IsA("TextLabel") or child:IsA("TextButton") then
                local match = fruitNameFromText(child.Text)
                if match then return match end
            end
        end
        node = node.Parent
    end

    -- Fallback: keep the last known selection rather than forcing Flame/Dragon.
    -- Only use a unique exact fruit label found in visible shop UI.
    local found = nil
    for _, gui in ipairs(playerGui:GetChildren()) do
        if gui:IsA("ScreenGui") then
            for _, d in ipairs(gui:GetDescendants()) do
                if d.Visible and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                    local match = fruitNameFromText(d.Text)
                    if match then found = match end
                end
            end
        end
    end
    return found or selectedEntry.name
end

-- ========== HOOK REAL SHOP BUTTONS ==========
local hooked = {}
local function hookShop()
    task.spawn(function()
        while true do
            for _, gui in ipairs(playerGui:GetChildren()) do
                if gui:IsA("ScreenGui") then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if (d:IsA("TextButton") or d:IsA("ImageButton")) and not hooked[d] then
                            local txt = (d:IsA("TextButton") and d.Text or ""):lower()
                            local nm = d.Name:lower()
                            if txt:find("gift") or nm:find("gift") or nm:find("shopgift") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop(d)
                                    selectedEntry = fruitMap[f] or selectedEntry
                                    openGlobalGift()
                                end)
                            elseif txt:find("unlock") or nm:find("unlock") or txt:find("buy") or nm:find("purchase") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop(d)
                                    selectedEntry = fruitMap[f] or selectedEntry
                                    openGiftRobuxPopup(nil)
                                end)
                            end
                        end
                    end
                end
            end
            task.wait(0.4)
        end
    end)
end

hookShop()

-- Hotkeys: G opens Send a Gift, B opens Buy Robux, RightShift clears
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.G then
        local f = getSelectedFruitFromShop(nil)
        selectedEntry = fruitMap[f] or selectedEntry
        openGlobalGift()
    elseif input.KeyCode == Enum.KeyCode.B then
        local f = getSelectedFruitFromShop(nil)
        selectedEntry = fruitMap[f] or selectedEntry
        openGiftRobuxPopup(nil)
    elseif input.KeyCode == Enum.KeyCode.RightShift then
        if activePopup and activePopup.Parent then
            activePopup:Destroy()
            activePopup = nil
        end
    end
end)