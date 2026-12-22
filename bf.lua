-- Blox Fruits — Fake Gift Shop + Robux Balance (visual prank only, client-side)
-- LocalScript in StarterPlayerScripts, or run in an executor

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========== CONFIG ==========
local FAKE_BALANCE = 13500       -- fake Robux wallet shown
local CURRENCY = "R$"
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

local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(22, 22, 22)
local WHITE = Color3.fromRGB(245, 245, 245)
local GREY = Color3.fromRGB(140, 140, 140)
local LINE = Color3.fromRGB(60, 60, 60)
local GOLD = Color3.fromRGB(255, 200, 50)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeGiftShop"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

-- ========== FAKE ROBUX BALANCE STRIP (top-left, like a topbar counter) ==========
local balanceBar = Instance.new("Frame")
balanceBar.Name = "BalanceBar"
balanceBar.Size = UDim2.new(0, 180, 0, 32)
balanceBar.Position = UDim2.new(0, 12, 0, 12)
balanceBar.BackgroundColor3 = BLACK
balanceBar.BackgroundTransparency = 0.15
balanceBar.BorderSizePixel = 0
balanceBar.Parent = screenGui
local bbCorner = Instance.new("UICorner")
bbCorner.CornerRadius = UDim.new(0, 6)
bbCorner.Parent = balanceBar
local bbStroke = Instance.new("UIStroke")
bbStroke.Color = LINE
bbStroke.Thickness = 1
bbStroke.Parent = balanceBar

local robuxIcon = Instance.new("Frame")
robuxIcon.Size = UDim2.new(0, 22, 0, 22)
robuxIcon.Position = UDim2.new(0, 6, 0.5, -11)
robuxIcon.BackgroundColor3 = GOLD
robuxIcon.BorderSizePixel = 0
robuxIcon.Parent = balanceBar
local riCorner = Instance.new("UICorner")
riCorner.CornerRadius = UDim.new(0, 4)
riCorner.Parent = robuxIcon
local riLabel = Instance.new("TextLabel")
riLabel.Size = UDim2.new(1, 0, 1, 0)
riLabel.BackgroundTransparency = 1
riLabel.Text = "R$"
riLabel.TextColor3 = BLACK
riLabel.TextScaled = true
riLabel.Font = Enum.Font.GothamBlack
riLabel.Parent = robuxIcon

local balanceValue = FAKE_BALANCE
local balanceLabel = Instance.new("TextLabel")
balanceLabel.Size = UDim2.new(1, -44, 1, 0)
balanceLabel.Position = UDim2.new(0, 34, 0, 0)
balanceLabel.BackgroundTransparency = 1
balanceLabel.Text = tostring(balanceValue)
balanceLabel.TextColor3 = WHITE
balanceLabel.TextXAlignment = Enum.TextXAlignment.Left
balanceLabel.TextScaled = true
balanceLabel.Font = Enum.Font.GothamBold
balanceLabel.Parent = balanceBar

local function updateBalance()
    balanceLabel.Text = tostring(balanceValue)
end

-- ========== FAKE "PERMANENT FRUIT SHOP" OVERLAY ==========
-- Centered shop mimicking the Blox Fruits Gift Shop layout
local shop = Instance.new("Frame")
shop.Name = "GiftShop"
shop.Size = UDim2.new(0, 720, 0, 360)
shop.Position = UDim2.new(0.5, -360, 0.5, -180)
shop.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
shop.BorderSizePixel = 0
shop.Active = true
shop.Parent = screenGui
local shopCorner = Instance.new("UICorner")
shopCorner.CornerRadius = UDim.new(0, 6)
shopCorner.Parent = shop
local shopStroke = Instance.new("UIStroke")
shopStroke.Color = WHITE
shopStroke.Thickness = 2
shopStroke.Transparency = 0.2
shopStroke.Parent = shop

-- Top bar "Permanent Fruit Shop"
local shopTop = Instance.new("Frame")
shopTop.Size = UDim2.new(1, 0, 0, 38)
shopTop.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
shopTop.BorderSizePixel = 0
shopTop.Parent = shop
local stCorner = Instance.new("UICorner")
stCorner.CornerRadius = UDim.new(0, 6)
stCorner.Parent = shopTop

local stTitle = Instance.new("TextLabel")
stTitle.Size = UDim2.new(1, -100, 1, 0)
stTitle.Position = UDim2.new(0, 12, 0, 0)
stTitle.BackgroundTransparency = 1
stTitle.Text = "Permanent Fruit Shop"
stTitle.TextColor3 = WHITE
stTitle.TextXAlignment = Enum.TextXAlignment.Left
stTitle.TextScaled = true
stTitle.Font = Enum.Font.GothamBold
stTitle.Parent = shopTop

