--[[
    RISER CHAT v8.4 — sc3 (Tab Servers)
    Load via main.lua
]]
local Env = _G.RiserEnv
if not Env then return end

local MainFrame = Env.MainFrame
local CurrentThemeColor = Env.CurrentThemeColor
local SecondaryBG = Env.SecondaryBG
local DarkBG = Env.DarkBG
local request_func = Env.request_func
local HttpService = Env.HttpService
local TweenService = Env.TweenService
local LocalPlayer = Env.LocalPlayer
local TeleportService = Env.TeleportService
local formatTimestamp = Env.formatTimestamp
local stripTags = Env.stripTags
local isImageText = Env.isImageText

local VERCEL_API = Env.VERCEL_API
local SERVER_COOLDOWN = Env.SERVER_COOLDOWN
local SERVER_TIMEOUT_SECONDS = Env.SERVER_TIMEOUT_SECONDS

-- ============================================
-- SERVERS TAB FRAME
-- ============================================
local ServersContentFrame = Instance.new("Frame", MainFrame)
ServersContentFrame.Size = UDim2.new(1, 0, 1, -45)
ServersContentFrame.Position = UDim2.new(0, 0, 0, 45)
ServersContentFrame.BackgroundTransparency = 1
ServersContentFrame.Visible = false

local SrvHeader = Instance.new("TextLabel")
SrvHeader.Size = UDim2.new(1, -160, 0, 22)
SrvHeader.Position = UDim2.new(0, 15, 0, 8)
SrvHeader.BackgroundTransparency = 1
SrvHeader.Text = "ACTIVE SERVERS — klik REFRESH untuk load"
SrvHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
SrvHeader.Font = Enum.Font.GothamBold
SrvHeader.TextSize = 11
SrvHeader.TextXAlignment = Enum.TextXAlignment.Left
SrvHeader.Parent = ServersContentFrame

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Size = UDim2.new(0, 130, 0, 22)
RefreshBtn.Position = UDim2.new(1, -145, 0, 8)
RefreshBtn.BackgroundColor3 = SecondaryBG
RefreshBtn.Text = "REFRESH"
RefreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.TextSize = 10
RefreshBtn.Parent = ServersContentFrame

local RfCorner = Instance.new("UICorner")
RfCorner.CornerRadius = UDim.new(0, 6)
RfCorner.Parent = RefreshBtn

local RfStroke = Instance.new("UIStroke")
RfStroke.Thickness = 1
RfStroke.Color = CurrentThemeColor
RfStroke.Transparency = 0.4
RfStroke.Parent = RefreshBtn

local SrvScroller = Instance.new("ScrollingFrame")
SrvScroller.Size = UDim2.new(1, -30, 1, -75)
SrvScroller.Position = UDim2.new(0, 15, 0, 38)
SrvScroller.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
SrvScroller.BorderSizePixel = 0
SrvScroller.CanvasSize = UDim2.new(0, 0, 0, 0)
SrvScroller.ScrollBarThickness = 3
SrvScroller.Parent = ServersContentFrame

local SrvScrollerCorner = Instance.new("UICorner")
SrvScrollerCorner.CornerRadius = UDim.new(0, 8)
SrvScrollerCorner.Parent = SrvScroller

local SrvStroke = Instance.new("UIStroke")
SrvStroke.Thickness = 1.5
SrvStroke.Color = CurrentThemeColor
SrvStroke.Parent = SrvScroller

local SrvLayout = Instance.new("UIListLayout")
SrvLayout.SortOrder = Enum.SortOrder.LayoutOrder
SrvLayout.Padding = UDim.new(0, 4)
SrvLayout.Parent = SrvScroller

local SrvPadding = Instance.new("UIPadding")
SrvPadding.PaddingTop = UDim.new(0, 6)
SrvPadding.PaddingBottom = UDim.new(0, 6)
SrvPadding.PaddingLeft = UDim.new(0, 6)
SrvPadding.PaddingRight = UDim.new(0, 6)
SrvPadding.Parent = SrvScroller

