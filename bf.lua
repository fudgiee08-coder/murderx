-- Blox Fruits — Accurate Global Gift Flow + Sliding Buy + Gifted Popup (visual prank only)
-- Client-side only. No real Robux, no real gift.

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
wallet.Size = UDim2.new(0, 140, 0, 32)
wallet.Position = UDim2.new(0, 12, 0, 12)
wallet.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
wallet.BackgroundTransparency = 0.1
wallet.BorderSizePixel = 0
wallet.Parent = screenGui
local wCorner = Instance.new("UICorner")
wCorner.CornerRadius = UDim.new(0, 6)
wCorner.Parent = wallet

local rIcon = Instance.new("Frame")
rIcon.Size = UDim2.new(0, 20, 0, 20)
rIcon.Position = UDim2.new(0, 6, 0.5, -10)
rIcon.BackgroundColor3 = ROBUX_BLUE
rIcon.BorderSizePixel = 0
rIcon.Parent = wallet
local rICorner = Instance.new("UICorner")
rICorner.CornerRadius = UDim.new(0, 4)
rICorner.Parent = wallet

local rILabel = Instance.new("TextLabel")
rILabel.Size = UDim2.new(1, 0, 1, 0)
rILabel.Position = UDim2.new(0, 0, 0, 0)
rILabel.BackgroundTransparency = 1
rILabel.Text = "R$"
rILabel.TextColor3 = WHITE
rILabel.TextScaled = true
rILabel.Font = Enum.Font.GothamBlack
rILabel.Parent = rIcon

local walletLbl = Instance.new("TextLabel")
walletLbl.Size = UDim2.new(1, -34, 1, 0)
walletLbl.Position = UDim2.new(0, 28, 0, 0)
walletLbl.BackgroundTransparency = 1
walletLbl.Text = fmt(balanceValue)
walletLbl.TextColor3 = WHITE
walletLbl.TextXAlignment = Enum.TextXAlignment.Left
walletLbl.TextScaled = true
walletLbl.Font = Enum.Font.GothamBold
walletLbl.Parent = wallet

local function updateWallet()
    walletLbl.Text = fmt(balanceValue)
end
updateWallet()