local backBtn = Instance.new("TextButton")
backBtn.Size = UDim2.new(0, 50, 0, 22)
backBtn.Position = UDim2.new(1, -62, 0.5, -11)
backBtn.BackgroundColor3 = DARK
backBtn.Text = "Back"
backBtn.TextColor3 = WHITE
backBtn.TextScaled = true
backBtn.Font = Enum.Font.GothamBold
backBtn.Parent = shopTop
local bb2Corner = Instance.new("UICorner")
bb2Corner.CornerRadius = UDim.new(0, 3)
bb2Corner.Parent = backBtn

-- Left fruit card
local card = Instance.new("Frame")
card.Size = UDim2.new(0, 200, 0, 170)
card.Position = UDim2.new(0, 12, 0, 50)
card.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
card.BorderSizePixel = 0
card.Parent = shop
local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 6)
cardCorner.Parent = card

local permTag = Instance.new("TextLabel")
permTag.Size = UDim2.new(0, 70, 0, 18)
permTag.Position = UDim2.new(0, 8, 0, 8)
permTag.BackgroundColor3 = Color3.fromRGB(70, 40, 40)
permTag.Text = "Permanent"
permTag.TextColor3 = WHITE
permTag.TextScaled = true
permTag.Font = Enum.Font.GothamBold
permTag.Parent = card

local rocketIcon = Instance.new("TextLabel")
rocketIcon.Size = UDim2.new(0, 80, 0, 80)
rocketIcon.Position = UDim2.new(0.5, -40, 0, 36)
rocketIcon.BackgroundTransparency = 1
rocketIcon.Text = "🚀"
rocketIcon.TextScaled = true
rocketIcon.Parent = card

local unlockLbl = Instance.new("TextLabel")
unlockLbl.Size = UDim2.new(1, -16, 0, 18)
unlockLbl.Position = UDim2.new(0, 8, 1, -28)
unlockLbl.BackgroundTransparency = 1
unlockLbl.Text = "Unlock Permanently"
unlockLbl.TextColor3 = WHITE
unlockLbl.TextScaled = true
unlockLbl.Font = Enum.Font.GothamBold
unlockLbl.Parent = card

-- Middle details
local selectedFruit = FRUITS[1].name
local selectedPrice = FRUITS[1].price

local fruitNameLbl = Instance.new("TextLabel")
fruitNameLbl.Size = UDim2.new(0, 200, 0, 34)
fruitNameLbl.Position = UDim2.new(0, 224, 0, 50)
fruitNameLbl.BackgroundTransparency = 1
fruitNameLbl.Text = selectedFruit
fruitNameLbl.TextColor3 = WHITE
fruitNameLbl.TextXAlignment = Enum.TextXAlignment.Left
fruitNameLbl.TextScaled = true
fruitNameLbl.Font = Enum.Font.GothamBlack
fruitNameLbl.Parent = shop

local priceLbl = Instance.new("TextLabel")
priceLbl.Size = UDim2.new(0, 200, 0, 20)
priceLbl.Position = UDim2.new(0, 224, 0, 86)
priceLbl.BackgroundTransparency = 1
priceLbl.Text = "R$ " .. selectedPrice
priceLbl.TextColor3 = GOLD
priceLbl.TextXAlignment = Enum.TextXAlignment.Left
priceLbl.TextScaled = true
priceLbl.Font = Enum.Font.GothamBold
priceLbl.Parent = shop

-- Fruit grid on the right
local grid = Instance.new("ScrollingFrame")
grid.Size = UDim2.new(0, 260, 0, 250)
grid.Position = UDim2.new(1, -272, 0, 50)
grid.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
grid.BorderSizePixel = 0
grid.ScrollBarThickness = 3
grid.ScrollBarImageColor3 = GREY
grid.CanvasSize = UDim2.new(0, 0, 0, #FRUITS * 28)
grid.Parent = shop
local gCorner = Instance.new("UICorner")
gCorner.CornerRadius = UDim.new(0, 4)
gCorner.Parent = grid

local gridLayout = Instance.new("UIListLayout")
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
gridLayout.Padding = UDim.new(0, 2)
gridLayout.Parent = grid

for _, fruit in ipairs(FRUITS) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 26)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.BorderSizePixel = 0
    btn.Text = "  " .. fruit.name .. "   —   R$ " .. fruit.price
    btn.TextColor3 = WHITE
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = grid
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = DARK end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25) end)
    btn.MouseButton1Click:Connect(function()
        selectedFruit = fruit.name
        selectedPrice = fruit.price
        fruitNameLbl.Text = fruit.name
        priceLbl.Text = "R$ " .. fruit.price
    end)