local SrvStatus = Instance.new("TextLabel")
SrvStatus.Size = UDim2.new(1, -30, 0, 16)
SrvStatus.Position = UDim2.new(0, 15, 1, -20)
SrvStatus.BackgroundTransparency = 1
SrvStatus.Text = "Klik REFRESH untuk load daftar server"
SrvStatus.TextColor3 = Color3.fromRGB(150, 150, 160)
SrvStatus.Font = Enum.Font.Gotham
SrvStatus.TextSize = 10
SrvStatus.TextXAlignment = Enum.TextXAlignment.Left
SrvStatus.Parent = ServersContentFrame

-- ============================================
-- CONFIRM DIALOG
-- ============================================
local ConfirmOverlay = Instance.new("Frame")
ConfirmOverlay.Size = UDim2.new(1, 0, 1, 0)
ConfirmOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ConfirmOverlay.BackgroundTransparency = 0.5
ConfirmOverlay.BorderSizePixel = 0
ConfirmOverlay.Visible = false
ConfirmOverlay.ZIndex = 200
ConfirmOverlay.Parent = MainFrame

local ConfirmBox = Instance.new("Frame")
ConfirmBox.Size = UDim2.new(0, 340, 0, 160)
ConfirmBox.Position = UDim2.new(0.5, -170, 0.5, -80)
ConfirmBox.BackgroundColor3 = DarkBG
ConfirmBox.BorderSizePixel = 0
ConfirmBox.ZIndex = 201
ConfirmBox.Parent = ConfirmOverlay

local CB_Corner = Instance.new("UICorner")
CB_Corner.CornerRadius = UDim.new(0, 12)
CB_Corner.Parent = ConfirmBox

local CB_Stroke = Instance.new("UIStroke")
CB_Stroke.Thickness = 2
CB_Stroke.Color = CurrentThemeColor
CB_Stroke.Parent = ConfirmBox

local CB_Title = Instance.new("TextLabel")
CB_Title.Size = UDim2.new(1, -30, 0, 22)
CB_Title.Position = UDim2.new(0, 15, 0, 15)
CB_Title.BackgroundTransparency = 1
CB_Title.Text = "KONFIRMASI JOIN SERVER"
CB_Title.TextColor3 = Color3.fromRGB(255, 255, 255)
CB_Title.Font = Enum.Font.GothamBold
CB_Title.TextSize = 13
CB_Title.TextXAlignment = Enum.TextXAlignment.Left
CB_Title.ZIndex = 202
CB_Title.Parent = ConfirmBox

local CB_JobId = Instance.new("TextLabel")
CB_JobId.Size = UDim2.new(1, -30, 0, 16)
CB_JobId.Position = UDim2.new(0, 15, 0, 40)
CB_JobId.BackgroundTransparency = 1
CB_JobId.Text = "Job ID: ..."
CB_JobId.TextColor3 = CurrentThemeColor
CB_JobId.Font = Enum.Font.Code
CB_JobId.TextSize = 10
CB_JobId.TextXAlignment = Enum.TextXAlignment.Left
CB_JobId.ZIndex = 202
CB_JobId.Parent = ConfirmBox

local CB_Info = Instance.new("TextLabel")
CB_Info.Size = UDim2.new(1, -30, 0, 16)
CB_Info.Position = UDim2.new(0, 15, 0, 58)
CB_Info.BackgroundTransparency = 1
CB_Info.Text = ""
CB_Info.TextColor3 = Color3.fromRGB(200, 200, 210)
CB_Info.Font = Enum.Font.Gotham
CB_Info.TextSize = 10
CB_Info.TextWrapped = true
CB_Info.TextXAlignment = Enum.TextXAlignment.Left
CB_Info.ZIndex = 202
CB_Info.Parent = ConfirmBox

local CB_OnlineList = Instance.new("TextLabel")
CB_OnlineList.Size = UDim2.new(1, -30, 0, 16)
CB_OnlineList.Position = UDim2.new(0, 15, 0, 76)
CB_OnlineList.BackgroundTransparency = 1
CB_OnlineList.Text = ""
CB_OnlineList.TextColor3 = Color3.fromRGB(140, 180, 220)
CB_OnlineList.Font = Enum.Font.Gotham
CB_OnlineList.TextSize = 9
CB_OnlineList.TextWrapped = true
CB_OnlineList.TextXAlignment = Enum.TextXAlignment.Left
CB_OnlineList.ZIndex = 202
CB_OnlineList.Parent = ConfirmBox

