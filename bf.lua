-- Blox Fruits — Fake Global Gift Flow + 700k Robux Wallet (visual prank only)
-- Client-side only. No real Robux, no real gift.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========== CONFIG ==========
local START_BALANCE = 700000
local CURRENCY = "R$"
local ROBUX_BLUE = Color3.fromRGB(0, 162, 255)
local GOLD = Color3.fromRGB(255, 200, 50)
local WHITE = Color3.fromRGB(245, 245, 245)
local GREY = Color3.fromRGB(150, 150, 150)
local DARK = Color3.fromRGB(20, 20, 20)
local CARD = Color3.fromRGB(32, 32, 32)
-- ============================

local FRUITS = {
    {name = "Rocket",   price = 50},
    {name = "Spin",     price = 50},
    {name = "Chop",     price = 100},
    {name = "Spring",   price = 200},
    {name = "Bomb",     price = 250},
    {name = "Smoke",    price = 300},
    {name = "Spike",    price = 400},
    {name = "Flame",    price = 500},
    {name = "Falcon",   price = 600},
    {name = "Ice",      price = 750},
    {name = "Sand",     price = 800},
    {name = "Dark",     price = 900},
    {name = "Diamond",  price = 1000},
    {name = "Light",    price = 1200},
    {name = "Rubber",   price = 1300},
    {name = "Barrier",  price = 1500},
    {name = "Magma",    price = 1700},
    {name = "Door",     price = 1800},
    {name = "Quake",    price = 2000},
    {name = "Buddha",   price = 2200},
    {name = "Love",     price = 2400},
    {name = "Spider",   price = 2500},
    {name = "Sound",    price = 2600},
    {name = "Phoenix",  price = 2800},
    {name = "Portal",   price = 2900},
    {name = "Rumble",   price = 3000},
    {name = "Pain",     price = 3100},
    {name = "Blizzard", price = 3200},
    {name = "Gravity",  price = 3300},
    {name = "Mammoth",  price = 3400},
    {name = "T-Rex",    price = 3500},
    {name = "Dough",    price = 3600},
    {name = "Shadow",   price = 3800},
    {name = "Venom",    price = 3900},
    {name = "Control",  price = 4000},
    {name = "Spirit",   price = 4200},
    {name = "Gas",      price = 4300},
    {name = "Leopard",  price = 4500},
    {name = "Yeti",     price = 4600},
    {name = "Kitsune",  price = 5000},
    {name = "Dragon",   price = 5500},
}

local fruitMap = {}
for _, f in ipairs(FRUITS) do fruitMap[f.name] = f.price end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeBFGlobalGift"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

local balanceValue = START_BALANCE
local selectedFruit = "Rocket"
local selectedPrice = 50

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
rICorner.Parent = rIcon
local rILabel = Instance.new("TextLabel")
rILabel.Size = UDim2.new(1, 0, 1, 0)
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
walletLbl.Text = tostring(balanceValue)
walletLbl.TextColor3 = WHITE
walletLbl.TextXAlignment = Enum.TextXAlignment.Left
walletLbl.TextScaled = true
walletLbl.Font = Enum.Font.GothamBold
walletLbl.Parent = wallet

local function fmt(n)
    local s = tostring(math.floor(n))
    local out = ""
    while #s > 3 do
        out = "," .. s:sub(-3) .. out
        s = s:sub(1, -4)
    end
    return s .. out
end

local function updateWallet()
    walletLbl.Text = fmt(balanceValue)
end
updateWallet()

