
-- SIXSEVEN_monster v1.2
-- Local Item ESP for your own Roblox experience

local RunService = game:GetService("RunService")

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "SIXSEVEN_ESP"
ESPFolder.Parent = workspace

local ESPEnabled = false
local RareESPEnabled = false
local NamesEnabled = true

local TrackedItems = {}

-- Add your own experience's item names here
local RareItems = {
    ["Lucky Arrow"] = true,
    ["Dio's Diary"] = true,
    ["Pure Rokakaka"] = true
}

local function removeESP(object)
    local data = TrackedItems[object]
    if data then
        data.Highlight:Destroy()
        data.Label:Destroy()
        TrackedItems[object] = nil
    end
end

local function addESP(object)
    if TrackedItems[object] then return end
    if not object:IsA("BasePart") and not object:IsA("Model") then
        return
    end

    local itemName = object.Name
    local isRare = RareItems[itemName] == true

    local highlight = Instance.new("Highlight")
    highlight.Adornee = object
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = isRare
        and Color3.fromRGB(255, 190, 40)
        or Color3.fromRGB(230, 230, 230)
    highlight.OutlineColor = Color3.fromRGB(30, 30, 30)
    highlight.FillTransparency = 0.65
    highlight.Parent = ESPFolder

    local label = Instance.new("BillboardGui")
    label.Adornee = object:IsA("Model")
        and (object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart"))
        or object
    label.Size = UDim2.fromOffset(160, 30)
    label.StudsOffset = Vector3.new(0, 2.5, 0)
    label.AlwaysOnTop = true
    label.Enabled = NamesEnabled
    label.Parent = ESPFolder

    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundTransparency = 1
    text.Text = itemName
    text.TextColor3 = isRare
        and Color3.fromRGB(255, 190, 40)
        or Color3.fromRGB(255, 255, 255)
    text.TextStrokeTransparency = 0
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Parent = label

    TrackedItems[object] = {
        Highlight = highlight,
        Label = label,
        Rare = isRare
    }
end

local function refreshESP()
    for object in pairs(TrackedItems) do
        if not object.Parent then
            removeESP(object)
        end
    end

    if not ESPEnabled then
        for object in pairs(TrackedItems) do
            removeESP(object)
        end
        return
    end

    for _, object in ipairs(workspace:GetDescendants()) do
        if object:IsA("BasePart") or object:IsA("Model") then
            local rare = RareItems[object.Name] == true

            if not rare or RareESPEnabled then
                addESP(object)
            end
        end
    end
end

workspace.DescendantAdded:Connect(function(object)
    if ESPEnabled and (object:IsA("BasePart") or object:IsA("Model")) then
        local rare = RareItems[object.Name] == true
        if not rare or RareESPEnabled then
            addESP(object)
        end
    end
end)

local function setItemESP(enabled)
    ESPEnabled = enabled
    refreshESP()
end

local function setRareESP(enabled)
    RareESPEnabled = enabled
    refreshESP()
end

local function setNames(enabled)
    NamesEnabled = enabled
    for _, data in pairs(TrackedItems) do
        data.Label.Enabled = enabled
    end
end

-- Connect these functions to your GUI toggles:
-- setItemESP(true/false)
-- setRareESP(true/false)
-- setNames(true/false)

print("SIXSEVEN_monster v1.2 Item ESP ready")

