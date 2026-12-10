--==================================================
-- SYSTEM ARIF | COPY AVA ID V3
-- RESPONSIVE MOBILE + PC
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

pcall(function()
    local old = PlayerGui:FindFirstChild("SYSTEM_ARIF_COPY_AVA_ID")
    if old then old:Destroy() end
end)

--==================================================
-- CLIPBOARD
--==================================================

local function CopyText(value)
    value = tostring(value or "")

    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, value)
        if ok then return true end
    end

    if type(toclipboard) == "function" then
        local ok = pcall(toclipboard, value)
        if ok then return true end
    end

    if type(clipboard) == "function" then
        local ok = pcall(clipboard, value)
        if ok then return true end
    end

    return false
end

--==================================================
-- RESPONSIVE SIZE
--==================================================

local Camera = workspace.CurrentCamera
local Viewport = Camera.ViewportSize
local IsMobile = UIS.TouchEnabled

local PANEL_W = math.min(IsMobile and 340 or 410, Viewport.X - 24)
local PANEL_H = math.min(IsMobile and 460 or 530, Viewport.Y - 40)

PANEL_W = math.max(260, PANEL_W)
PANEL_H = math.max(320, PANEL_H)

--==================================================
-- GUI ROOT
--==================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "SYSTEM_ARIF_COPY_AVA_ID"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.DisplayOrder = 50
Gui.Parent = PlayerGui

--==================================================
-- MAIN
--==================================================

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(PANEL_W, PANEL_H)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
Main.BackgroundTransparency = 0.16
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(80, 95, 120)
Stroke.Transparency = 0.25
Stroke.Thickness = 1

--==================================================
-- HEADER
--==================================================

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 36)
Header.BackgroundColor3 = Color3.fromRGB(30, 34, 45)
Header.BackgroundTransparency = 0.1
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -85, 1, 0)
Title.Position = UDim2.fromOffset(10, 0)
Title.BackgroundTransparency = 1
Title.Text = "SYSTEM ARIF | COPY AVA ID"
Title.TextColor3 = Color3.fromRGB(240, 245, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local MinButton = Instance.new("TextButton")
MinButton.Size = UDim2.fromOffset(28, 25)
MinButton.Position = UDim2.new(1, -34, 0, 5)
MinButton.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
MinButton.BackgroundTransparency = 0.1
MinButton.Text = "—"
MinButton.TextColor3 = Color3.new(1, 1, 1)
MinButton.Font = Enum.Font.GothamBold
MinButton.TextSize = 15
MinButton.BorderSizePixel = 0
MinButton.Parent = Header

Instance.new("UICorner", MinButton).CornerRadius = UDim.new(0, 5)

--==================================================
-- DRAG WITH SCREEN BOUNDS
--==================================================

local dragging = false
local dragStart
local startPosition
local dragInput

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        local camera = workspace.CurrentCamera
        if not camera then return end

        local size = camera.ViewportSize
        local x = startPosition.X.Offset + delta.X
        local y = startPosition.Y.Offset + delta.Y
        local halfW = Main.AbsoluteSize.X / 2
        local halfH = Main.AbsoluteSize.Y / 2

        x = math.clamp(x, halfW, size.X - halfW)
        y = math.clamp(y, halfH, size.Y - halfH)

        Main.Position = UDim2.fromOffset(x, y)
    end
end)

--==================================================
-- MINIMIZE / RESTORE
--==================================================

local Restore = Instance.new("TextButton")
Restore.Size = UDim2.fromOffset(125, 32)
Restore.Position = UDim2.new(0, 12, 0.5, 0)
Restore.BackgroundColor3 = Color3.fromRGB(30, 34, 45)
Restore.BackgroundTransparency = 0.12
Restore.Text = "OPEN AVA ID"
Restore.TextColor3 = Color3.new(1, 1, 1)
Restore.Font = Enum.Font.GothamBold
Restore.TextSize = 11
Restore.BorderSizePixel = 0
Restore.Visible = false
Restore.Parent = Gui

Instance.new("UICorner", Restore).CornerRadius = UDim.new(0, 7)

MinButton.MouseButton1Click:Connect(function()
    Main.Visible = false
    Restore.Visible = true
end)

Restore.MouseButton1Click:Connect(function()
    Main.Visible = true
    Restore.Visible = false
end)

--==================================================
-- UI HELPERS
--==================================================

local function CreateLabel(parent, text, size, position)
    local obj = Instance.new("TextLabel")
    obj.Size = size
    obj.Position = position
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = Color3.fromRGB(220, 225, 240)
    obj.TextSize = 10
    obj.Font = Enum.Font.Gotham
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = parent
    return obj