local CB_AddFriend = Instance.new("TextButton")
CB_AddFriend.Size = UDim2.new(0, 140, 0, 28)
CB_AddFriend.Position = UDim2.new(0, 15, 1, -78)
CB_AddFriend.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
CB_AddFriend.Text = "+ ADD FRIEND"
CB_AddFriend.TextColor3 = Color3.fromRGB(255, 255, 255)
CB_AddFriend.Font = Enum.Font.GothamBold
CB_AddFriend.TextSize = 10
CB_AddFriend.ZIndex = 202
CB_AddFriend.Parent = ConfirmBox
CB_AddFriend.Visible = false

local CBF_Corner = Instance.new("UICorner")
CBF_Corner.CornerRadius = UDim.new(0, 6)
CBF_Corner.Parent = CB_AddFriend

local CBF_Stroke = Instance.new("UIStroke")
CBF_Stroke.Thickness = 1
CBF_Stroke.Color = Color3.fromRGB(100, 220, 140)
CBF_Stroke.Parent = CB_AddFriend

local CB_Yes = Instance.new("TextButton")
CB_Yes.Size = UDim2.new(0, 140, 0, 32)
CB_Yes.Position = UDim2.new(0, 15, 1, -47)
CB_Yes.BackgroundColor3 = CurrentThemeColor
CB_Yes.Text = "JOIN SEKARANG"
CB_Yes.TextColor3 = Color3.fromRGB(255, 255, 255)
CB_Yes.Font = Enum.Font.GothamBold
CB_Yes.TextSize = 11
CB_Yes.ZIndex = 202
CB_Yes.Parent = ConfirmBox

local CBY_Corner = Instance.new("UICorner")
CBY_Corner.CornerRadius = UDim.new(0, 8)
CBY_Corner.Parent = CB_Yes

local CB_No = Instance.new("TextButton")
CB_No.Size = UDim2.new(0, 140, 0, 32)
CB_No.Position = UDim2.new(1, -155, 1, -47)
CB_No.BackgroundColor3 = SecondaryBG
CB_No.Text = "BATAL"
CB_No.TextColor3 = Color3.fromRGB(255, 255, 255)
CB_No.Font = Enum.Font.GothamBold
CB_No.TextSize = 11
CB_No.ZIndex = 202
CB_No.Parent = ConfirmBox

local CBN_Corner = Instance.new("UICorner")
CBN_Corner.CornerRadius = UDim.new(0, 8)
CBN_Corner.Parent = CB_No

local CBN_Stroke = Instance.new("UIStroke")
CBN_Stroke.Thickness = 1
CBN_Stroke.Color = Color3.fromRGB(80, 80, 90)
CBN_Stroke.Parent = CB_No

local pendingJoinJobId = nil
local pendingAddFriendIds = {}

local function showConfirmDialog(jobId, infoText, onlineNames, onlineIds)
    pendingJoinJobId = jobId
    pendingAddFriendIds = onlineIds or {}
    CB_JobId.Text = "Job ID: " .. string.sub(jobId, 1, 20) .. "..."
    CB_Info.Text = infoText or ""
    local namesStr = table.concat(onlineNames or {}, ", ")
    if #namesStr > 60 then namesStr = string.sub(namesStr, 1, 57) .. "..." end
    if namesStr == "" then namesStr = "(tidak ada user Riser di server ini)" end
    CB_OnlineList.Text = "User: " .. namesStr
    CB_AddFriend.Visible = (#pendingAddFriendIds > 0)
    ConfirmBox.Size = UDim2.new(0, 300, 0, 170)
    ConfirmBox.Position = UDim2.new(0.5, -150, 0.5, -85)
    CB_Yes.Position = UDim2.new(0, 15, 1, -47)
    CB_No.Position = UDim2.new(1, -155, 1, -47)
    CB_AddFriend.Position = UDim2.new(0, 15, 1, -85)
    ConfirmOverlay.Visible = true
    ConfirmOverlay.BackgroundTransparency = 1
    TweenService:Create(ConfirmOverlay, TweenInfo.new(0.2), { BackgroundTransparency = 0.5 }):Play()
    TweenService:Create(ConfirmBox, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 340, 0, 200),
        Position = UDim2.new(0.5, -170, 0.5, -100)
    }):Play()
    task.delay(0.26, function()
        CB_Yes.Position = UDim2.new(0, 15, 1, -47)
        CB_No.Position = UDim2.new(1, -155, 1, -47)
        if CB_AddFriend.Visible then CB_AddFriend.Position = UDim2.new(0, 15, 1, -85) end
    end)