end

-- Bottom bar: Unlock permanently button + fake price + gift
local unlockBtn = Instance.new("TextButton")
unlockBtn.Size = UDim2.new(0, 200, 0, 40)
unlockBtn.Position = UDim2.new(0, 12, 1, -50)
unlockBtn.BackgroundColor3 = Color3.fromRGB(60, 55, 20)
unlockBtn.Text = "Unlock Permanently   R$ " .. selectedPrice
unlockBtn.TextColor3 = WHITE
unlockBtn.TextScaled = true
unlockBtn.Font = Enum.Font.GothamBold
unlockBtn.Parent = shop
local ubCorner = Instance.new("UICorner")
ubCorner.CornerRadius = UDim.new(0, 4)
ubCorner.Parent = unlockBtn

local giftBtn = Instance.new("TextButton")
giftBtn.Size = UDim2.new(0, 120, 0, 40)
giftBtn.Position = UDim2.new(0, 224, 1, -50)
giftBtn.BackgroundColor3 = Color3.fromRGB(60, 55, 20)
giftBtn.Text = "🎁 Gift"
giftBtn.TextColor3 = WHITE
giftBtn.TextScaled = true
giftBtn.Font = Enum.Font.GothamBold
giftBtn.Parent = shop
local gbCorner = Instance.new("UICorner")
gbCorner.CornerRadius = UDim.new(0, 4)
gbCorner.Parent = giftBtn

local function refreshButtons()
    unlockBtn.Text = "Unlock Permanently   R$ " .. selectedPrice
end

-- Hook fruit selection to refresh the unlock button price
for _, child in ipairs(grid:GetChildren()) do
    if child:IsA("TextButton") then
        child.MouseButton1Click:Connect(refreshButtons)
    end
end
refreshButtons()