-- ========== FAKE SEND A GIFT (GLOBAL TRADES) MODAL ==========
local function openGlobalGift()
    local existing = screenGui:FindFirstChild("GlobalGiftModal")
    if existing then existing:Destroy() end

    local modal = Instance.new("Frame")
    modal.Name = "GlobalGiftModal"
    modal.Size = UDim2.new(0, 220, 0, 280)
    modal.Position = UDim2.new(0.5, -110, 0.5, -140)
    modal.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    modal.BorderSizePixel = 0
    modal.Parent = screenGui
    local mCorner = Instance.new("UICorner")
    mCorner.CornerRadius = UDim.new(0, 4)
    mCorner.Parent = modal
    local mStroke = Instance.new("UIStroke")
    mStroke.Color = GOLD
    mStroke.Thickness = 2
    mStroke.Parent = modal

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 24)
    title.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    title.Text = "Send a Gift"
    title.TextColor3 = WHITE
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = modal

    local tabs = Instance.new("Frame")
    tabs.Size = UDim2.new(1, -12, 0, 20)
    tabs.Position = UDim2.new(0, 6, 0, 26)
    tabs.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tabs.BorderSizePixel = 0
    tabs.Parent = modal

    local serverTab = Instance.new("TextButton")
    serverTab.Size = UDim2.new(0.5, 0, 1, 0)
    serverTab.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    serverTab.Text = "Server"
    serverTab.TextColor3 = WHITE
    serverTab.TextScaled = true
    serverTab.Font = Enum.Font.GothamBold
    serverTab.Parent = tabs

    local globalTab = Instance.new("TextButton")
    globalTab.Size = UDim2.new(0.5, 0, 1, 0)
    globalTab.Position = UDim2.new(0.5, 0, 0, 0)
    globalTab.BackgroundColor3 = Color3.fromRGB(80, 70, 20)
    globalTab.Text = "Global"
    globalTab.TextColor3 = WHITE
    globalTab.TextScaled = true
    globalTab.Font = Enum.Font.GothamBold
    globalTab.Parent = tabs

    local search = Instance.new("TextBox")
    search.Size = UDim2.new(1, -12, 0, 20)
    search.Position = UDim2.new(0, 6, 0, 50)
    search.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    search.PlaceholderText = "Search Player..."
    search.Text = ""
    search.TextColor3 = WHITE
    search.TextScaled = true
    search.Font = Enum.Font.Gotham
    search.Parent = modal

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -12, 0, 122)
    list.Position = UDim2.new(0, 6, 0, 74)
    list.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = modal

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 2)
    layout.Parent = list

    local targetPlayer = nil
    local globalNames = {
        {"Store Into Inventory", "store_inventory"},
        {"liffyThepro123", "liffyThepro123"},
        {"god_sensei0", "god_sensei0"},
        {"Prince201528", "Prince201528"},
    }

    local function populate(filter)
        for _, c in ipairs(list:GetChildren()) do
            if c:IsA("TextButton") then c:Destroy() end
        end
        filter = (filter or ""):lower()

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.DisplayName:lower():find(filter, 1, true) then
                local row = Instance.new("TextButton")
                row.Size = UDim2.new(1, 0, 0, 26)
                row.BackgroundColor3 = CARD
                row.BorderSizePixel = 0
                row.Text = ""
                row.AutoButtonColor = false
                row.Parent = list

                local n = Instance.new("TextLabel")
                n.Size = UDim2.new(1, -8, 0, 14)
                n.Position = UDim2.new(0, 6, 0, 1)
                n.BackgroundTransparency = 1
                n.Text = p.DisplayName
                n.TextColor3 = WHITE
                n.TextXAlignment = Enum.TextXAlignment.Left
                n.TextScaled = true
                n.Font = Enum.Font.GothamBold
                n.Parent = row

                local u = Instance.new("TextLabel")
                u.Size = UDim2.new(1, -8, 0, 10)
                u.Position = UDim2.new(0, 6, 0, 14)
                u.BackgroundTransparency = 1
                u.Text = "@" .. p.Name
                u.TextColor3 = GREY
                u.TextXAlignment = Enum.TextXAlignment.Left
                u.TextScaled = true
                u.Font = Enum.Font.Gotham
                u.Parent = row

                row.MouseButton1Click:Connect(function()
                    targetPlayer = p
                    for _, c in ipairs(list:GetChildren()) do
                        if c:IsA("TextButton") then c.BackgroundColor3 = CARD end
                    end
                    row.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                end)
            end
        end

        if #list:GetChildren() <= 1 then
            for _, entry in ipairs(globalNames) do
                if entry[1]:lower():find(filter, 1, true) then
                    local row = Instance.new("TextButton")
                    row.Size = UDim2.new(1, 0, 0, 26)
                    row.BackgroundColor3 = CARD
                    row.BorderSizePixel = 0
                    row.Text = ""
                    row.AutoButtonColor = false
                    row.Parent = list

                    local n = Instance.new("TextLabel")
                    n.Size = UDim2.new(1, -8, 0, 14)
                    n.Position = UDim2.new(0, 6, 0, 1)
                    n.BackgroundTransparency = 1
                    n.Text = entry[1]
                    n.TextColor3 = WHITE
                    n.TextXAlignment = Enum.TextXAlignment.Left
                    n.TextScaled = true
                    n.Font = Enum.Font.GothamBold
                    n.Parent = row

                    local u = Instance.new("TextLabel")
                    u.Size = UDim2.new(1, -8, 0, 10)
                    u.Position = UDim2.new(0, 6, 0, 14)
                    u.BackgroundTransparency = 1
                    u.Text = "@" .. entry[2]
                    u.TextColor3 = GREY
                    u.TextXAlignment = Enum.TextXAlignment.Left
                    u.TextScaled = true
                    u.Font = Enum.Font.Gotham
                    u.Parent = row

                    row.MouseButton1Click:Connect(function()
                        targetPlayer = {Name = entry[2], DisplayName = entry[1]}
                        for _, c in ipairs(list:GetChildren()) do
                            if c:IsA("TextButton") then c.BackgroundColor3 = CARD end
                        end
                        row.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                    end)
                end
            end
        end
    end

    populate("")
    search:GetPropertyChangedSignal("Text"):Connect(function() populate(search.Text) end)

    local payRow = Instance.new("Frame")
    payRow.Size = UDim2.new(1, -12, 0, 26)
    payRow.Position = UDim2.new(0, 6, 1, -58)
    payRow.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    payRow.BorderSizePixel = 0
    payRow.Parent = modal

    local payLbl = Instance.new("TextLabel")
    payLbl.Size = UDim2.new(1, -8, 1, 0)
    payLbl.Position = UDim2.new(0, 6, 0, 0)
    payLbl.BackgroundTransparency = 1
    payLbl.Text = CURRENCY .. " " .. selectedPrice
    payLbl.TextColor3 = WHITE
    payLbl.TextXAlignment = Enum.TextXAlignment.Left
    payLbl.TextScaled = true
    payLbl.Font = Enum.Font.GothamBold
    payLbl.Parent = payRow

    local cancelBtn = Instance.new("TextButton")
    cancelBtn.Size = UDim2.new(0, 58, 0, 26)
    cancelBtn.Position = UDim2.new(1, -64, 1, -58)
    cancelBtn.BackgroundColor3 = GOLD
    cancelBtn.Text = "Cancel"
    cancelBtn.TextColor3 = DARK
    cancelBtn.TextScaled = true
    cancelBtn.Font = Enum.Font.GothamBold
    cancelBtn.Parent = modal

    local sendBtn = Instance.new("TextButton")
    sendBtn.Size = UDim2.new(0, 62, 0, 26)
    sendBtn.Position = UDim2.new(1, -132, 1, -58)
    sendBtn.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    sendBtn.Text = "Gift"
    sendBtn.TextColor3 = WHITE
    sendBtn.TextScaled = true
    sendBtn.Font = Enum.Font.GothamBold
    sendBtn.Parent = modal

    local footer = Instance.new("TextLabel")
    footer.Size = UDim2.new(1, -12, 0, 16)
    footer.Position = UDim2.new(0, 6, 1, -24)
    footer.BackgroundTransparency = 1
    footer.Text = "Gifting <Permanent " .. selectedFruit .. ">"
    footer.TextColor3 = WHITE
    footer.TextScaled = true
    footer.Font = Enum.Font.Gotham
    footer.Parent = modal

    cancelBtn.MouseButton1Click:Connect(function() modal:Destroy() end)

    sendBtn.MouseButton1Click:Connect(function()
        if balanceValue < selectedPrice then
            footer.Text = "Insufficient Robux balance"
            footer.TextColor3 = Color3.fromRGB(255, 80, 80)
            return
        end
        if not targetPlayer then
            footer.Text = "Select a player first"
            footer.TextColor3 = Color3.fromRGB(255, 80, 80)
            return
        end

        balanceValue = balanceValue - selectedPrice
        updateWallet()
        modal:Destroy()

        local toast = Instance.new("Frame")
        toast.Size = UDim2.new(0, 320, 0, 48)
        toast.Position = UDim2.new(0.5, -160, 0.85, 0)
        toast.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        toast.BorderSizePixel = 0
        toast.Parent = screenGui
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = toast
        local ts = Instance.new("UIStroke")
        ts.Color = GOLD
        ts.Thickness = 1
        ts.Parent = toast

        local tl = Instance.new("TextLabel")
        tl.Size = UDim2.new(1, -16, 1, 0)
        tl.Position = UDim2.new(0, 8, 0, 0)
        tl.BackgroundTransparency = 1
        tl.Text = "✓ Sent Permanent " .. selectedFruit .. " to " .. targetPlayer.DisplayName
        tl.TextColor3 = WHITE
        tl.TextScaled = true
        tl.Font = Enum.Font.GothamBold
        tl.Parent = toast

        task.wait(2.5)
        toast:Destroy()
    end)