end

local function hideConfirmDialog()
    TweenService:Create(ConfirmOverlay, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
    TweenService:Create(ConfirmBox, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 300, 0, 170),
        Position = UDim2.new(0.5, -150, 0.5, -85)
    }):Play()
    task.delay(0.22, function()
        ConfirmOverlay.Visible = false
        pendingJoinJobId = nil
        pendingAddFriendIds = {}
        CB_AddFriend.Visible = false
    end)
end

CB_No.Activated:Connect(hideConfirmDialog)

CB_Yes.Activated:Connect(function()
    local jid = pendingJoinJobId
    hideConfirmDialog()
    if not jid then return end
    SrvStatus.Text = "Teleport ke " .. string.sub(jid, 1, 8) .. "..."
    SrvStatus.TextColor3 = CurrentThemeColor
    task.spawn(function()
        local ok, err = pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, jid, LocalPlayer)
        end)
        if not ok then
            SrvStatus.Text = "Teleport gagal: " .. tostring(err)
            SrvStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end)
end)

CB_AddFriend.Activated:Connect(function()
    local ids = pendingAddFriendIds
    if #ids == 0 then return end
    CB_AddFriend.Text = "..."
    CB_AddFriend.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    task.spawn(function()
        local successCount = 0
        for _, id in ipairs(ids) do
            local ok = pcall(function()
                local res = request_func({
                    Url = "https://friends.roblox.com/v1/users/" .. tostring(id) .. "/follow",
                    Method = "POST",
                    Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" },
                    Body = "{}",
                })
                if res and (res.StatusCode == 200 or res.StatusCode == 204) then
                    successCount = successCount + 1
                end
            end)
        end
        if successCount > 0 then
            CB_AddFriend.Text = "Terkirim (" .. successCount .. ")"
            CB_AddFriend.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
        else
            CB_AddFriend.Text = "Gagal"
            CB_AddFriend.BackgroundColor3 = Color3.fromRGB(160, 40, 40)
        end
        task.delay(2, function()
            if CB_AddFriend and CB_AddFriend.Parent then
                CB_AddFriend.Text = "+ ADD FRIEND"
                CB_AddFriend.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
            end
        end)
    end)
end)

