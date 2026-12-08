--[[
    RISER CHAT v8.4 — sc4 (Tab Settings + About)
    Load via main.lua
]]
local Env = _G.RiserEnv
if not Env then return end

local MainFrame = Env.MainFrame
local CurrentThemeColor = Env.CurrentThemeColor
local SecondaryBG = Env.SecondaryBG
local DarkBG = Env.DarkBG
local TEXT_MUTED = Env.TEXT_MUTED
local Players = Env.Players
local LocalPlayer = Env.LocalPlayer
local request_func = Env.request_func
local TweenService = Env.TweenService
local HttpService = Env.HttpService

local DEV_USERNAME = Env.DEV_USERNAME
local DEV_USERID = Env.DEV_USERID

-- ============================================
-- SETTINGS TAB FRAME
-- ============================================
local SettingsContentFrame = Instance.new("Frame", MainFrame)
SettingsContentFrame.Size = UDim2.new(1, 0, 1, -45)
SettingsContentFrame.Position = UDim2.new(0, 0, 0, 45)
SettingsContentFrame.BackgroundTransparency = 1
SettingsContentFrame.Visible = false

local SettingsScroll = Instance.new("ScrollingFrame")
SettingsScroll.Size = UDim2.new(1, -10, 1, -5)
SettingsScroll.Position = UDim2.new(0, 5, 0, 0)
SettingsScroll.BackgroundTransparency = 1
SettingsScroll.CanvasSize = UDim2.new(0, 0, 0, 430)
SettingsScroll.ScrollBarThickness = 3
SettingsScroll.Parent = SettingsContentFrame

local SetTitle = Instance.new("TextLabel")
SetTitle.Size = UDim2.new(1, -30, 0, 25)
SetTitle.Position = UDim2.new(0, 30, 0, 12)
SetTitle.BackgroundTransparency = 1
SetTitle.Text = "PENGATURAN"
SetTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
SetTitle.Font = Enum.Font.GothamBold
SetTitle.TextSize = 12
SetTitle.TextXAlignment = Enum.TextXAlignment.Left
SetTitle.Parent = SettingsScroll

local ChatIdentityLbl = Instance.new("TextLabel")
ChatIdentityLbl.Size = UDim2.new(1, -60, 0, 18)
ChatIdentityLbl.Position = UDim2.new(0, 30, 0, 42)
ChatIdentityLbl.BackgroundTransparency = 1
ChatIdentityLbl.Text = "Chat sebagai: " .. Env.ChatAsName
ChatIdentityLbl.TextColor3 = Color3.fromRGB(200, 200, 240)
ChatIdentityLbl.Font = Enum.Font.Gotham
ChatIdentityLbl.TextSize = 11
ChatIdentityLbl.TextXAlignment = Enum.TextXAlignment.Left
ChatIdentityLbl.Parent = SettingsScroll
Env.ChatIdentityLblRef.lbl = ChatIdentityLbl

-- ============================================
-- CHAT IDENTITY SELECTOR
-- ============================================
local DropdownBtn = Instance.new("TextButton")
DropdownBtn.Size = UDim2.new(1, -60, 0, 30)
DropdownBtn.Position = UDim2.new(0, 30, 0, 64)
DropdownBtn.BackgroundColor3 = SecondaryBG
DropdownBtn.Text = "  " .. Env.ChatAsName .. "  ▼"
DropdownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DropdownBtn.Font = Enum.Font.GothamBold
DropdownBtn.TextSize = 11
DropdownBtn.TextXAlignment = Enum.TextXAlignment.Left
DropdownBtn.ZIndex = 10
DropdownBtn.Parent = SettingsScroll
Env.DropdownBtnRef.btn = DropdownBtn

local DBCorner = Instance.new("UICorner")
DBCorner.CornerRadius = UDim.new(0, 8)
DBCorner.Parent = DropdownBtn

local DBStroke = Instance.new("UIStroke")
DBStroke.Thickness = 1.5
DBStroke.Color = CurrentThemeColor
DBStroke.Parent = DropdownBtn