end

local function CreateButton(parent, text, size, position, color)
    local obj = Instance.new("TextButton")
    obj.Size = size
    obj.Position = position
    obj.BackgroundColor3 = color
    obj.BackgroundTransparency = 0.08
    obj.Text = text
    obj.TextColor3 = Color3.new(1, 1, 1)
    obj.TextSize = 10
    obj.Font = Enum.Font.GothamBold
    obj.BorderSizePixel = 0
    obj.Parent = parent
    Instance.new("UICorner", obj).CornerRadius = UDim.new(0, 5)
    return obj
end

--==================================================
-- SEARCH + REFRESH
--==================================================

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(1, -112, 0, 30)
Search.Position = UDim2.fromOffset(8, 44)
Search.BackgroundColor3 = Color3.fromRGB(35, 39, 50)
Search.BackgroundTransparency = 0.08
Search.BorderSizePixel = 0
Search.PlaceholderText = "Search player..."
Search.PlaceholderColor3 = Color3.fromRGB(145, 150, 165)
Search.Text = ""
Search.TextColor3 = Color3.new(1, 1, 1)
Search.TextSize = 10
Search.Font = Enum.Font.Gotham
Search.ClearTextOnFocus = false
Search.Parent = Main

Instance.new("UICorner", Search).CornerRadius = UDim.new(0, 5)

local Refresh = CreateButton(
    Main,
    "↻ REFRESH",
    UDim2.fromOffset(94, 30),
    UDim2.new(1, -102, 0, 44),
    Color3.fromRGB(55, 85, 135)
)

--==================================================
-- PLAYER LIST
--==================================================

local PlayerList = Instance.new("ScrollingFrame")
PlayerList.Size = UDim2.new(1, -16, 0, math.floor(PANEL_H * 0.22))
PlayerList.Position = UDim2.fromOffset(8, 80)
PlayerList.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
PlayerList.BackgroundTransparency = 0.1
PlayerList.BorderSizePixel = 0
PlayerList.ScrollBarThickness = 4
PlayerList.ScrollBarImageColor3 = Color3.fromRGB(100, 115, 145)
PlayerList.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerList.Parent = Main

Instance.new("UICorner", PlayerList).CornerRadius = UDim.new(0, 5)

local PlayerLayout = Instance.new("UIListLayout")
PlayerLayout.Padding = UDim.new(0, 3)
PlayerLayout.SortOrder = Enum.SortOrder.LayoutOrder
PlayerLayout.Parent = PlayerList

local PlayerPadding = Instance.new("UIPadding")
PlayerPadding.PaddingTop = UDim.new(0, 4)
PlayerPadding.PaddingBottom = UDim.new(0, 4)
PlayerPadding.PaddingLeft = UDim.new(0, 4)
PlayerPadding.PaddingRight = UDim.new(0, 4)
PlayerPadding.Parent = PlayerList

PlayerLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    PlayerList.CanvasSize = UDim2.new(0, 0, 0, PlayerLayout.AbsoluteContentSize.Y + 8)
end)

--==================================================
-- SELECTED PLAYER + COPY ALL
--==================================================

local SelectedLabel = CreateLabel(
    Main,
    "SELECTED: NONE",
    UDim2.new(1, -16, 0, 20),
    UDim2.fromOffset(8, 80 + math.floor(PANEL_H * 0.22) + 5)
)

SelectedLabel.Font = Enum.Font.GothamBold
SelectedLabel.TextTruncate = Enum.TextTruncate.AtEnd

local CopyAll = CreateButton(
    Main,
    "COPY ALL ID",
    UDim2.new(1, -16, 0, 28),
    UDim2.fromOffset(8, 80 + math.floor(PANEL_H * 0.22) + 27),
    Color3.fromRGB(35, 125, 85)
)

local Status = CreateLabel(
    Main,
    "Pilih player untuk membaca avatar.",
    UDim2.new(1, -16, 0, 18),
    UDim2.fromOffset(8, 80 + math.floor(PANEL_H * 0.22) + 59)
)

Status.TextColor3 = Color3.fromRGB(160, 175, 195)
Status.TextTruncate = Enum.TextTruncate.AtEnd

--==================================================
-- OUTPUT
--==================================================

local outputY = 80 + math.floor(PANEL_H * 0.22) + 80