end

-- ========== BUY ROBUX POPUP ==========
local function openBuyRobux()
    local existing = screenGui:FindFirstChild("BuyRobuxPopup")
    if existing then existing:Destroy() end

    local popup = Instance.new("Frame")
    popup.Name = "BuyRobuxPopup"
    popup.Size = UDim2.new(0, 340, 0, 400)
    popup.Position = UDim2.new(0.5, -170, 0.5, -200)
    popup.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
    popup.BorderSizePixel = 0
    popup.Parent = screenGui
    local pCorner = Instance.new("UICorner")
    pCorner.CornerRadius = UDim.new(0, 12)
    pCorner.Parent = popup

    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -60, 0, 30)
    hdr.Position = UDim2.new(0, 16, 0, 12)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Buy Robux and item"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextScaled = true
    hdr.Font = Enum.Font.GothamBold
    hdr.Parent = popup

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 26, 0, 26)
    closeBtn.Position = UDim2.new(1, -36, 0, 12)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WHITE
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = popup

    local itemBox = Instance.new("Frame")
    itemBox.Size = UDim2.new(1, -32, 0, 68)
    itemBox.Position = UDim2.new(0, 16, 0, 50)
    itemBox.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
    itemBox.BorderSizePixel = 0
    itemBox.Parent = popup
    local ibCorner = Instance.new("UICorner")
    ibCorner.CornerRadius = UDim.new(0, 8)
    ibCorner.Parent = itemBox

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 50, 0, 50)
    icon.Position = UDim2.new(0, 10, 0.5, -25)
    icon.BackgroundColor3 = Color3.fromRGB(60, 60, 64)
    icon.Text = "🚀"
    icon.TextScaled = true
    icon.Parent = itemBox
    local ic = Instance.new("UICorner")
    ic.CornerRadius = UDim.new(0, 6)
    ic.Parent = icon

    local iName = Instance.new("TextLabel")
    iName.Size = UDim2.new(1, -76, 0, 20)
    iName.Position = UDim2.new(0, 68, 0, 12)
    iName.BackgroundTransparency = 1
    iName.Text = selectedFruit
    iName.TextColor3 = WHITE
    iName.TextXAlignment = Enum.TextXAlignment.Left
    iName.TextScaled = true
    iName.Font = Enum.Font.GothamBold
    iName.Parent = itemBox

    local iPrice = Instance.new("TextLabel")
    iPrice.Size = UDim2.new(1, -76, 0, 16)
    iPrice.Position = UDim2.new(0, 68, 0, 36)
    iPrice.BackgroundTransparency = 1
    iPrice.Text = CURRENCY .. " " .. selectedPrice
    iPrice.TextColor3 = ROBUX_BLUE
    iPrice.TextXAlignment = Enum.TextXAlignment.Left
    iPrice.TextScaled = true
    iPrice.Font = Enum.Font.GothamBold
    iPrice.Parent = itemBox

    local amountRow = Instance.new("Frame")
    amountRow.Size = UDim2.new(1, -32, 0, 46)
    amountRow.Position = UDim2.new(0, 16, 0, 130)
    amountRow.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
    amountRow.BorderSizePixel = 0
    amountRow.Parent = popup
    local ac = Instance.new("UICorner")
    ac.CornerRadius = UDim.new(0, 8)
    ac.Parent = amountRow

    local aLbl = Instance.new("TextLabel")
    aLbl.Size = UDim2.new(0.5, -8, 1, 0)
    aLbl.Position = UDim2.new(0, 12, 0, 0)
    aLbl.BackgroundTransparency = 1
    aLbl.Text = CURRENCY .. " 80"
    aLbl.TextColor3 = WHITE
    aLbl.TextXAlignment = Enum.TextXAlignment.Left
    aLbl.TextScaled = true
    aLbl.Font = Enum.Font.GothamBold
    aLbl.Parent = amountRow

    local aPrice = Instance.new("TextLabel")
    aPrice.Size = UDim2.new(0.5, -8, 1, 0)
    aPrice.Position = UDim2.new(0.5, 0, 0, 0)
    aPrice.BackgroundTransparency = 1
    aPrice.Text = "₱70.00"
    aPrice.TextColor3 = WHITE
    aPrice.TextXAlignment = Enum.TextXAlignment.Right
    aPrice.TextScaled = true
    aPrice.Font = Enum.Font.GothamBold
    aPrice.Parent = amountRow

    local buyBtn = Instance.new("TextButton")
    buyBtn.Size = UDim2.new(1, -32, 0, 40)
    buyBtn.Position = UDim2.new(0, 16, 1, -64)
    buyBtn.BackgroundColor3 = ROBUX_BLUE
    buyBtn.Text = "Buy"
    buyBtn.TextColor3 = WHITE
    buyBtn.TextScaled = true
    buyBtn.Font = Enum.Font.GothamBold
    buyBtn.Parent = popup
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = buyBtn

    local discBtn = Instance.new("TextButton")
    discBtn.Size = UDim2.new(1, -32, 0, 38)
    discBtn.Position = UDim2.new(0, 16, 1, -106)
    discBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 54)
    discBtn.Text = "Get 10% off"
    discBtn.TextColor3 = WHITE
    discBtn.TextScaled = true
    discBtn.Font = Enum.Font.GothamBold
    discBtn.Parent = popup
    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 8)
    dc.Parent = discBtn

    local foot = Instance.new("TextLabel")
    foot.Size = UDim2.new(1, -32, 0, 16)
    foot.Position = UDim2.new(0, 16, 1, -22)
    foot.BackgroundTransparency = 1
    foot.Text = "Your payment method will be charged. Roblox Terms of Use apply."
    foot.TextColor3 = GREY
    foot.TextXAlignment = Enum.TextXAlignment.Left
    foot.TextScaled = true
    foot.Font = Enum.Font.Gotham
    foot.Parent = popup

    closeBtn.MouseButton1Click:Connect(function() popup:Destroy() end)
    buyBtn.MouseButton1Click:Connect(function()
        popup:Destroy()
        balanceValue = balanceValue - selectedPrice
        updateWallet()
    end)