local DropdownList = Instance.new("ScrollingFrame")
DropdownList.Size = UDim2.new(1, -60, 0, 90)
DropdownList.Position = UDim2.new(0, 30, 0, 98)
DropdownList.BackgroundColor3 = SecondaryBG
DropdownList.BorderSizePixel = 0
DropdownList.Visible = false
DropdownList.ZIndex = 30
DropdownList.CanvasSize = UDim2.new(0, 0, 0, 0)
DropdownList.ScrollBarThickness = 3
DropdownList.Parent = SettingsScroll

local DLCorner = Instance.new("UICorner")
DLCorner.CornerRadius = UDim.new(0, 8)
DLCorner.Parent = DropdownList

local DLStroke = Instance.new("UIStroke")
DLStroke.Thickness = 1.5
DLStroke.Color = CurrentThemeColor
DLStroke.Parent = DropdownList

local DLList = Instance.new("UIListLayout")
DLList.SortOrder = Enum.SortOrder.LayoutOrder
DLList.Padding = UDim.new(0, 2)
DLList.Parent = DropdownList

local function refreshPlayerRegistry()
    local Reg = {}
    table.insert(Reg, { Name = LocalPlayer.DisplayName or LocalPlayer.Name, Id = LocalPlayer.UserId })
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            table.insert(Reg, { Name = plr.DisplayName or plr.Name, Id = plr.UserId })
        end
    end
    return Reg
end

local function selectChatAs(name, id)
    Env.ChatAsName = name
    Env.ChatAvatarId = id or LocalPlayer.UserId
    DropdownBtn.Text = "  " .. Env.ChatAsName .. "  ▼"
    ChatIdentityLbl.Text = "Chat sebagai: " .. Env.ChatAsName
    DropdownList.Visible = false
end

local function rebuildDropdown()
    for _, child in ipairs(DropdownList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local Reg = refreshPlayerRegistry()
    local selectedStillPresent = false
    for _, entry in ipairs(Reg) do
        if entry.Id == Env.ChatAvatarId then selectedStillPresent = true break end
    end
    if not selectedStillPresent then
        selectChatAs(LocalPlayer.DisplayName or LocalPlayer.Name, LocalPlayer.UserId)
    end
    for _, entry in ipairs(Reg) do
        local Item = Instance.new("TextButton")
        Item.Size = UDim2.new(1, 0, 0, 26)
        Item.BackgroundColor3 = SecondaryBG
        Item.BackgroundTransparency = 1
        Item.Text = "  " .. entry.Name
        Item.TextColor3 = Color3.fromRGB(255, 255, 255)
        Item.Font = Enum.Font.Gotham
        Item.TextSize = 11
        Item.TextXAlignment = Enum.TextXAlignment.Left
        Item.ZIndex = 31
        Item.Parent = DropdownList
        Item.Activated:Connect(function()
            selectChatAs(entry.Name, entry.Id)
        end)
    end
    task.defer(function()
        if DropdownList and DropdownList.Parent then
            DropdownList.CanvasSize = UDim2.new(0, 0, 0, DLList.AbsoluteContentSize.Y + 8)
        end
    end)
end

rebuildDropdown()

DropdownBtn.Activated:Connect(function()
    DropdownList.Visible = not DropdownList.Visible
    if DropdownList.Visible then rebuildDropdown() end
end)

Players.PlayerAdded:Connect(function()
    task.wait(0.4)
    if DropdownList and DropdownList.Parent then rebuildDropdown() end
end)

Players.PlayerRemoving:Connect(function()
    task.wait(0.3)
    if DropdownList and DropdownList.Parent then rebuildDropdown() end
end)

-- ============================================
-- RGB TOGGLE
-- ============================================
local RGBToggleBtn = Instance.new("TextButton")
RGBToggleBtn.Size = UDim2.new(1, -60, 0, 32)
RGBToggleBtn.Position = UDim2.new(0, 30, 0, 205)
RGBToggleBtn.BackgroundColor3 = Env.RGB_ACTIVE and Color3.fromRGB(20, 45, 35) or Color3.fromRGB(45, 20, 35)
RGBToggleBtn.Text = "  RGB NAMA & BIO: " .. (Env.RGB_ACTIVE and "ON" or "OFF")
RGBToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RGBToggleBtn.Font = Enum.Font.GothamBold
RGBToggleBtn.TextSize = 11
RGBToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
RGBToggleBtn.Parent = SettingsScroll
Env.RGBToggleBtnRef.btn = RGBToggleBtn

local RGBCorner = Instance.new("UICorner")
RGBCorner.CornerRadius = UDim.new(0, 8)
RGBCorner.Parent = RGBToggleBtn

local RGBStroke = Instance.new("UIStroke")
RGBStroke.Thickness = 1.5
RGBStroke.Color = Env.RGB_ACTIVE and CurrentThemeColor or Color3.fromRGB(80, 80, 220)
RGBStroke.Parent = RGBToggleBtn

RGBToggleBtn.Activated:Connect(function()
    if Env.RGB_ACTIVE then
        Env.stopRGBLoop()
        RGBToggleBtn.Text = "  RGB NAMA & BIO: OFF"
        RGBToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 20, 35)
        RGBStroke.Color = Color3.fromRGB(80, 80, 220)
    else
        Env.startRGBLoop()
        RGBToggleBtn.Text = "  RGB NAMA & BIO: ON"
        RGBToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 45, 35)
        RGBStroke.Color = CurrentThemeColor
    end
