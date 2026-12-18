
-- SIXSEVEN_monster v1.1
-- Local GUI foundation
-- White / Grey design

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Cleanup previous version
local old = playerGui:FindFirstChild("SIXSEVEN_monster")
if old then
    old:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SIXSEVEN_monster"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(570, 370)
Main.Position = UDim2.new(0.5, -285, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(242, 242, 242)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = Main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(190, 190, 190)
stroke.Thickness = 1
stroke.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Color3.fromRGB(225, 225, 225)
Header.BorderSizePixel = 0
Header.Parent = Main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.fromOffset(16, 0)
Title.BackgroundTransparency = 1
Title.Text = "SIXSEVEN_monster  v1.1"
Title.TextColor3 = Color3.fromRGB(20, 20, 20)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35, 30)
Minimize.Position = UDim2.new(1, -80, 0, 9)
Minimize.Text = "—"
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 20
Minimize.BackgroundColor3 = Color3.fromRGB(205, 205, 205)
Minimize.TextColor3 = Color3.new(0, 0, 0)
Minimize.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 30)
Close.Position = UDim2.new(1, -40, 0, 9)
Close.Text = "X"
Close.Font = Enum.Font.GothamBold
Close.TextSize = 15
Close.BackgroundColor3 = Color3.fromRGB(205, 205, 205)
Close.TextColor3 = Color3.new(0, 0, 0)
Close.Parent = Header

-- Dragging
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local minimized = false
Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Main.Size = minimized
        and UDim2.fromOffset(570, 48)
        or UDim2.fromOffset(570, 370)
end)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 135, 1, -58)
Sidebar.Position = UDim2.fromOffset(8, 53)
Sidebar.BackgroundColor3 = Color3.fromRGB(232, 232, 232)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 9)
sideCorner.Parent = Sidebar

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 7)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 12)
sidePadding.Parent = Sidebar

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -160, 1, -65)
Content.Position = UDim2.fromOffset(153, 57)
Content.BackgroundTransparency = 1
Content.Parent = Main

local states = {}
local pages = {}
local currentPage

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(
            0, layout.AbsoluteContentSize.Y + 12
        )
    end)

    pages[name] = page
    return page
end

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    currentPage = name
end

local function createButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 39)
    button.BackgroundColor3 = Color3.fromRGB(225, 225, 225)
    button.TextColor3 = Color3.fromRGB(25, 25, 25)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 13
    button.Text = text
    button.AutoButtonColor = true
    button.Parent = Sidebar

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local function createToggle(page, name, defaultValue, callback)
    states[name] = defaultValue or false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    button.TextColor3 = Color3.fromRGB(20, 20, 20)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 13
    button.Parent = page

    local function refresh()
        button.Text = name .. (states[name] and "     [ON]" or "     [OFF]")
        button.BackgroundColor3 = states[name]
            and Color3.fromRGB(205, 220, 205)
            or Color3.fromRGB(230, 230, 230)
    end

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        refresh()
        if callback then
            callback(states[name])
        end
    end)

    refresh()
    return button
end

local function createLabel(page, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -8, 0, 28)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(75, 75, 75)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
end

-- Pages
local Farm = createPage("FARM")
local Teleport = createPage("TELEPORT")
local ESP = createPage("ESP")
local Sell = createPage("AUTO SELL")
local Settings = createPage("SETTINGS")

-- FARM
createLabel(Farm, "FARM OPTIONS")
createToggle(Farm, "Auto Farm")
createToggle(Farm, "Auto Collect")
createToggle(Farm, "Auto Teleport To Items")

-- TELEPORT
createLabel(Teleport, "TELEPORT OPTIONS")
createToggle(Teleport, "Teleport To Items")
createToggle(Teleport, "Teleport To Merchant")
createToggle(Teleport, "Auto Return")

-- ESP
createLabel(ESP, "ESP OPTIONS")
createToggle(ESP, "Item ESP")
createToggle(ESP, "Rare Item ESP")
createToggle(ESP, "Show Item Names")

-- AUTO SELL
createLabel(Sell, "SELL OPTIONS")
createToggle(Sell, "Auto Sell")
createToggle(Sell, "Sell All Except Lucky Arrow")
createToggle(Sell, "Auto Return After Sell")

createLabel(Sell, "Lucky Arrow protection: ALWAYS ON")

-- SETTINGS
createLabel(Settings, "GUI SETTINGS")
createToggle(Settings, "Notifications", true)
createToggle(Settings, "Compact Mode", false, function(enabled)
    Main.Size = enabled
        and UDim2.fromOffset(500, 330)
        or UDim2.fromOffset(570, 370)
end)

createToggle(Settings, "Show GUI Border", true, function(enabled)
    stroke.Enabled = enabled
end)

-- Sidebar navigation
createButton("FARM", function() showPage("FARM") end)
createButton("TELEPORT", function() showPage("TELEPORT") end)
createButton("ESP", function() showPage("ESP") end)
createButton("AUTO SELL", function() showPage("AUTO SELL") end)
createButton("SETTINGS", function() showPage("SETTINGS") end)

showPage("FARM")

print("SIXSEVEN_monster v1.1 loaded")