-- ========== ACCURATE "Send a Gift" MODAL (Pic 1: pfps, note box, inline green select) ==========
local function openGlobalGift()
    if activePopup and activePopup.Parent then activePopup:Destroy() end

    local modal = Instance.new("Frame")
    modal.Name = "GlobalGiftModal"
    modal.Size = UDim2.new(0, 252, 0, 342)
    modal.Position = UDim2.new(0.5, -126, 0.5, -171)
    modal.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    modal.BorderSizePixel = 0
    modal.Parent = screenGui
    activePopup = modal

    local mStroke = Instance.new("UIStroke")
    mStroke.Color = Color3.fromRGB(225, 190, 50)
    mStroke.Thickness = 2
    mStroke.Parent = modal

    -- Title
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -6, 0, 28)
    title.Position = UDim2.new(0, 3, 0, 3)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    title.BorderSizePixel = 0
    title.Text = "Send a Gift"
    title.TextColor3 = WHITE
    title.TextScaled = true
    title.Font = Enum.Font.GothamBlack
    title.Parent = modal

    -- Gold Server / Global tabs
    local tabs = Instance.new("Frame")
    tabs.Size = UDim2.new(1, -6, 0, 24)
    tabs.Position = UDim2.new(0, 3, 0, 34)
    tabs.BackgroundColor3 = Color3.fromRGB(235, 200, 55)
    tabs.BorderSizePixel = 0
    tabs.Parent = modal

    local serverTab = Instance.new("TextButton")
    serverTab.Size = UDim2.new(0.5, 0, 1, 0)
    serverTab.BackgroundColor3 = Color3.fromRGB(245, 210, 65)
    serverTab.Text = "▤ Server"
    serverTab.TextColor3 = Color3.fromRGB(25, 25, 25)
    serverTab.TextScaled = true
    serverTab.Font = Enum.Font.GothamBold
    serverTab.Parent = tabs

    local globalTab = Instance.new("TextButton")
    globalTab.Size = UDim2.new(0.5, 0, 1, 0)
    globalTab.Position = UDim2.new(0.5, 0, 0, 0)
    globalTab.BackgroundColor3 = Color3.fromRGB(235, 195, 45)
    globalTab.Text = "🌐 Global"
    globalTab.TextColor3 = Color3.fromRGB(20, 20, 20)
    globalTab.TextScaled = true
    globalTab.Font = Enum.Font.GothamBold
    globalTab.Parent = tabs

    -- Search bar
    local search = Instance.new("TextBox")
    search.Size = UDim2.new(1, -6, 0, 20)
    search.Position = UDim2.new(0, 3, 0, 60)
    search.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
    search.PlaceholderText = "🔍 (search user)"
    search.Text = ""
    search.TextColor3 = WHITE
    search.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
    search.TextScaled = true
    search.Font = Enum.Font.Gotham
    search.Parent = modal

    -- Player list container
    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -6, 0, 170)
    list.Position = UDim2.new(0, 3, 0, 82)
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
        {DisplayName = "jh_walwal",     Name = "jh_walwal"},
        {DisplayName = "jbkbp1",        Name = "jbkbp1"},
        {DisplayName = "AmyShaw0423",   Name = "AmyShaw0423"},
        {DisplayName = "Store Into Inventory", Name = "store_inventory"},
    }

    local function clearNoteBox()
        if noteBoxRef and noteBoxRef.Parent then
            noteBoxRef:Destroy()
            noteBoxRef = nil
        end
    end

    local function makeRow(userObj)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -4, 0, 34)
        row.BackgroundColor3 = ROW_BG
        row.BorderSizePixel = 0
        row.Text = ""
        row.AutoButtonColor = false
        row.Parent = list

        -- Real Roblox Avatar Headshot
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
        else
            local c = Instance.new("UICorner")
            c.CornerRadius = UDim.new(0, 4)
            c.Parent = img
        end

        local n = Instance.new("TextLabel")
        n.Size = UDim2.new(1, -36, 0, 14)
        n.Position = UDim2.new(0, 34, 0, 2)
        n.BackgroundTransparency = 1
        n.Text = userObj.DisplayName
        n.TextColor3 = WHITE
        n.TextXAlignment = Enum.TextXAlignment.Left
        n.TextScaled = true
        n.Font = Enum.Font.GothamBold
        n.Parent = row

        local u = Instance.new("TextLabel")
        u.Size = UDim2.new(1, -36, 0, 12)
        u.Position = UDim2.new(0, 34, 0, 17)
        u.BackgroundTransparency = 1
        u.Text = "@" .. userObj.Name
        u.TextColor3 = Color3.fromRGB(170, 170, 170)
        u.TextXAlignment = Enum.TextXAlignment.Left
        u.TextScaled = true
        u.Font = Enum.Font.Gotham
        u.Parent = row

        row.MouseButton1Click:Connect(function()
            targetPlayer = userObj
            for _, c in ipairs(list:GetChildren()) do
                if c:IsA("TextButton") then c.BackgroundColor3 = ROW_BG end
            end
            -- Bright green highlight like screenshot 1
            row.BackgroundColor3 = Color3.fromRGB(0, 255, 45)

            clearNoteBox()

            -- "Leave a gift note" box right beneath selected row
            local noteBox = Instance.new("Frame")
            noteBox.Size = UDim2.new(1, -4, 0, 86)
            noteBox.BackgroundColor3 = Color3.fromRGB(64, 64, 64)
            noteBox.BorderSizePixel = 0
            noteBox.Parent = list
            noteBox.LayoutOrder = row.LayoutOrder + 1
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
            noteInput.TextScaled = true
            noteInput.Font = Enum.Font.Gotham
            noteInput.ClearTextOnFocus = false
            noteInput.Parent = noteBox

            local charLbl = Instance.new("TextLabel")
            charLbl.Size = UDim2.new(0, 110, 0, 14)
            charLbl.Position = UDim2.new(1, -114, 1, -16)
            charLbl.BackgroundTransparency = 1
            charLbl.Text = "Characters 0/50"
            charLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
            charLbl.TextXAlignment = Enum.TextXAlignment.Right
            charLbl.TextScaled = true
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

        local idx = 0
        local count = 0
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and (p.DisplayName:lower():find(filter, 1, true) or p.Name:lower():find(filter, 1, true)) then
                idx = idx + 1
                makeRow(p)
                count = count + 1
            end
        end
        if count == 0 then
            for _, u in ipairs(fallbackUsers) do
                if u.DisplayName:lower():find(filter, 1, true) then
                    idx = idx + 1
                    makeRow(u)
                end
            end
        end
    end

    populate("")
    search:GetPropertyChangedSignal("Text"):Connect(function() populate(search.Text) end)

    -- Bottom price bar + Cancel
    local payRow = Instance.new("Frame")
    payRow.Size = UDim2.new(0, 168, 0, 28)
    payRow.Position = UDim2.new(0, 3, 1, -56)
    payRow.BackgroundColor3 = Color3.fromRGB(245, 205, 55)
    payRow.BorderSizePixel = 0
    payRow.Parent = modal

    local payLbl = Instance.new("TextLabel")
    payLbl.Size = UDim2.new(1, -28, 1, 0)
    payLbl.Position = UDim2.new(0, 26, 0, 0)
    payLbl.BackgroundTransparency = 1
    payLbl.Text = tostring(selectedEntry.price)
    payLbl.TextColor3 = Color3.fromRGB(15, 15, 15)
    payLbl.TextXAlignment = Enum.TextXAlignment.Left
    payLbl.TextScaled = true
    payLbl.Font = Enum.Font.GothamBlack
    payLbl.Parent = payRow

    local payIcon = Instance.new("TextLabel")
    payIcon.Size = UDim2.new(0, 22, 1, 0)
    payIcon.Position = UDim2.new(0, 4, 0, 0)
    payIcon.BackgroundTransparency = 1
    payIcon.Text = "🎁"
    payIcon.TextColor3 = Color3.fromRGB(15, 15, 15)
    payIcon.TextScaled = true
    payIcon.Parent = payRow

    local cancelBtn = Instance.new("TextButton")
    cancelBtn.Size = UDim2.new(0, 72, 0, 28)
    cancelBtn.Position = UDim2.new(1, -75, 1, -56)
    cancelBtn.BackgroundColor3 = Color3.fromRGB(245, 210, 65)
    cancelBtn.Text = "Cancel"
    cancelBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
    cancelBtn.TextScaled = true
    cancelBtn.Font = Enum.Font.GothamBlack
    cancelBtn.Parent = modal

    -- Black footer bar with exact format: Gifting [username] <Permanent Fruit>
    local footer = Instance.new("TextLabel")
    footer.Size = UDim2.new(1, -6, 0, 22)
    footer.Position = UDim2.new(0, 3, 1, -26)
    footer.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    footer.BorderSizePixel = 0
    footer.Text = "Gifting <Permanent " .. selectedEntry.name .. ">"
    footer.TextColor3 = WHITE
    footer.TextScaled = true
    footer.Font = Enum.Font.GothamBold
    footer.Parent = modal

    -- Update footer live when user is picked
    local function updateFooter()
        if targetPlayer then
            footer.Text = "Gifting [" .. targetPlayer.Name .. "] <Permanent " .. selectedEntry.name .. ">"
        else
            footer.Text = "Gifting <Permanent " .. selectedEntry.name .. ">"
        end
    end

    -- Hook selection to update footer
    list.ChildAdded:Connect(function()
        task.delay(0.05, updateFooter)
    end)

    local function confirmGift()
        if not targetPlayer or balanceValue < selectedEntry.price then return end
        updateFooter()

        -- Auto-cancel modal smoothly
        local tweenOut = TweenService:Create(modal, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 210, 0, 0),
            Position = UDim2.new(0.5, -105, 0.5, 0),
            BackgroundTransparency = 1
        })
        tweenOut:Play()
        tweenOut.Completed:Connect(function()
            if modal and modal.Parent then modal:Destroy() end
            if activePopup == modal then activePopup = nil end
        end)

        task.wait(0.12)
        openGiftRobuxPopup(targetPlayer)
    end

    payRow.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            confirmGift()
        end
    end)

    cancelBtn.MouseButton1Click:Connect(function()
        local tween = TweenService:Create(modal, TweenInfo.new(0.14), {
            Size = UDim2.new(0, 210, 0, 0),
            BackgroundTransparency = 1
        })
        tween:Play()
        tween.Completed:Connect(function()
            if modal and modal.Parent then modal:Destroy() end
            if activePopup == modal then activePopup = nil end
        end)
    end)