end)

local RPNameInfo = Instance.new("TextLabel")
RPNameInfo.Size = UDim2.new(1, -60, 0, 18)
RPNameInfo.Position = UDim2.new(0, 30, 0, 248)
RPNameInfo.BackgroundTransparency = 1
RPNameInfo.Text = "RP Name otomatis di-set saat script jalan."
RPNameInfo.TextColor3 = Color3.fromRGB(150, 150, 200)
RPNameInfo.Font = Enum.Font.Gotham
RPNameInfo.TextSize = 10
RPNameInfo.TextXAlignment = Enum.TextXAlignment.Left
RPNameInfo.Parent = SettingsScroll

-- ============================================
-- ESP SECTION
-- ============================================
local ESPDivider = Instance.new("Frame")
ESPDivider.Size = UDim2.new(1, -60, 0, 1)
ESPDivider.Position = UDim2.new(0, 30, 0, 275)
ESPDivider.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
ESPDivider.BorderSizePixel = 0
ESPDivider.Parent = SettingsScroll

local ESPTitle = Instance.new("TextLabel")
ESPTitle.Size = UDim2.new(1, -60, 0, 20)
ESPTitle.Position = UDim2.new(0, 30, 0, 288)
ESPTitle.BackgroundTransparency = 1
ESPTitle.Text = "ESP PLAYER (UNLIMITED)"
ESPTitle.TextColor3 = CurrentThemeColor
ESPTitle.Font = Enum.Font.GothamBold
ESPTitle.TextSize = 11
ESPTitle.TextXAlignment = Enum.TextXAlignment.Left
ESPTitle.Parent = SettingsScroll

local ESPToggleBtn = Instance.new("TextButton")
ESPToggleBtn.Size = UDim2.new(1, -60, 0, 32)
ESPToggleBtn.Position = UDim2.new(0, 30, 0, 315)
ESPToggleBtn.BackgroundColor3 = Env.ESP_ACTIVE and Color3.fromRGB(20, 45, 35) or Color3.fromRGB(45, 20, 35)
ESPToggleBtn.Text = "  ESP: " .. (Env.ESP_ACTIVE and "ON" or "OFF")
ESPToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPToggleBtn.Font = Enum.Font.GothamBold
ESPToggleBtn.TextSize = 11
ESPToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
ESPToggleBtn.Parent = SettingsScroll
Env.ESPToggleBtnRef.btn = ESPToggleBtn

local ESPToggleCorner = Instance.new("UICorner")
ESPToggleCorner.CornerRadius = UDim.new(0, 8)
ESPToggleCorner.Parent = ESPToggleBtn

local ESPToggleStroke = Instance.new("UIStroke")
ESPToggleStroke.Thickness = 1.5
ESPToggleStroke.Color = Env.ESP_ACTIVE and CurrentThemeColor or Color3.fromRGB(80, 80, 220)
ESPToggleStroke.Parent = ESPToggleBtn