local Output = Instance.new("ScrollingFrame")
Output.Size = UDim2.new(1, -16, 1, -(outputY + 8))
Output.Position = UDim2.fromOffset(8, outputY)
Output.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
Output.BackgroundTransparency = 0.1
Output.BorderSizePixel = 0
Output.ScrollBarThickness = 4
Output.ScrollBarImageColor3 = Color3.fromRGB(100, 115, 145)
Output.CanvasSize = UDim2.new(0, 0, 0, 0)
Output.Parent = Main

Instance.new("UICorner", Output).CornerRadius = UDim.new(0, 5)

local OutputLayout = Instance.new("UIListLayout")
OutputLayout.Padding = UDim.new(0, 4)
OutputLayout.SortOrder = Enum.SortOrder.LayoutOrder
OutputLayout.Parent = Output

local OutputPadding = Instance.new("UIPadding")
OutputPadding.PaddingTop = UDim.new(0, 5)
OutputPadding.PaddingBottom = UDim.new(0, 5)
OutputPadding.PaddingLeft = UDim.new(0, 5)
OutputPadding.PaddingRight = UDim.new(0, 5)
OutputPadding.Parent = Output

OutputLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Output.CanvasSize = UDim2.new(0, 0, 0, OutputLayout.AbsoluteContentSize.Y + 10)
end)

--==================================================
-- DATA
--==================================================

local selectedPlayer = nil
local currentLines = {}
local refreshing = false

local function ClearOutput()
    for _, child in ipairs(Output:GetChildren()) do
        if child:IsA("GuiObject")
        and child ~= OutputLayout
        and child ~= OutputPadding then
            child:Destroy()
        end
    end
    currentLines = {}
end

local function AddSection(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 22)
    label.BackgroundColor3 = Color3.fromRGB(40, 48, 65)
    label.BorderSizePixel = 0
    label.Text = "  " .. name
    label.TextColor3 = Color3.fromRGB(125, 190, 255)
    label.TextSize = 10
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Output
    Instance.new("UICorner", label).CornerRadius = UDim.new(0, 4)
end

local function AddIDRow(name, value)
    value = tonumber(value) or 0
    if value == 0 then return end

    local id = tostring(value)
    table.insert(currentLines, name .. " : " .. id)

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 31)
    row.BackgroundColor3 = Color3.fromRGB(36, 40, 51)
    row.BackgroundTransparency = 0.05
    row.BorderSizePixel = 0
    row.Parent = Output

    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local nameLabel = CreateLabel(row, name, UDim2.new(0.42, -5, 1, 0), UDim2.fromOffset(7, 0))
    nameLabel.TextSize = 9
    nameLabel.TextTruncate = Enum.TextTruncate.AtEnd

    local idLabel = CreateLabel(row, id, UDim2.new(0.35, 0, 1, 0), UDim2.new(0.42, 0, 0, 0))
    idLabel.TextSize = 9
    idLabel.TextColor3 = Color3.fromRGB(130, 205, 160)
    idLabel.TextTruncate = Enum.TextTruncate.AtEnd

    local copy = CreateButton(row, "COPY", UDim2.fromOffset(43, 23), UDim2.new(1, -48, 0.5, -11), Color3.fromRGB(55, 75, 115))

    copy.MouseButton1Click:Connect(function()
        if CopyText(id) then
            Status.Text = "Copied: " .. id
        else
            Status.Text = "Clipboard tidak tersedia."
        end
    end)
end

--==================================================
-- READ AVATAR
--==================================================

local function DisplayPlayer(player)
    if not player then return end

    selectedPlayer = player
    SelectedLabel.Text = "SELECTED: @" .. player.Name .. (player == LocalPlayer and " [YOU]" or "")
    Status.Text = "Mengambil data avatar..."
    ClearOutput()

    local character = player.Character
    if not character then
        Status.Text = "Karakter belum tersedia."
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        Status.Text = "Humanoid tidak ditemukan."
        return
    end

    local ok, description = pcall(function()
        return humanoid:GetAppliedDescription()
    end)

    if not ok or not description then
        Status.Text = "Gagal membaca avatar."
        return
    end

    AddSection("PLAYER INFORMATION")
    AddIDRow("User ID", player.UserId)

    AddSection("BODY PARTS")
    AddIDRow("Head", description.Head)
    AddIDRow("Torso", description.Torso)
    AddIDRow("Left Arm", description.LeftArm)
    AddIDRow("Right Arm", description.RightArm)
    AddIDRow("Left Leg", description.LeftLeg)
    AddIDRow("Right Leg", description.RightLeg)

    AddSection("CLASSIC CLOTHING")
    AddIDRow("Shirt", description.Shirt)
    AddIDRow("Pants", description.Pants)
    AddIDRow("T-Shirt", description.GraphicTShirt)

    AddSection("ACCESSORIES")

    local accessoryOK, accessories = pcall(function()
        return description:GetAccessories(true)
    end)

    if accessoryOK and accessories then
        for index, accessory in ipairs(accessories) do
            if accessory.AssetId and accessory.AssetId ~= 0 then
                local name = "Accessory " .. index
                if accessory.IsLayered then
                    name = name .. " [Layered]"
                end
                AddIDRow(name, accessory.AssetId)
            end
        end
    end

    Status.Text = "Avatar berhasil dibaca: @" .. player.Name
