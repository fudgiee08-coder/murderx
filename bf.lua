-- Blox Fruits — Fake Global Gift Flow + 700k Robux Wallet (visual prank only)
-- Client-side only. No real Robux, no real gift.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========== CONFIG ==========
local START_BALANCE = 700000
local CURRENCY = "R$"
local ROBUX_BLUE = Color3.fromRGB(0, 162, 255)
local GOLD = Color3.fromRGB(245, 195, 45)
local WHITE = Color3.fromRGB(245, 245, 245)
local GREY = Color3.fromRGB(150, 150, 150)
local DARK = Color3.fromRGB(18, 18, 20)
local CARD = Color3.fromRGB(28, 28, 30)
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
local activePopup = nil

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

-- ========== FAKE SEND A GIFT (EXACT SCREENSHOT 2 + ANIMATION) ==========
local function openGlobalGift()
    if activePopup and activePopup.Parent then
        activePopup:Destroy()
    end

    local modal = Instance.new("Frame")
    modal.Name = "GlobalGiftModal"
    modal.Size = UDim2.new(0, 224, 0, 282)
    modal.Position = UDim2.new(0.5, -112, 0.5, -141)
    modal.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    modal.BorderSizePixel = 0
    modal.Parent = screenGui
    activePopup = modal

    local mCorner = Instance.new("UICorner")
    mCorner.CornerRadius = UDim.new(0, 3)
    mCorner.Parent = modal

    local mStroke = Instance.new("UIStroke")
    mStroke.Color = Color3.fromRGB(170, 145, 45)
    mStroke.Thickness = 2
    mStroke.Parent = modal

    -- Title bar
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 24)
    title.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    title.BorderSizePixel = 0
    title.Text = "Send a Gift"
    title.TextColor3 = WHITE
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = modal

    -- Server / Global tabs
    local tabs = Instance.new("Frame")
    tabs.Size = UDim2.new(1, -10, 0, 22)
    tabs.Position = UDim2.new(0, 5, 0, 28)
    tabs.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    tabs.BorderSizePixel = 0
    tabs.Parent = modal

    local serverTab = Instance.new("TextButton")
    serverTab.Size = UDim2.new(0.5, 0, 1, 0)
    serverTab.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    serverTab.Text = "▤ Server"
    serverTab.TextColor3 = Color3.fromRGB(220, 220, 220)
    serverTab.TextScaled = true
    serverTab.Font = Enum.Font.GothamBold
    serverTab.Parent = tabs

    local globalTab = Instance.new("TextButton")
    globalTab.Size = UDim2.new(0.5, 0, 1, 0)
    globalTab.Position = UDim2.new(0.5, 0, 0, 0)
    globalTab.BackgroundColor3 = Color3.fromRGB(90, 78, 22)
    globalTab.Text = "🌐 Global"
    globalTab.TextColor3 = Color3.fromRGB(255, 230, 100)
    globalTab.TextScaled = true
    globalTab.Font = Enum.Font.GothamBold
    globalTab.Parent = tabs

    -- Search box
    local search = Instance.new("TextBox")
    search.Size = UDim2.new(1, -10, 0, 18)
    search.Position = UDim2.new(0, 5, 0, 52)
    search.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    search.PlaceholderText = "🔍 Search Player..."
    search.Text = ""
    search.TextColor3 = WHITE
    search.PlaceholderColor3 = Color3.fromRGB(140, 140, 140)
    search.TextScaled = true
    search.Font = Enum.Font.Gotham
    search.Parent = modal

    -- Player list
    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -10, 0, 122)
    list.Position = UDim2.new(0, 5, 0, 72)
    list.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 2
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

    local function makeRow(displayName, username, playerObj)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -4, 0, 28)
        row.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
        row.BorderSizePixel = 0
        row.Text = ""
        row.AutoButtonColor = false
        row.Parent = list

        local n = Instance.new("TextLabel")
        n.Size = UDim2.new(1, -30, 0, 14)
        n.Position = UDim2.new(0, 26, 0, 1)
        n.BackgroundTransparency = 1
        n.Text = displayName
        n.TextColor3 = WHITE
        n.TextXAlignment = Enum.TextXAlignment.Left
        n.TextScaled = true
        n.Font = Enum.Font.GothamBold
        n.Parent = row

        local u = Instance.new("TextLabel")
        u.Size = UDim2.new(1, -30, 0, 10)
        u.Position = UDim2.new(0, 26, 0, 15)
        u.BackgroundTransparency = 1
        u.Text = "@" .. username
        u.TextColor3 = GREY
        u.TextXAlignment = Enum.TextXAlignment.Left
        u.TextScaled = true
        u.Font = Enum.Font.Gotham
        u.Parent = row

        -- Tiny avatar placeholder square
        local av = Instance.new("Frame")
        av.Size = UDim2.new(0, 20, 0, 20)
        av.Position = UDim2.new(0, 4, 0.5, -10)
        av.BackgroundColor3 = Color3.fromRGB(80, 65, 30)
        av.BorderSizePixel = 0
        av.Parent = row
        local avc = Instance.new("UICorner")
        avc.CornerRadius = UDim.new(0, 2)
        avc.Parent = av

        row.MouseButton1Click:Connect(function()
            targetPlayer = playerObj or {Name = username, DisplayName = displayName}
            for _, c in ipairs(list:GetChildren()) do
                if c:IsA("TextButton") then c.BackgroundColor3 = Color3.fromRGB(36, 36, 36) end
            end
            row.BackgroundColor3 = Color3.fromRGB(75, 68, 30)
        end)
    end

    local function populate(filter)
        for _, c in ipairs(list:GetChildren()) do
            if c:IsA("TextButton") then c:Destroy() end
        end
        filter = (filter or ""):lower()

        local count = 0
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.DisplayName:lower():find(filter, 1, true) then
                makeRow(p.DisplayName, p.Name, p)
                count = count + 1
            end
        end

        if count == 0 then
            for _, entry in ipairs(globalNames) do
                if entry[1]:lower():find(filter, 1, true) then
                    makeRow(entry[1], entry[2], nil)
                end
            end
        end
    end

    populate("")
    search:GetPropertyChangedSignal("Text"):Connect(function() populate(search.Text) end)

    -- Price row + Cancel
    local payRow = Instance.new("Frame")
    payRow.Size = UDim2.new(0, 130, 0, 28)
    payRow.Position = UDim2.new(0, 5, 1, -54)
    payRow.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
    payRow.BorderSizePixel = 0
    payRow.Parent = modal

    local payLbl = Instance.new("TextLabel")
    payLbl.Size = UDim2.new(1, -8, 1, 0)
    payLbl.Position = UDim2.new(0, 24, 0, 0)
    payLbl.BackgroundTransparency = 1
    payLbl.Text = selectedPrice
    payLbl.TextColor3 = WHITE
    payLbl.TextXAlignment = Enum.TextXAlignment.Left
    payLbl.TextScaled = true
    payLbl.Font = Enum.Font.GothamBold
    payLbl.Parent = payRow

    local payIcon = Instance.new("TextLabel")
    payIcon.Size = UDim2.new(0, 20, 1, 0)
    payIcon.Position = UDim2.new(0, 4, 0, 0)
    payIcon.BackgroundTransparency = 1
    payIcon.Text = "R$"
    payIcon.TextColor3 = WHITE
    payIcon.TextScaled = true
    payIcon.Font = Enum.Font.GothamBlack
    payIcon.Parent = payRow

    local cancelBtn = Instance.new("TextButton")
    cancelBtn.Size = UDim2.new(0, 78, 0, 28)
    cancelBtn.Position = UDim2.new(1, -83, 1, -54)
    cancelBtn.BackgroundColor3 = Color3.fromRGB(235, 200, 45)
    cancelBtn.Text = "Cancel"
    cancelBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
    cancelBtn.TextScaled = true
    cancelBtn.Font = Enum.Font.GothamBlack
    cancelBtn.Parent = modal

    -- Clicking price row (not Cancel) confirms the gift, like real flow
    payRow.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if not targetPlayer then
                return
            end
            if balanceValue < selectedPrice then
                return
            end

            -- Animate out
            local tweenOut = TweenService:Create(modal, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(0, 180, 0, 0),
                Position = UDim2.new(0.5, -90, 0.5, 0),
                BackgroundTransparency = 1
            })
            tweenOut:Play()
            tweenOut.Completed:Connect(function()
                modal:Destroy()
            end)

            -- Count up animation on the robux wallet as the gift sends
            local oldBalance = balanceValue
            balanceValue = balanceValue - selectedPrice
            local targetBalance = balanceValue
            local elapsed = 0
            local duration = 0.9

            local conn
            conn = RunService.RenderStepped:Connect(function(dt)
                elapsed = elapsed + dt
                local alpha = math.clamp(elapsed / duration, 0, 1)
                local current = oldBalance + (targetBalance - oldBalance) * alpha
                walletLbl.Text = fmt(current)
                if alpha >= 1 then
                    conn:Disconnect()
                    walletLbl.Text = fmt(balanceValue)
                end
            end)

            -- Success toast with pop animation
            local toast = Instance.new("Frame")
            toast.Size = UDim2.new(0, 320, 0, 48)
            toast.Position = UDim2.new(0.5, -160, 0.9, 0)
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

            TweenService:Create(toast, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, -160, 0.8, 0)
            }):Play()

            task.wait(2.5)
            TweenService:Create(toast, TweenInfo.new(0.2), {
                Position = UDim2.new(0.5, -160, 0.9, 0),
                BackgroundTransparency = 1
            }):Play()
            task.wait(0.2)
            toast:Destroy()
        end
    end)

    local footer = Instance.new("TextLabel")
    footer.Size = UDim2.new(1, -10, 0, 16)
    footer.Position = UDim2.new(0, 5, 1, -22)
    footer.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    footer.BackgroundTransparency = 0.1
    footer.Text = "Gifting <Permanent " .. selectedFruit .. ">"
    footer.TextColor3 = WHITE
    footer.TextScaled = true
    footer.Font = Enum.Font.Gotham
    footer.Parent = modal

    cancelBtn.MouseButton1Click:Connect(function()
        local tween = TweenService:Create(modal, TweenInfo.new(0.15), {
            Size = UDim2.new(0, 180, 0, 0),
            BackgroundTransparency = 1
        })
        tween:Play()
        tween.Completed:Connect(function() modal:Destroy() end)
    end)