ESPToggleBtn.Activated:Connect(function()
    Env.ESP_ACTIVE = not Env.ESP_ACTIVE
    ESPToggleBtn.Text = "  ESP: " .. (Env.ESP_ACTIVE and "ON" or "OFF")
    ESPToggleBtn.BackgroundColor3 = Env.ESP_ACTIVE and Color3.fromRGB(20, 45, 35) or Color3.fromRGB(45, 20, 35)
    ESPToggleStroke.Color = Env.ESP_ACTIVE and CurrentThemeColor or Color3.fromRGB(80, 80, 220)
    Env.refreshAllEsp()
end)

-- Username toggle
local UsernameToggleBtn = Instance.new("TextButton")
UsernameToggleBtn.Size = UDim2.new(1, -60, 0, 32)
UsernameToggleBtn.Position = UDim2.new(0, 30, 0, 354)
UsernameToggleBtn.BackgroundColor3 = Env.SHOW_USERNAME and Color3.fromRGB(20, 45, 35) or Color3.fromRGB(45, 20, 35)
UsernameToggleBtn.Text = "  Username: " .. (Env.SHOW_USERNAME and "ON" or "OFF")
UsernameToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
UsernameToggleBtn.Font = Enum.Font.GothamBold
UsernameToggleBtn.TextSize = 11
UsernameToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
UsernameToggleBtn.Parent = SettingsScroll
Env.UsernameToggleBtnRef.btn = UsernameToggleBtn

local UsernameCorner = Instance.new("UICorner")
UsernameCorner.CornerRadius = UDim.new(0, 8)
UsernameCorner.Parent = UsernameToggleBtn

local UsernameStroke = Instance.new("UIStroke")
UsernameStroke.Thickness = 1.5
UsernameStroke.Color = Env.SHOW_USERNAME and CurrentThemeColor or Color3.fromRGB(80, 80, 220)
UsernameStroke.Parent = UsernameToggleBtn

UsernameToggleBtn.Activated:Connect(function()
    Env.SHOW_USERNAME = not Env.SHOW_USERNAME
    UsernameToggleBtn.Text = "  Username: " .. (Env.SHOW_USERNAME and "ON" or "OFF")
    UsernameToggleBtn.BackgroundColor3 = Env.SHOW_USERNAME and Color3.fromRGB(20, 45, 35) or Color3.fromRGB(45, 20, 35)
    UsernameStroke.Color = Env.SHOW_USERNAME and CurrentThemeColor or Color3.fromRGB(80, 80, 220)
    for plr, bb in pairs(Env.ESP_TAGS) do
        if bb and bb.Parent then
            local f = bb:FindFirstChildOfClass("Frame")
            if f then
                local lbl = f:FindFirstChild("EspLabel")
                if lbl then lbl.Text = Env.buildEspText(plr) end
            end
        end
    end
end)

-- Player counter
local CountLabel = Instance.new("TextLabel")
CountLabel.Name = "EspCountLabel"
CountLabel.Size = UDim2.new(1, -60, 0, 16)
CountLabel.Position = UDim2.new(0, 30, 0, 394)
CountLabel.BackgroundTransparency = 1
CountLabel.Text = "Tracked: 0 player"
CountLabel.TextColor3 = TEXT_MUTED
CountLabel.Font = Enum.Font.Gotham
CountLabel.TextSize = 10
CountLabel.TextXAlignment = Enum.TextXAlignment.Left
CountLabel.Parent = SettingsScroll
Env.CountLabelRef.lbl = CountLabel

task.spawn(function()
    while SettingsScroll.Parent do
        local n = 0
        for _ in pairs(Env.ESP_TAGS) do n = n + 1 end
        CountLabel.Text = "Tracked: " .. n .. " player (unlimited)"
        task.wait(1)
    end
end)

-- ============================================
-- ABOUT TAB FRAME
-- ============================================
local AboutContentFrame = Instance.new("Frame", MainFrame)
AboutContentFrame.Size = UDim2.new(1, 0, 1, -45)
AboutContentFrame.Position = UDim2.new(0, 0, 0, 45)
AboutContentFrame.BackgroundTransparency = 1
AboutContentFrame.Visible = false

local AboutScroll = Instance.new("ScrollingFrame")
AboutScroll.Size = UDim2.new(1, -10, 1, -5)
AboutScroll.Position = UDim2.new(0, 5, 0, 0)
AboutScroll.BackgroundTransparency = 1
AboutScroll.CanvasSize = UDim2.new(0, 0, 0, 600)
AboutScroll.ScrollBarThickness = 3
AboutScroll.Parent = AboutContentFrame