end

--==================================================
-- PLAYER BUTTON
--==================================================

local function CreatePlayerButton(player, order)
    local isMe = player == LocalPlayer

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -2, 0, 27)
    button.BackgroundColor3 = isMe and Color3.fromRGB(40, 75, 65) or Color3.fromRGB(38, 43, 56)
    button.BackgroundTransparency = 0.05
    button.BorderSizePixel = 0
    button.Text = isMe and "[YOU] @" .. player.Name or "@" .. player.Name
    button.TextColor3 = isMe and Color3.fromRGB(130, 235, 175) or Color3.fromRGB(225, 230, 245)
    button.TextSize = 10
    button.Font = Enum.Font.GothamBold
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.LayoutOrder = order
    button.Parent = PlayerList

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 8)
    padding.Parent = button

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 4)

    button.MouseButton1Click:Connect(function()
        DisplayPlayer(player)
    end)
end

--==================================================
-- REFRESH
--==================================================

local function RefreshAll()
    if refreshing then return end
    refreshing = true

    Refresh.Text = "LOADING..."

    for _, child in ipairs(PlayerList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local query = string.lower(Search.Text or "")
    local list = Players:GetPlayers()

    table.sort(list, function(a, b)
        if a == LocalPlayer then return true end
        if b == LocalPlayer then return false end
        return string.lower(a.Name) < string.lower(b.Name)
    end)

    local order = 0

    for _, player in ipairs(list) do
        local username = string.lower(player.Name)
        local displayName = string.lower(player.DisplayName)

        if query == ""
        or string.find(username, query, 1, true)
        or string.find(displayName, query, 1, true) then
            order += 1
            CreatePlayerButton(player, order)
        end
    end

    if selectedPlayer and selectedPlayer.Parent == Players then
        DisplayPlayer(selectedPlayer)
    else
        selectedPlayer = LocalPlayer
        DisplayPlayer(LocalPlayer)
    end

    Refresh.Text = "↻ REFRESH"
    refreshing = false
end

--==================================================
-- COPY ALL
--==================================================

CopyAll.MouseButton1Click:Connect(function()
    if not selectedPlayer or #currentLines == 0 then
        Status.Text = "Tidak ada data untuk disalin."
        return
    end

    local header = "PLAYER: @" .. selectedPlayer.Name ..
        "\nUSER ID: " .. selectedPlayer.UserId .. "\n\n"

    local allText = header .. table.concat(currentLines, "\n")

    if CopyText(allText) then
        Status.Text = "Semua ID berhasil disalin."
    else
        Status.Text = "Clipboard tidak tersedia."
    end
end)

--==================================================
-- EVENTS
--==================================================

Refresh.MouseButton1Click:Connect(RefreshAll)

Search:GetPropertyChangedSignal("Text"):Connect(function()
    RefreshAll()
end)

Players.PlayerAdded:Connect(function()
    RefreshAll()
end)

Players.PlayerRemoving:Connect(function(player)
    if selectedPlayer == player then
        selectedPlayer = LocalPlayer
    end
    RefreshAll()
end)

--==================================================
-- VIEWPORT CHANGE
--==================================================

if Camera then
    Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        local size = Camera.ViewportSize
        local maxW = UIS.TouchEnabled and 340 or 410
        local maxH = UIS.TouchEnabled and 460 or 530

        local newW = math.max(260, math.min(maxW, size.X - 24))
        local newH = math.max(320, math.min(maxH, size.Y - 40))

        Main.Size = UDim2.fromOffset(newW, newH)

        local halfW = newW / 2
        local halfH = newH / 2

        local x = math.clamp(Main.Position.X.Offset, halfW, size.X - halfW)
        local y = math.clamp(Main.Position.Y.Offset, halfH, size.Y - halfH)

        Main.Position = UDim2.fromOffset(x, y)
    end)
end

--==================================================
-- START
--==================================================

selectedPlayer = LocalPlayer
RefreshAll()

print("[SYSTEM ARIF] COPY AVA ID V3 LOADED")