-- ============================================
-- SERVER ITEM
-- ============================================
local function createServerItem(server, index)
    local rawJobId = server.server
    if not rawJobId then return end
    local jobId = string.gsub(rawJobId, "^SecretChat_", "")

    local onlineCount = server.online_count or 0
    local onlineNames = server.online_names or {}
    local onlineIds = server.online_ids or {}
    local lastSender = server.last_sender or "?"
    local lastChat = server.last_chat or ""
    local lastTs = server.last_ts or 0
    local age = os.time() - math.floor(lastTs)
    local isStale = age > SERVER_TIMEOUT_SECONDS

    local Item = Instance.new("TextButton")
    Item.Size = UDim2.new(1, 0, 0, 58)
    Item.BackgroundColor3 = isStale and Color3.fromRGB(35, 25, 25) or Color3.fromRGB(28, 28, 36)
    Item.Text = ""
    Item.AutoButtonColor = false
    Item.LayoutOrder = index
    Item.Parent = SrvScroller

    local Ic = Instance.new("UICorner")
    Ic.CornerRadius = UDim.new(0, 6)
    Ic.Parent = Item

    local IStroke = Instance.new("UIStroke")
    IStroke.Thickness = 1
    IStroke.Color = isStale and Color3.fromRGB(100, 50, 50) or CurrentThemeColor
    IStroke.Transparency = 0.4
    IStroke.Parent = Item

    local JobLbl = Instance.new("TextLabel")
    JobLbl.Size = UDim2.new(1, -100, 0, 16)
    JobLbl.Position = UDim2.new(0, 8, 0, 4)
    JobLbl.BackgroundTransparency = 1
    JobLbl.Text = string.sub(jobId, 1, 22) .. "..."
    JobLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    JobLbl.Font = Enum.Font.Code
    JobLbl.TextSize = 11
    JobLbl.TextXAlignment = Enum.TextXAlignment.Left
    JobLbl.Parent = Item

    local OnlineLbl = Instance.new("TextLabel")
    OnlineLbl.Size = UDim2.new(0, 90, 0, 16)
    OnlineLbl.Position = UDim2.new(1, -98, 0, 4)
    OnlineLbl.BackgroundTransparency = 1
    OnlineLbl.Text = onlineCount .. " online"
    OnlineLbl.TextColor3 = onlineCount > 0 and Color3.fromRGB(180, 220, 180) or Color3.fromRGB(150, 150, 160)
    OnlineLbl.Font = Enum.Font.GothamBold
    OnlineLbl.TextSize = 10
    OnlineLbl.TextXAlignment = Enum.TextXAlignment.Right
    OnlineLbl.Parent = Item

    local PreviewLbl = Instance.new("TextLabel")
    PreviewLbl.Size = UDim2.new(1, -16, 0, 14)
    PreviewLbl.Position = UDim2.new(0, 8, 0, 22)
    PreviewLbl.BackgroundTransparency = 1
    local previewText
    if isImageText(lastChat) then previewText = lastSender .. ": [Sticker]"
    else previewText = lastSender .. ": " .. stripTags(lastChat) end
    if #previewText > 60 then previewText = string.sub(previewText, 1, 57) .. "..." end
    PreviewLbl.Text = previewText
    PreviewLbl.TextColor3 = Color3.fromRGB(200, 200, 210)
    PreviewLbl.Font = Enum.Font.Gotham
    PreviewLbl.TextSize = 10
    PreviewLbl.TextXAlignment = Enum.TextXAlignment.Left
    PreviewLbl.Parent = Item

    local NamesLbl = Instance.new("TextLabel")
    NamesLbl.Size = UDim2.new(1, -90, 0, 14)
    NamesLbl.Position = UDim2.new(0, 8, 0, 38)
    NamesLbl.BackgroundTransparency = 1
    local namesStr = table.concat(onlineNames, ", ")
    if #namesStr > 40 then namesStr = string.sub(namesStr, 1, 37) .. "..." end
    NamesLbl.Text = namesStr ~= "" and ("User: " .. namesStr) or "User: (kosong)"
    NamesLbl.TextColor3 = Color3.fromRGB(140, 180, 220)
    NamesLbl.Font = Enum.Font.Gotham
    NamesLbl.TextSize = 9
    NamesLbl.TextXAlignment = Enum.TextXAlignment.Left
    NamesLbl.Parent = Item

    local TimeLbl = Instance.new("TextLabel")
    TimeLbl.Size = UDim2.new(0, 80, 0, 14)
    TimeLbl.Position = UDim2.new(1, -88, 0, 38)
    TimeLbl.BackgroundTransparency = 1
    TimeLbl.Text = formatTimestamp(lastTs) .. (isStale and " !" or "")
    TimeLbl.TextColor3 = isStale and Color3.fromRGB(255, 120, 120) or Color3.fromRGB(150, 150, 160)
    TimeLbl.Font = Enum.Font.Gotham
    TimeLbl.TextSize = 9
    TimeLbl.TextXAlignment = Enum.TextXAlignment.Right
    TimeLbl.Parent = Item

    Item.Activated:Connect(function()
        local info = onlineCount .. " online - last " .. formatTimestamp(lastTs)
        if isStale then info = info .. "\n(!) Server dekat timeout (>5 menit)" end
        showConfirmDialog(jobId, info, onlineNames, onlineIds)
    end)
end

-- ============================================
-- LOAD SERVERS
-- ============================================
local isFetching = false
local refreshCooldownActive = false
local cooldownRemaining = 0
local loadingTimer = 0
local loadingTimerThread = nil

