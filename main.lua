

-- SIXSEVEN_monster v1.3
-- Complete GUI + Local ESP
-- For your own Roblox experience / test map

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CLEANUP
local old = playerGui:FindFirstChild("SIXSEVEN_monster")
if old then old:Destroy() end

local oldESP = workspace:FindFirstChild("SIXSEVEN_ESP")
if oldESP then oldESP:Destroy() end

-- SETTINGS
local State = {
    ["Auto Farm"] = false,
    ["Auto Collect"] = false,
    ["Auto Teleport To Items"] = false,
    ["Teleport To Items"] = false,
    ["Teleport To Merchant"] = false,
    ["Auto Return"] = false,
    ["Item ESP"] = false,
    ["Rare Item ESP"] = false,
    ["Show Item Names"] = true,
    ["Auto Sell"] = false,
    ["Sell All Except Lucky Arrow"] = true,
    ["Auto Return After Sell"] = false,
    ["Notifications"] = true,
    ["Compact Mode"] = false,
    ["Show GUI Border"] = true
}

local RareItems = {
    ["Lucky Arrow"] = true,
    ["Dio's Diary"] = true,
    ["Pure Rokakaka"] = true
}

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "SIXSEVEN_monster"
GUI.ResetOnSpawn = false
GUI.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(570, 370)
Main.Position = UDim2.new(0.5, -285, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(242,242,242)
Main.BorderSizePixel = 0
Main.Parent = GUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,12)
MainCorner.Parent = Main

local Border = Instance.new("UIStroke")
Border.Color = Color3.fromRGB(180,180,180)
Border.Thickness = 1
Border.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundColor3 = Color3.fromRGB(225,225,225)
Header.BorderSizePixel = 0
Header.Parent = Main

local HC = Instance.new("UICorner")
HC.CornerRadius = UDim.new(0,12)
HC.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-100,1,0)
Title.Position = UDim2.fromOffset(15,0)
Title.BackgroundTransparency = 1
Title.Text = "SIXSEVEN_monster  v1.3"
Title.TextColor3 = Color3.fromRGB(20,20,20)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local function headerButton(text,x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(32,29)
    b.Position = UDim2.new(1,x,0,9)
    b.BackgroundColor3 = Color3.fromRGB(205,205,205)
    b.TextColor3 = Color3.new(0,0,0)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.Parent = Header
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)
    return b
end

local Minimize = headerButton("—",-75)
local Close = headerButton("X",-38)

-- DRAG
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
        local delta = input.Position-dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset+delta.Y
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
        and UDim2.fromOffset(570,48)
        or UDim2.fromOffset(570,370)
end)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,135,1,-58)
Sidebar.Position = UDim2.fromOffset(8,53)
Sidebar.BackgroundColor3 = Color3.fromRGB(232,232,232)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner",Sidebar).CornerRadius = UDim.new(0,9)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0,7)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0,12)
SidePadding.Parent = Sidebar

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-160,1,-65)
Content.Position = UDim2.fromOffset(153,57)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}
local ToggleButtons = {}

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.Visible = false
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,9)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(
            0,layout.AbsoluteContentSize.Y+12
        )
    end)

    Pages[name] = page
    return page
end

local function showPage(name)
    for pageName,page in pairs(Pages) do
        page.Visible = pageName == name
    end
end

local function createLabel(page,text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-8,0,30)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(65,65,65)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
end

local function createToggle(page,name,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-8,0,42)
    button.BackgroundColor3 = Color3.fromRGB(230,230,230)
    button.TextColor3 = Color3.fromRGB(20,20,20)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 13
    button.Parent = page

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    local function refresh()
        button.Text = name .. (State[name] and "     [ON]" or "     [OFF]")
        button.BackgroundColor3 = State[name]
            and Color3.fromRGB(205,220,205)
            or Color3.fromRGB(230,230,230)
    end

    button.MouseButton1Click:Connect(function()
        State[name] = not State[name]
        refresh()
        if callback then callback(State[name]) end
    end)

    ToggleButtons[name] = refresh
    refresh()
end

local function createNav(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-12,0,39)
    button.BackgroundColor3 = Color3.fromRGB(215,215,215)
    button.TextColor3 = Color3.fromRGB(25,25,25)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Text = name
    button.Parent = Sidebar
    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

-- PAGES
local Farm = createPage("FARM")
local Teleport = createPage("TELEPORT")
local ESP = createPage("ESP")
local Sell = createPage("AUTO SELL")
local Settings = createPage("SETTINGS")

-- FARM
createLabel(Farm,"FARM OPTIONS")
createToggle(Farm,"Auto Farm")
createToggle(Farm,"Auto Collect")
createToggle(Farm,"Auto Teleport To Items")