end

-- ========== DETECT FRUIT FROM REAL SHOP ==========
local fruitNames = {}
for _, f in ipairs(FRUITS) do fruitNames[f.name] = true end

local function getSelectedFruitFromShop()
    local best = nil
    for _, gui in ipairs(playerGui:GetChildren()) do
        if gui:IsA("ScreenGui") then
            for _, d in ipairs(gui:GetDescendants()) do
                if d:IsA("TextLabel") and d.Visible and fruitNames[d.Text] then
                    best = d.Text
                end
            end
        end
    end
    return best or "Rocket"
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
                            if txt:find("gift") or d.Name:lower():find("gift") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop()
                                    selectedFruit = f
                                    selectedPrice = fruitMap[f] or 50
                                    openGlobalGift()
                                end)
                            elseif txt:find("unlock") or d.Name:lower():find("unlock") or txt:find("buy") then
                                hooked[d] = true
                                d.MouseButton1Click:Connect(function()
                                    local f = getSelectedFruitFromShop()
                                    selectedFruit = f
                                    selectedPrice = fruitMap[f] or 50
                                    openBuyRobux()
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
        for _, n in ipairs({"GlobalGiftModal", "BuyRobuxPopup"}) do
            local g = screenGui:FindFirstChild(n)
            if g then g:Destroy() end
        end
    end
end)