local function setRefreshButtonState()
    if refreshCooldownActive then
        RefreshBtn.Text = "WAIT (" .. cooldownRemaining .. "s)"
        RefreshBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
        RfStroke.Color = Color3.fromRGB(80, 80, 90)
    elseif isFetching then
        RefreshBtn.Text = "LOADING (" .. loadingTimer .. "s)"
        RefreshBtn.TextColor3 = Color3.fromRGB(255, 200, 100)
        RfStroke.Color = Color3.fromRGB(255, 200, 100)
    else
        RefreshBtn.Text = "REFRESH"
        RefreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        RfStroke.Color = CurrentThemeColor
    end
end

local function startLoadingTimer()
    loadingTimer = 0
    if loadingTimerThread then task.cancel(loadingTimerThread) end
    loadingTimerThread = task.spawn(function()
        while isFetching do
            task.wait(1)
            loadingTimer = loadingTimer + 1
            setRefreshButtonState()
            if isFetching then
                SrvStatus.Text = "Mengambil daftar server... (" .. loadingTimer .. "s)"
                SrvStatus.TextColor3 = Color3.fromRGB(255, 200, 100)
            end
        end
    end)
end

local function stopLoadingTimer()
    if loadingTimerThread then
        task.cancel(loadingTimerThread)
        loadingTimerThread = nil
    end
    loadingTimer = 0
end

local function startCooldown()
    refreshCooldownActive = true
    cooldownRemaining = SERVER_COOLDOWN
    setRefreshButtonState()
    task.spawn(function()
        while cooldownRemaining > 0 do
            task.wait(1)
            cooldownRemaining = cooldownRemaining - 1
            setRefreshButtonState()
        end
        refreshCooldownActive = false
        setRefreshButtonState()
    end)
end

local function loadServers()
    if isFetching or refreshCooldownActive then return end
    isFetching = true
    setRefreshButtonState()
    startLoadingTimer()

    for _, child in ipairs(SrvScroller:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    SrvStatus.Text = "Mengambil daftar server... (0s)"
    SrvStatus.TextColor3 = Color3.fromRGB(255, 200, 100)

    task.spawn(function()
        local ok, result = pcall(function()
            local res = request_func({ Url = VERCEL_API, Method = "GET" })
            if not res or res.StatusCode ~= 200 then
                error("HTTP " .. tostring(res and res.StatusCode or "nil"))
            end
            return HttpService:JSONDecode(res.Body)
        end)

        isFetching = false
        stopLoadingTimer()

        if not ok or not result or not result.servers then
            SrvStatus.Text = "Gagal load: " .. tostring(result)
            SrvStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
            setRefreshButtonState()
            return
        end

        local dedupMap = {}
        for _, srv in ipairs(result.servers) do
            local key = srv.server
            if key then
                local existing = dedupMap[key]
                if not existing or (srv.last_ts or 0) > (existing.last_ts or 0) then
                    dedupMap[key] = srv
                end
            end
        end

        local activeServers = {}
        local now = os.time()
        local selfName = "SecretChat_" .. game.JobId
        for key, srv in pairs(dedupMap) do
            local ts = math.floor(srv.last_ts or 0)
            local age = now - ts
            local isSelf = (key == selfName)
            if age <= SERVER_TIMEOUT_SECONDS and not isSelf then
                table.insert(activeServers, srv)
            end
        end

        table.sort(activeServers, function(a, b)
            return (a.last_ts or 0) > (b.last_ts or 0)
        end)

        for i, srv in ipairs(activeServers) do
            createServerItem(srv, i)
        end

        SrvScroller.CanvasSize = UDim2.new(0, 0, 0, SrvLayout.AbsoluteContentSize.Y + 12)

        if #activeServers == 0 then
            SrvStatus.Text = "Tidak ada server aktif (semua >5 menit atau kosong)"
            SrvStatus.TextColor3 = Color3.fromRGB(255, 180, 80)
        else
            SrvStatus.Text = #activeServers .. " server aktif - klik untuk join"
            SrvStatus.TextColor3 = Color3.fromRGB(180, 220, 180)
        end

        setRefreshButtonState()
        startCooldown()
    end)
end

RefreshBtn.Activated:Connect(function()
    if isFetching or refreshCooldownActive then return end
    loadServers()
end)

Env.ServersContentFrame = ServersContentFrame
Env.RefreshBtn = RefreshBtn
Env.loadServers = loadServers