-- ========== FAKE "SEND A GIFT" MODAL ==========
local function openSendGift()
    local modal = Instance.new("Frame")
    modal.Name = "SendAGift"
    modal.Size = UDim2.new(0, 220, 0, 260)
    modal.Position = UDim2.new(0.5, -110, 0.5, -130)
    modal.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    modal.BorderSizePixel = 0
    modal.Parent = screenGui
    local mCorner = Instance.new("UICorner")
    mCorner.CornerRadius = UDim.new(0, 6)
    mCorner.Parent = modal
    local mStroke = Instance.new("UIStroke")
    mStroke.Color = Color3.fromRGB(255, 200, 50)
    mStroke.Thickness = 2
    mStroke.Parent = modal

    local mTitle = Instance.new("TextLabel")
    mTitle.Size = UDim2.new(1, 0, 0, 26)
    mTitle.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    mTitle.Text = "Send a Gift"
    mTitle.TextColor3 = WHITE
    mTitle.TextScaled = true
    mTitle.Font = Enum.Font.GothamBold
    mTitle.Parent = modal

    local tabs = Instance.new("Frame")
    tabs.Size = UDim2.new(1, -16, 0, 20)
    tabs.Position = UDim2.new(0, 8, 0, 30)
    tabs.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tabs.BorderSizePixel = 0
    tabs.Parent = modal

    local serverTab = Instance.new("TextButton")
    serverTab.Size = UDim2.new(0.5, 0, 1, 0)
    serverTab.BackgroundColor3 = Color3.fromRGB(80, 70, 20)
    serverTab.Text = "Server"
    serverTab.TextColor3 = WHITE
    serverTab.TextScaled = true
    serverTab.Font = Enum.Font.GothamBold
    serverTab.Parent = tabs

    local globalTab = Instance.new("TextButton")
    globalTab.Size = UDim2.new(0.5, 0, 1, 0)
    globalTab.Position = UDim2.new(0.5, 0, 0, 0)
    globalTab.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    globalTab.Text = "Global"
    globalTab.TextColor3 = WHITE
    globalTab.TextScaled = true
    globalTab.Font = Enum.Font.GothamBold
    globalTab.Parent = tabs

    local search = Instance.new("TextBox")
    search.Size = UDim2.new(1, -16, 0, 20)
    search.Position = UDim2.new(0, 8, 0, 54)
    search.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    search.PlaceholderText = "Search Player..."
    search.Text = ""
    search.TextColor3 = WHITE
    search.TextScaled = true
    search.Font = Enum.Font.Gotham
    search.Parent = modal

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, -16, 0, 120)
    list.Position = UDim2.new(0, 8, 0, 78)
    list.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = modal
    local listCorner = Instance.new("UICorner")
    listCorner.CornerRadius = UDim.new(0, 4)
    listCorner.Parent = list

    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 2)
    listLayout.Parent = list

    -- Populate with actual players in server (visual only)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local row = Instance.new("TextButton")
            row.Size = UDim2.new(1, 0, 0, 24)
            row.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            row.Text = "  " .. p.DisplayName
            row.TextColor3 = WHITE
            row.TextXAlignment = Enum.TextXAlignment.Left
            row.TextScaled = true
            row.Font = Enum.Font.Gotham
            row.Parent = list
        end
    end

    local payRow = Instance.new("Frame")
    payRow.Size = UDim2.new(1, -16, 0, 28)
    payRow.Position = UDim2.new(0, 8, 1, -70)
    payRow.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    payRow.BorderSizePixel = 0
    payRow.Parent = modal
    local prCorner = Instance.new("UICorner")
    prCorner.CornerRadius = UDim.new(0, 4)
    prCorner.Parent = payRow

    local payLbl = Instance.new("TextLabel")
    payLbl.Size = UDim2.new(1, -10, 1, 0)
    payLbl.Position = UDim2.new(0, 8, 0, 0)
    payLbl.BackgroundTransparency = 1
    payLbl.Text = "R$ " .. selectedPrice
    payLbl.TextColor3 = WHITE
    payLbl.TextXAlignment = Enum.TextXAlignment.Left
    payLbl.TextScaled = true
    payLbl.Font = Enum.Font.GothamBold
    payLbl.Parent = payRow

    local cancelBtn = Instance.new("TextButton")
    cancelBtn.Size = UDim2.new(0, 60, 0, 28)
    cancelBtn.Position = UDim2.new(1, -68, 1, -32)
    cancelBtn.BackgroundColor3 = Color3.fromRGB(180, 160, 40)
    cancelBtn.Text = "Cancel"
    cancelBtn.TextColor3 = BLACK
    cancelBtn.TextScaled = true
    cancelBtn.Font = Enum.Font.GothamBold
    cancelBtn.Parent = modal
    local cbc = Instance.new("UICorner")
    cbc.CornerRadius = UDim.new(0, 4)
    cbc.Parent = cancelBtn

    local confirmBtn = Instance.new("TextButton")
    confirmBtn.Size = UDim2.new(0, 80, 0, 28)
    confirmBtn.Position = UDim2.new(1, -152, 1, -32)
    confirmBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
    confirmBtn.Text = "Gift"
    confirmBtn.TextColor3 = BLACK
    confirmBtn.TextScaled = true
    confirmBtn.Font = Enum.Font.GothamBlack
    confirmBtn.Parent = modal
    local cbc2 = Instance.new("UICorner")
    cbc2.CornerRadius = UDim.new(0, 4)
    cbc2.Parent = confirmBtn

    local footer = Instance.new("TextLabel")
    footer.Size = UDim2.new(1, -16, 0, 18)
    footer.Position = UDim2.new(0, 8, 1, -26)
    footer.BackgroundTransparency = 1
    footer.Text = "Gifting <Permanent " .. selectedFruit .. ">"
    footer.TextColor3 = GREY
    footer.TextScaled = true
    footer.Font = Enum.Font.Gotham
    footer.Parent = modal

    cancelBtn.MouseButton1Click:Connect(function()
        modal:Destroy()
    end)

    confirmBtn.MouseButton1Click:Connect(function()
        if balanceValue >= selectedPrice then
            balanceValue = balanceValue - selectedPrice
            updateBalance()
        end
        modal:Destroy()
    end)
end

giftBtn.MouseButton1Click:Connect(openSendGift)

unlockBtn.MouseButton1Click:Connect(function()
    if balanceValue >= selectedPrice then
        balanceValue = balanceValue - selectedPrice
        updateBalance()
    end
end)

backBtn.MouseButton1Click:Connect(function()
    shop.Visible = false
end)

-- ========== DRAG + TOGGLE ==========
local dragging, dragInput, dragStart, startPos
shop.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = shop.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
shop.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        shop.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        shop.Visible = not shop.Visible
    end
end)