local AboutBox = Instance.new("Frame")
AboutBox.Size = UDim2.new(1, -60, 0, 150)
AboutBox.Position = UDim2.new(0, 30, 0, 10)
AboutBox.BackgroundColor3 = SecondaryBG
AboutBox.BorderSizePixel = 0
AboutBox.Parent = AboutScroll

local AB_Corner = Instance.new("UICorner")
AB_Corner.CornerRadius = UDim.new(0, 12)
AB_Corner.Parent = AboutBox

local AB_Stroke = Instance.new("UIStroke")
AB_Stroke.Thickness = 2
AB_Stroke.Color = CurrentThemeColor
AB_Stroke.Parent = AboutBox

local DevTitle = Instance.new("TextLabel")
DevTitle.Size = UDim2.new(1, -20, 0, 18)
DevTitle.Position = UDim2.new(0, 15, 0, 8)
DevTitle.BackgroundTransparency = 1
DevTitle.Text = "DEVELOPER"
DevTitle.TextColor3 = Color3.fromRGB(150, 150, 160)
DevTitle.Font = Enum.Font.GothamBold
DevTitle.TextSize = 10
DevTitle.TextXAlignment = Enum.TextXAlignment.Left
DevTitle.Parent = AboutBox

local DevName = Instance.new("TextLabel")
DevName.Size = UDim2.new(1, -20, 0, 30)
DevName.Position = UDim2.new(0, 15, 0, 26)
DevName.BackgroundTransparency = 1
DevName.Text = DEV_USERNAME
DevName.TextColor3 = CurrentThemeColor
DevName.Font = Enum.Font.GothamBlack
DevName.TextSize = 22
DevName.TextXAlignment = Enum.TextXAlignment.Left
DevName.Parent = AboutBox

local DevForClara = Instance.new("TextLabel")
DevForClara.Size = UDim2.new(1, -20, 0, 16)
DevForClara.Position = UDim2.new(0, 15, 0, 58)
DevForClara.BackgroundTransparency = 1
DevForClara.Text = "Developed for Clara <3"
DevForClara.TextColor3 = Color3.fromRGB(255, 180, 220)
DevForClara.Font = Enum.Font.GothamMedium
DevForClara.TextSize = 11
DevForClara.TextXAlignment = Enum.TextXAlignment.Left
DevForClara.Parent = AboutBox

local FollowBtn = Instance.new("TextButton")
FollowBtn.Size = UDim2.new(0, 150, 0, 28)
FollowBtn.Position = UDim2.new(0, 15, 0, 80)
FollowBtn.BackgroundColor3 = CurrentThemeColor
FollowBtn.Text = "IKUTI (Follow)"
FollowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FollowBtn.Font = Enum.Font.GothamBold
FollowBtn.TextSize = 11
FollowBtn.Parent = AboutBox

local FB_Corner = Instance.new("UICorner")
FB_Corner.CornerRadius = UDim.new(0, 8)
FB_Corner.Parent = FollowBtn

local FollowStatus = Instance.new("TextLabel")
FollowStatus.Size = UDim2.new(1, -20, 0, 16)
FollowStatus.Position = UDim2.new(0, 15, 0, 113)
FollowStatus.BackgroundTransparency = 1
FollowStatus.Text = ""
FollowStatus.TextColor3 = Color3.fromRGB(180, 220, 180)
FollowStatus.Font = Enum.Font.Gotham
FollowStatus.TextSize = 10
FollowStatus.TextXAlignment = Enum.TextXAlignment.Left
FollowStatus.Parent = AboutBox