end

-- ========== PIC 2: SLIDING BLUE "Buy Robux and item" -> PIC 3: SMOOTH "Purchase completed" ==========
function openGiftRobuxPopup(targetPlayer)
    if activePopup and activePopup.Parent then activePopup:Destroy() end
    local e = selectedEntry

    local popup = Instance.new("Frame")
    popup.Name = "BuyRobuxPopup"
    popup.Size = UDim2.new(0, 356, 0, 430)
    popup.Position = UDim2.new(0.5, -178, 0.5, -215)
    popup.BackgroundColor3 = Color3.fromRGB(32, 32, 34)
    popup.BorderSizePixel = 0
    popup.Parent = screenGui
    activePopup = popup
    local pCorner = Instance.new("UICorner")
    pCorner.CornerRadius = UDim.new(0, 12)
    pCorner.Parent = popup

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -110, 0, 30)
    hdr.Position = UDim2.new(0, 16, 0, 12)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Buy Robux and item"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextScaled = true
    hdr.Font = Enum.Font.GothamBold
    hdr.Parent = popup

    local topRobuxIcon = Instance.new("TextLabel")
    topRobuxIcon.Size = UDim2.new(0, 20, 0, 20)
    topRobuxIcon.Position = UDim2.new(1, -124, 0, 16)
    topRobuxIcon.BackgroundTransparency = 1
    topRobuxIcon.Text = "R$"
    topRobuxIcon.TextColor3 = WHITE
    topRobuxIcon.TextScaled = true
    topRobuxIcon.Font = Enum.Font.GothamBlack
    topRobuxIcon.Parent = popup

    local topRobuxLbl = Instance.new("TextLabel")
    topRobuxLbl.Size = UDim2.new(0, 80, 0, 22)
    topRobuxLbl.Position = UDim2.new(1, -104, 0, 15)
    topRobuxLbl.BackgroundTransparency = 1
    topRobuxLbl.Text = "0"
    topRobuxLbl.TextColor3 = WHITE
    topRobuxLbl.TextXAlignment = Enum.TextXAlignment.Left
    topRobuxLbl.TextScaled = true
    topRobuxLbl.Font = Enum.Font.GothamBold
    topRobuxLbl.Parent = popup

    local t0 = tick()
    local conn
    conn = RunService.RenderStepped:Connect(function()
        local a = math.clamp((tick() - t0) / 1.1, 0, 1)
        local val = math.floor(balanceValue * a)
        topRobuxLbl.Text = fmt(val)
        if a >= 1 then
            conn:Disconnect()
            topRobuxLbl.Text = fmt(balanceValue)
        end
    end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -38, 0, 13)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WHITE
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = popup

    local itemBox = Instance.new("Frame")
    itemBox.Size = UDim2.new(1, -32, 0, 68)
    itemBox.Position = UDim2.new(0, 16, 0, 52)
    itemBox.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
    itemBox.BorderSizePixel = 0
    itemBox.Parent = popup

    local icon = Instance.new("Frame")
    icon.Size = UDim2.new(0, 54, 0, 54)
    icon.Position = UDim2.new(0, 8, 0.5, -27)
    icon.BackgroundColor3 = Color3.fromRGB(60, 45, 35)
    icon.BorderSizePixel = 0
    icon.Parent = itemBox
    local icStroke = Instance.new("UIStroke")
    icStroke.Color = Color3.fromRGB(180, 100, 45)
    icStroke.Thickness = 1.5
    icStroke.Parent = icon
    local iconEmoji = Instance.new("TextLabel")
    iconEmoji.Size = UDim2.new(1, 0, 1, 0)
    iconEmoji.BackgroundTransparency = 1
    iconEmoji.Text = e.icon or "🚀"
    iconEmoji.TextScaled = true
    iconEmoji.Parent = icon

    local iName = Instance.new("TextLabel")
    iName.Size = UDim2.new(1, -86, 0, 20)
    iName.Position = UDim2.new(0, 70, 0, 8)
    iName.BackgroundTransparency = 1
    iName.Text = e.name
    iName.TextColor3 = WHITE
    iName.TextXAlignment = Enum.TextXAlignment.Left
    iName.TextScaled = true
    iName.Font = Enum.Font.GothamBold
    iName.Parent = itemBox

    local iPrice = Instance.new("TextLabel")
    iPrice.Size = UDim2.new(1, -86, 0, 18)
    iPrice.Position = UDim2.new(0, 70, 0, 34)
    iPrice.BackgroundTransparency = 1
    iPrice.Text = "R$ " .. fmt(e.price)
    iPrice.TextColor3 = WHITE
    iPrice.TextXAlignment = Enum.TextXAlignment.Left
    iPrice.TextScaled = true
    iPrice.Font = Enum.Font.GothamBold
    iPrice.Parent = itemBox

    -- Option 1 (white outline selected)
    local amountRow = Instance.new("Frame")
    amountRow.Size = UDim2.new(1, -32, 0, 48)
    amountRow.Position = UDim2.new(0, 16, 0, 130)
    amountRow.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
    amountRow.BorderSizePixel = 0
    amountRow.Parent = popup
    local ac = Instance.new("UICorner")
    ac.CornerRadius = UDim.new(0, 8)
    ac.Parent = amountRow
    local aStroke = Instance.new("UIStroke")
    aStroke.Color = WHITE
    aStroke.Thickness = 1.5
    aStroke.Parent = amountRow

    local aLbl = Instance.new("TextLabel")
    aLbl.Size = UDim2.new(0.5, -8, 1, 0)
    aLbl.Position = UDim2.new(0, 14, 0, 0)
    aLbl.BackgroundTransparency = 1
    aLbl.Text = "R$ " .. fmt(e.t1)
    aLbl.TextColor3 = WHITE
    aLbl.TextXAlignment = Enum.TextXAlignment.Left
    aLbl.TextScaled = true
    aLbl.Font = Enum.Font.GothamBold
    aLbl.Parent = amountRow

    local aPrice = Instance.new("TextLabel")
    aPrice.Size = UDim2.new(0.5, -8, 1, 0)
    aPrice.Position = UDim2.new(0.5, 0, 0, 0)
    aPrice.BackgroundTransparency = 1
    aPrice.Text = e.p1
    aPrice.TextColor3 = WHITE
    aPrice.TextXAlignment = Enum.TextXAlignment.Right
    aPrice.TextScaled = true
    aPrice.Font = Enum.Font.GothamBold
    aPrice.Parent = amountRow

    -- Option 2
    local amountRow2 = Instance.new("Frame")
    amountRow2.Size = UDim2.new(1, -32, 0, 48)
    amountRow2.Position = UDim2.new(0, 16, 0, 186)
    amountRow2.BackgroundColor3 = Color3.fromRGB(48, 48, 52)
    amountRow2.BorderSizePixel = 0
    amountRow2.Parent = popup
    local ac2 = Instance.new("UICorner")
    ac2.CornerRadius = UDim.new(0, 8)
    ac2.Parent = amountRow2

    local a2Lbl = Instance.new("TextLabel")
    a2Lbl.Size = UDim2.new(0.5, -8, 1, 0)
    a2Lbl.Position = UDim2.new(0, 14, 0, 0)
    a2Lbl.BackgroundTransparency = 1
    a2Lbl.Text = "R$ " .. fmt(e.t2)
    a2Lbl.TextColor3 = WHITE
    a2Lbl.TextXAlignment = Enum.TextXAlignment.Left
    a2Lbl.TextScaled = true
    a2Lbl.Font = Enum.Font.GothamBold
    a2Lbl.Parent = amountRow2

    local a2Price = Instance.new("TextLabel")
    a2Price.Size = UDim2.new(0.5, -8, 1, 0)
    a2Price.Position = UDim2.new(0.5, 0, 0, 0)
    a2Price.BackgroundTransparency = 1
    a2Price.Text = e.p2
    a2Price.TextColor3 = WHITE
    a2Price.TextXAlignment = Enum.TextXAlignment.Right
    a2Price.TextScaled = true
    a2Price.Font = Enum.Font.GothamBold
    a2Price.Parent = amountRow2

    -- Buy button with sliding blue fill animation
    local buyBtn = Instance.new("TextButton")
    buyBtn.Size = UDim2.new(1, -32, 0, 42)
    buyBtn.Position = UDim2.new(0, 16, 1, -96)
    buyBtn.BackgroundColor3 = BUY_BLUE_DARK
    buyBtn.Text = "Buy"
    buyBtn.TextColor3 = WHITE
    buyBtn.TextScaled = true
    buyBtn.Font = Enum.Font.GothamBold
    buyBtn.Parent = popup
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = buyBtn

    local slideFill = Instance.new("Frame")
    slideFill.Name = "SlideFill"
    slideFill.Size = UDim2.new(0.45, 0, 1, 0)
    slideFill.Position = UDim2.new(0, 0, 0, 0)
    slideFill.BackgroundColor3 = BUY_BLUE_BRIGHT
    slideFill.BorderSizePixel = 0
    slideFill.Parent = buyBtn
    local sfc = Instance.new("UICorner")
    sfc.CornerRadius = UDim.new(0, 8)
    sfc.Parent = slideFill

    local buyText = Instance.new("TextLabel")
    buyText.Size = UDim2.new(1, 0, 1, 0)
    buyText.BackgroundTransparency = 1
    buyText.Text = "Buy"
    buyText.TextColor3 = WHITE
    buyText.TextScaled = true
    buyText.Font = Enum.Font.GothamBold
    buyText.ZIndex = 2
    buyText.Parent = buyBtn

    -- Continuous smooth sliding animation of the blue highlight
    local slideConn = RunService.RenderStepped:Connect(function()
        if not buyBtn.Parent then
            slideConn:Disconnect()
            return
        end
        local wave = (math.sin(tick() * 2.2) + 1) * 0.5
        slideFill.Size = UDim2.new(0.15 + wave * 0.65, 0, 1, 0)
    end)

    local discBtn = Instance.new("TextButton")
    discBtn.Size = UDim2.new(1, -32, 0, 40)
    discBtn.Position = UDim2.new(0, 16, 1, -50)
    discBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 48)
    discBtn.Text = "🏷 Get 10% off"
    discBtn.TextColor3 = WHITE
    discBtn.TextScaled = true
    discBtn.Font = Enum.Font.GothamBold
    discBtn.Parent = popup
    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 8)
    dc.Parent = discBtn

    local foot = Instance.new("TextLabel")
    foot.Size = UDim2.new(1, -32, 0, 16)
    foot.Position = UDim2.new(0, 16, 1, -20)
    foot.BackgroundTransparency = 1
    foot.Text = "Your payment method will be charged. Roblox Terms of Use apply."
    foot.TextColor3 = GREY
    foot.TextXAlignment = Enum.TextXAlignment.Left
    foot.TextScaled = true
    foot.Font = Enum.Font.Gotham
    foot.Parent = popup

    closeBtn.MouseButton1Click:Connect(function()
        if slideConn then slideConn:Disconnect() end
        if popup and popup.Parent then popup:Destroy() end
        if activePopup == popup then activePopup = nil end
    end)

    -- Clicking Buy transitions smoothly into Pic 3 ("Purchase completed" -> "You have successfully gifted <Fruit>")
    buyBtn.MouseButton1Click:Connect(function()
        buyText.Text = "Gifting..."
        task.wait(0.25)

        if slideConn then slideConn:Disconnect() end
        if popup and popup.Parent then popup:Destroy() end
        if activePopup == popup then activePopup = nil end

        openPurchaseCompletedPopup(e, targetPlayer)
    end)