-- TELEPORT
createLabel(Teleport,"TELEPORT OPTIONS")
createToggle(Teleport,"Teleport To Items")
createToggle(Teleport,"Teleport To Merchant")
createToggle(Teleport,"Auto Return")

-- ESP
createLabel(ESP,"ESP OPTIONS")
createToggle(ESP,"Item ESP")
createToggle(ESP,"Rare Item ESP")
createToggle(ESP,"Show Item Names")

-- AUTO SELL
createLabel(Sell,"SELL OPTIONS")
createToggle(Sell,"Auto Sell")
createToggle(Sell,"Sell All Except Lucky Arrow")
createToggle(Sell,"Auto Return After Sell")
createLabel(Sell,"Lucky Arrow protection: ALWAYS ON")

-- SETTINGS
createLabel(Settings,"GUI SETTINGS")
createToggle(Settings,"Notifications")
createToggle(Settings,"Compact Mode",function(enabled)
    Main.Size = enabled
        and UDim2.fromOffset(500,330)
        or UDim2.fromOffset(570,370)
end)

createToggle(Settings,"Show GUI Border",function(enabled)
    Border.Enabled = enabled
end)

createNav("FARM")
createNav("TELEPORT")
createNav("ESP")
createNav("AUTO SELL")
createNav("SETTINGS")

showPage("FARM")

-- LOCAL ESP FOR YOUR OWN TEST MAP
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "SIXSEVEN_ESP"
ESPFolder.Parent = workspace

local Tracked = {}

local function removeESP(object)
    local data = Tracked[object]
    if data then
        data.Highlight:Destroy()
        data.Label:Destroy()
        Tracked[object] = nil
    end
end

local function isTestItem(object)
    return object:GetAttribute("IsTestItem") == true
end

local function addESP(object)
    if Tracked[object] or not isTestItem(object) then
        return
    end

    local part = object:IsA("Model")
        and (object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart"))
        or object

    if not part or not part:IsA("BasePart") then
        return
    end

    local rare = RareItems[object.Name] == true

    if rare and not State["Rare Item ESP"] then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Adornee = object
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = rare
        and Color3.fromRGB(255,190,40)
        or Color3.fromRGB(230,230,230)
    highlight.OutlineColor = Color3.fromRGB(25,25,25)
    highlight.FillTransparency = 0.65
    highlight.Parent = ESPFolder

    local label = Instance.new("BillboardGui")
    label.Adornee = part
    label.Size = UDim2.fromOffset(160,30)
    label.StudsOffset = Vector3.new(0,2.5,0)
    label.AlwaysOnTop = true
    label.Enabled = State["Show Item Names"]
    label.Parent = ESPFolder

    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1,1)
    text.BackgroundTransparency = 1
    text.Text = object.Name
    text.TextColor3 = rare
        and Color3.fromRGB(255,190,40)
        or Color3.new(1,1,1)
    text.TextStrokeTransparency = 0
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Parent = label

    Tracked[object] = {
        Highlight = highlight,
        Label = label
    }
end

local function clearESP()
    for object in pairs(Tracked) do
        removeESP(object)
    end
end

local function refreshESP()
    clearESP()

    if not State["Item ESP"] then
        return
    end

    for _,object in ipairs(workspace:GetDescendants()) do
        if object:IsA("BasePart") or object:IsA("Model") then
            addESP(object)
        end
    end
end

workspace.DescendantAdded:Connect(function(object)
    if State["Item ESP"] then
        task.defer(function()
            if object.Parent then
                addESP(object)
            end
        end)
    end
end)

workspace.DescendantRemoving:Connect(function(object)
    removeESP(object)
end)

-- CONNECT ESP TO GUI
local oldRefresh = ToggleButtons["Item ESP"]
ToggleButtons["Item ESP"] = function()
    oldRefresh()
    refreshESP()
end

local oldRare = ToggleButtons["Rare Item ESP"]
ToggleButtons["Rare Item ESP"] = function()
    oldRare()
    refreshESP()
end

local oldNames = ToggleButtons["Show Item Names"]
ToggleButtons["Show Item Names"] = function()
    oldNames()
    for _,data in pairs(Tracked) do
        data.Label.Enabled = State["Show Item Names"]
    end
end

-- Replace toggle callbacks with ESP-aware handlers
for name,refresh in pairs(ToggleButtons) do
    local button
    for _,page in pairs(Pages) do
        for _,child in ipairs(page:GetChildren()) do
            if child:IsA("TextButton") and child.Text:find(name,1,true) then
                button = child
                break
            end
        end
        if button then break end
    end

    if button and (
        name == "Item ESP"
        or name == "Rare Item ESP"
        or name == "Show Item Names"
    ) then
        button.MouseButton1Click:Connect(function()
            refresh()
        end)
    end
end

print("SIXSEVEN_monster v1.3 loaded")