end

-- ========== FAKE BUY ROBUX POPUP (EXACT SCREENSHOT 1 + ROBUX ON LOAD) ==========
local function openBuyRobux()
    if activePopup and activePopup.Parent then
        activePopup:Destroy()
    end

    local popup = Instance.new("Frame")
    popup.Name = "BuyRobuxPopup"
    popup.Size = UDim2.new(0, 350, 0, 430)
    popup.Position = UDim2.new(0.5, -175, 0.5, -215)
    popup.BackgroundColor3 = Color3.fromRGB(32, 32, 34)
    popup.BorderSizePixel = 0
    popup.Parent = screenGui
    activePopup = popup
    local pCorner = Instance.new("UICorner")
    pCorner.CornerRadius = UDim.new(0, 12)
    pCorner.Parent = popup

    -- Header: "Buy Robux and item" + R$ 0 count-up on load
    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -100, 0, 30)
    hdr.Position = UDim2.new(0, 16, 0, 12)
    hdr.BackgroundTransparency = 1
    hdr.Text = "Buy Robux and item"
    hdr.TextColor3 = WHITE
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.TextScaled = true
    hdr.Font = Enum.Font.GothamBold
    hdr.Parent = popup

    local topRobuxLbl = Instance.new("TextLabel")
    topRobuxLbl.Size = UDim2.new(0, 70, 0, 24)
    topRobuxLbl.Position = UDim2.new(1, -106, 0, 15)
    topRobuxLbl.BackgroundTransparency = 1
    topRobuxLbl.Text = "R$ 0"
    topRobuxLbl.TextColor3 = WHITE
    topRobuxLbl.TextXAlignment = Enum.TextXAlignment.Right
    topRobuxLbl.TextScaled = true
    topRobuxLbl.Font = Enum.Font.GothamBold
    topRobuxLbl.Parent = popup

    -- Animate top robux from 0 to current balance when popup opens
    local startBal = 0
    local endBal = balanceValue
    local t0 = tick()
    local conn
    conn = RunService.RenderStepped:Connect(function()
        local a = math.clamp((tick() - t0) / 1.1, 0, 1)
        local val = math.floor(startBal + (endBal - startBal) * a)
        topRobuxLbl.Text = "R$ " .. fmt(val)
        if a >= 1 then
            conn:Disconnect()
            topRobuxLbl.Text = "R$ " .. fmt(balanceValue)
        end
    end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 26, 0, 26)
    closeBtn.Position = UDim2.new(1, -36, 0, 14)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "×"
    closeBtn.TextColor3 = WHITE
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = popup

    local itemBox = Instance.new("Frame")
    itemBox.Size = UDim2.new(1, -32, 0, 68)
    itemBox.Position = UDim2.new(0, 16, 0, 52)
    itemBox.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
    itemBox.BorderSizePixel = 0
    itemBox.Parent = popup
    local ibCorner = Instance.new("UICorner")
    ibCorner.CornerRadius = UDim.new(0, 8)
    ibCorner.Parent = itemBox

    local icon = Instance.new("Frame")
    icon.Size = UDim2.new(0, 50, 0, 50)
    icon.Position = UDim2.new(0, 10, 0.5, -25)
    icon.BackgroundColor3 = Color3.fromRGB(255, 120, 40)
    icon.BorderSizePixel = 0
    icon.Parent = itemBox
    local ic = Instance.new("UICorner")
    ic.CornerRadius = UDim.new(0, 6)
    ic.Parent = icon
    local iconEmoji = Instance.new("TextLabel")
    iconEmoji.Size = UDim2.new(1, 0, 1, 0)
    iconEmoji.BackgroundTransparency = 1
    iconEmoji.Text = "🚀"
    iconEmoji.TextScaled = true
    iconEmoji.Parent = icon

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
    iPrice.Text = "R$ " .. selectedPrice
    iPrice.TextColor3 = WHITE
    iPrice.TextXAlignment = Enum.TextXAlignment.Left
    iPrice.TextScaled = true
    iPrice.Font = Enum.Font.GothamBold
    iPrice.Parent = itemBox

    -- Option 1: R$ 80 / ₱70.00
    local amountRow = Instance.new("Frame")
    amountRow.Size = UDim2.new(1, -32, 0, 46)
    amountRow.Position = UDim2.new(0, 16, 0, 130)
    amountRow.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
    amountRow.BorderSizePixel = 0
    amountRow.Parent = popup
    local ac = Instance.new("UICorner")
    ac.CornerRadius = UDim.new(0, 8)
    ac.Parent = amountRow

    local aLbl = Instance.new("TextLabel")
    aLbl.Size = UDim2.new(0.5, -8, 1, 0)
    aLbl.Position = UDim2.new(0, 12, 0, 0)
    aLbl.BackgroundTransparency = 1
    aLbl.Text = "R$ 80"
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

    -- Option 2: R$ 4,500 / ₱3,400.00
    local amountRow2 = Instance.new("Frame")
    amountRow2.Size = UDim2.new(1, -32, 0, 46)
    amountRow2.Position = UDim2.new(0, 16, 0, 186)
    amountRow2.BackgroundColor3 = Color3.fromRGB(42, 42, 46)
    amountRow2.BorderSizePixel = 0
    amountRow2.Parent = popup
    local ac2 = Instance.new("UICorner")
    ac2.CornerRadius = UDim.new(0, 8)
    ac2.Parent = amountRow2

    local a2Lbl = Instance.new("TextLabel")
    a2Lbl.Size = UDim2.new(0.5, -8, 1, 0)
    a2Lbl.Position = UDim2.new(0, 12, 0, 0)
    a2Lbl.BackgroundTransparency = 1
    a2Lbl.Text = "R$ 4,500"
    a2Lbl.TextColor3 = WHITE
    a2Lbl.TextXAlignment = Enum.TextXAlignment.Left
    a2Lbl.TextScaled = true
    a2Lbl.Font = Enum.Font.GothamBold
    a2Lbl.Parent = amountRow2

    local a2Price = Instance.new("TextLabel")
    a2Price.Size = UDim2.new(0.5, -8, 1, 0)
    a2Price.Position = UDim2.new(0.5, 0, 0, 0)
    a2Price.BackgroundTransparency = 1
    a2Price.Text = "₱3,400.00"
    a2Price.TextColor3 = WHITE
    a2Price.TextXAlignment = Enum.TextXAlignment.Right
    a2Price.TextScaled = true
    a2Price.Font = Enum.Font.GothamBold
    a2Price.Parent = amountRow2

    local buyBtn = Instance.new("TextButton")
    buyBtn.Size = UDim2.new(1, -32, 0, 42)
    buyBtn.Position = UDim2.new(0, 16, 1, -96)
    buyBtn.BackgroundColor3 = Color3.fromRGB(50, 95, 220)
    buyBtn.Text = "Buy"
    buyBtn.TextColor3 = WHITE
    buyBtn.TextScaled = true
    buyBtn.Font = Enum.Font.GothamBold
    buyBtn.Parent = popup
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = buyBtn

    local discBtn = Instance.new("TextButton")
    discBtn.Size = UDim2.new(1, -32, 0, 40)
    discBtn.Position = UDim2.new(0, 16, 1, -50)
    discBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 54)
    discBtn.Text = "🏷️ Get 10% off"
    discBtn.TextColor3 = WHITE
    discBtn.TextScaled = true
    discBtn.Font = Enum.Font.GothamBold
    discBtn.Parent = popup
    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 8)
    dc.Parent = discBtn

    local foot = Instance.new("TextLabel")
    foot.Size = UDim2.new(1, -32, 0, 16)
    foot.Position = UDim2.new(0, 16, 1, -18)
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
        if activePopup and activePopup.Parent then
            activePopup:Destroy()
            activePopup = nil
        end
    end
end)