end

-- ========== PIC 3: "Purchase completed" smooth transition popup ==========
function openPurchaseCompletedPopup(entry, targetPlayer)
    if activePopup and activePopup.Parent then activePopup:Destroy() end

    local popup = Instance.new("Frame")
    popup.Name = "PurchaseCompletedPopup"
    popup.Size = UDim2.new(0, 340, 0, 260)
    popup.Position = UDim2.new(0.5, -170, 0.5, -130)
    popup.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
    popup.BorderSizePixel = 0
    popup.BackgroundTransparency = 1
    popup.Parent = screenGui
    activePopup = popup

    local pCorner = Instance.new("UICorner")
    pCorner.CornerRadius = UDim.new(0, 12)
    pCorner.Parent = popup

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -60, 0, 30)
    hdr.Position = UDim2.new(0, 18, 0, 14)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Purchase completed"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextScaled = true
    hdr.Font = Enum.Font.GothamBold
    hdr.TextTransparency = 1
    hdr.Parent = popup

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -40, 0, 14)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WHITE
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextTransparency = 1
    closeBtn.Parent = popup

    -- White circle with checkmark
    local checkCircle = Instance.new("Frame")
    checkCircle.Size = UDim2.new(0, 54, 0, 54)
    checkCircle.Position = UDim2.new(0.5, -27, 0, 62)
    checkCircle.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
    checkCircle.BorderSizePixel = 0
    checkCircle.Parent = popup
    local ccCorner = Instance.new("UICorner")
    ccCorner.CornerRadius = UDim.new(1, 0)
    ccCorner.Parent = checkCircle
    local ccStroke = Instance.new("UIStroke")
    ccStroke.Color = WHITE
    ccStroke.Thickness = 3
    ccStroke.Parent = checkCircle

    local checkMark = Instance.new("TextLabel")
    checkMark.Size = UDim2.new(1, 0, 1, 0)
    checkMark.BackgroundTransparency = 1
    checkMark.Text = "✓"
    checkMark.TextColor3 = WHITE
    checkMark.TextScaled = true
    checkMark.Font = Enum.Font.GothamBold
    checkMark.Parent = checkCircle

    -- Message line: "You have successfully gifted <Fruit>" (per user request)
    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(1, -32, 0, 24)
    msg.Position = UDim2.new(0, 16, 0, 134)
    msg.BackgroundTransparency = 1
    msg.Text = "You have successfully gifted " .. entry.name
    msg.TextColor3 = Color3.fromRGB(220, 220, 220)
    msg.TextScaled = true
    msg.Font = Enum.Font.Gotham
    msg.TextTransparency = 1
    msg.Parent = popup

    local okBtn = Instance.new("TextButton")
    okBtn.Size = UDim2.new(1, -32, 0, 46)
    okBtn.Position = UDim2.new(0, 16, 1, -64)
    okBtn.BackgroundColor3 = Color3.fromRGB(52, 110, 245)
    okBtn.Text = "OK"
    okBtn.TextColor3 = WHITE
    okBtn.TextScaled = true
    okBtn.Font = Enum.Font.GothamBold
    okBtn.TextTransparency = 1
    okBtn.BackgroundTransparency = 1
    okBtn.Parent = popup
    local okCorner = Instance.new("UICorner")
    okCorner.CornerRadius = UDim.new(0, 8)
    okCorner.Parent = okBtn

    -- Smooth fade/scale in
    popup.Size = UDim2.new(0, 320, 0, 240)
    popup.Position = UDim2.new(0.5, -160, 0.5, -120)
    TweenService:Create(popup, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 340, 0, 260),
        Position = UDim2.new(0.5, -170, 0.5, -130),
        BackgroundTransparency = 0
    }):Play()
    TweenService:Create(hdr, TweenInfo.new(0.2), {TextTransparency = 0}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.2), {TextTransparency = 0}):Play()
    TweenService:Create(msg, TweenInfo.new(0.25), {TextTransparency = 0}):Play()
    TweenService:Create(okBtn, TweenInfo.new(0.25), {TextTransparency = 0, BackgroundTransparency = 0}):Play()

    -- Deduct wallet with count-down animation
    local oldBalance = balanceValue
    balanceValue = math.max(0, balanceValue - entry.price)
    local targetBalance = balanceValue
    local elapsed = 0
    local duration = 0.9
    local conn
    conn = RunService.RenderStepped:Connect(function(dt)
        elapsed = elapsed + dt
        local a = math.clamp(elapsed / duration, 0, 1)
        local current = oldBalance + (targetBalance - oldBalance) * a
        walletLbl.Text = fmt(current)
        if a >= 1 then
            conn:Disconnect()
            walletLbl.Text = fmt(balanceValue)
        end
    end)

    local function closeAll()
        local tweenOut = TweenService:Create(popup, TweenInfo.new(0.16), {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 310, 0, 230)
        })
        tweenOut:Play()
        tweenOut.Completed:Connect(function()
            if popup and popup.Parent then popup:Destroy() end
            if activePopup == popup then activePopup = nil end
        end)
    end

    closeBtn.MouseButton1Click:Connect(closeAll)
    okBtn.MouseButton1Click:Connect(closeAll)