FollowBtn.Activated:Connect(function()
    FollowBtn.Text = "..."
    FollowStatus.Text = ""
    task.spawn(function()
        local ok, err = pcall(function()
            if not request_func then error("Executor tidak support HTTP") end
            local res = request_func({
                Url = "https://friends.roblox.com/v1/users/" .. tostring(DEV_USERID) .. "/follow",
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" },
                Body = "{}",
            })
            if not res then error("No response") end
            if res.StatusCode == 200 or res.StatusCode == 204 then return true
            else error("HTTP " .. tostring(res.StatusCode)) end
        end)
        if ok then
            FollowBtn.Text = "Diikuti!"
            FollowBtn.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
            FollowStatus.Text = "Berhasil follow " .. DEV_USERNAME
            FollowStatus.TextColor3 = Color3.fromRGB(180, 220, 180)
            task.delay(3, function()
                if FollowBtn and FollowBtn.Parent then
                    FollowBtn.Text = "IKUTI (Follow)"
                    FollowBtn.BackgroundColor3 = CurrentThemeColor
                end
            end)
        else
            FollowBtn.Text = "Gagal"
            FollowBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 40)
            FollowStatus.Text = "Error: " .. tostring(err)
            FollowStatus.TextColor3 = Color3.fromRGB(255, 120, 120)
            task.delay(3, function()
                if FollowBtn and FollowBtn.Parent then
                    FollowBtn.Text = "IKUTI (Follow)"
                    FollowBtn.BackgroundColor3 = CurrentThemeColor
                end
            end)
        end
    end)
end)

local TutorialBox = Instance.new("Frame")
TutorialBox.Size = UDim2.new(1, -60, 0, 250)
TutorialBox.Position = UDim2.new(0, 30, 0, 170)
TutorialBox.BackgroundColor3 = SecondaryBG
TutorialBox.BorderSizePixel = 0
TutorialBox.Parent = AboutScroll

local TB_Corner = Instance.new("UICorner")
TB_Corner.CornerRadius = UDim.new(0, 12)
TB_Corner.Parent = TutorialBox

local TB_Stroke = Instance.new("UIStroke")
TB_Stroke.Thickness = 2
TB_Stroke.Color = Color3.fromRGB(100, 200, 255)
TB_Stroke.Parent = TutorialBox

local TutorialTitle = Instance.new("TextLabel")
TutorialTitle.Size = UDim2.new(1, -20, 0, 22)
TutorialTitle.Position = UDim2.new(0, 15, 0, 10)
TutorialTitle.BackgroundTransparency = 1
TutorialTitle.Text = "CARA PAKAI"
TutorialTitle.TextColor3 = Color3.fromRGB(100, 200, 255)
TutorialTitle.Font = Enum.Font.GothamBold
TutorialTitle.TextSize = 12
TutorialTitle.TextXAlignment = Enum.TextXAlignment.Left
TutorialTitle.Parent = TutorialBox

local TutorialText = Instance.new("TextLabel")
TutorialText.Size = UDim2.new(1, -20, 0, 210)
TutorialText.Position = UDim2.new(0, 15, 0, 36)
TutorialText.BackgroundTransparency = 1
TutorialText.Text = "CHAT\n"
    .. "• Ketik pesan di kolom bawah, tekan ↑ untuk kirim.\n"
    .. "• Klik pesan orang -> tombol Balas / Copy muncul di bawahnya.\n"
    .. "• Balas = isi otomatis nama + 10 huruf chat.\n"
    .. "• Copy = salin isi chat (tanpa nama).\n"
    .. "• Klik pesan lagi untuk sembunyikan tombol.\n"
    .. "• Folder = pilih stiker.\n\n"
    .. "ESP PLAYER\n"
    .. "• ESP = tampilkan nama di atas kepala semua player.\n"
    .. "• Username = tampilkan @username atau tidak.\n"
    .. "• Jarak unlimited (kelihatan dari jauh).\n\n"
    .. "Penggunaan Tab SERVERS\n"
    .. "• Klik REFRESH, tunggu timer loading selesai.\n"
    .. "• Klik salah satu server -> klik JOIN SEKARANG.\n"
    .. "• Jika tidak bisa join, server Private atau Penuh.\n"
TutorialText.TextColor3 = Color3.fromRGB(230, 230, 240)
TutorialText.Font = Enum.Font.Gotham
TutorialText.TextSize = 10
TutorialText.TextWrapped = true
TutorialText.TextXAlignment = Enum.TextXAlignment.Left
TutorialText.TextYAlignment = Enum.TextYAlignment.Top
TutorialText.Parent = TutorialBox

task.delay(0.2, function()
    AboutScroll.CanvasSize = UDim2.new(0, 0, 0, 450)
end)

Env.SettingsContentFrame = SettingsContentFrame
Env.AboutContentFrame = AboutContentFrame
Env.rebuildDropdown = rebuildDropdown