end

-- ========== DETECT FRUIT FROM REAL SHOP ==========
local fruitNames = {}
for _, f in ipairs(FRUITS) do
    fruitNames[f.name] = true
    local short = f.name:gsub("Permanent ", ""):gsub(" Fruit", ""):gsub("Human: ", "")
    fruitNames[short] = f.name
end

local function getSelectedFruitFromShop()
    local best = nil
    for _, gui in ipairs(playerGui:GetChildren()) do
        if gui:IsA("ScreenGui") then
            for _, d in ipairs(gui:GetDescendants()) do
                if d:IsA("TextLabel") and d.Visible then
                    local key = fruitNames[d.Text]
                    if key then
                        if type(key) == "boolean" then
                            best = d.Text
                        else
                            best = key
                        end
                    end
                end
            end
        end
    end
    return best or "Dragon"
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
                            if txt:find("gift") or nm:find("gift") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop()
                                    selectedEntry = fruitMap[f] or FRUITS[#FRUITS]
                                    openGlobalGift()
                                end)
                            elseif txt:find("unlock") or nm:find("unlock") or txt:find("buy") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop()
                                    selectedEntry = fruitMap[f] or FRUITS[#FRUITS]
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

-- Clear modals on RightShift
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        if activePopup and activePopup.Parent then
            activePopup:Destroy()
            activePopup = nil
        end
    end
end)