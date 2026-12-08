--[[
    RISER CHAT v8.4 — sc2 (Sticker Panel)
    Load via main.lua
]]
local Env = _G.RiserEnv
if not Env then return end

local ChatContentFrame = Env.ChatContentFrame
local CurrentThemeColor = Env.CurrentThemeColor
local SecondaryBG = Env.SecondaryBG
local TweenService = Env.TweenService
local sendMessage = Env.sendMessage
local ImageMenuBtn = Env.ImageMenuBtn

-- STICKER PANEL
local StickerPanel = Instance.new("Frame")
StickerPanel.Size = UDim2.new(1, -30, 0, 180)
StickerPanel.Position = UDim2.new(0, 15, 1, 10)
StickerPanel.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
StickerPanel.Visible = false
StickerPanel.ClipsDescendants = true
StickerPanel.ZIndex = 10
StickerPanel.Parent = ChatContentFrame

local SPCorn = Instance.new("UICorner")
SPCorn.CornerRadius = UDim.new(0, 10)
SPCorn.Parent = StickerPanel

local SPStroke = Instance.new("UIStroke")
SPStroke.Thickness = 1.5
SPStroke.Color = CurrentThemeColor
SPStroke.Parent = StickerPanel

local PanelHeaderTitle = Instance.new("TextLabel")
PanelHeaderTitle.Size = UDim2.new(1, 0, 0, 28)
PanelHeaderTitle.BackgroundTransparency = 1
PanelHeaderTitle.Text = "STICKERS"
PanelHeaderTitle.Font = Enum.Font.GothamBold
PanelHeaderTitle.TextColor3 = Color3.fromRGB(180, 180, 190)
PanelHeaderTitle.TextSize = 11
PanelHeaderTitle.ZIndex = 11
PanelHeaderTitle.Parent = StickerPanel

local StickerScroller = Instance.new("ScrollingFrame")
StickerScroller.Size = UDim2.new(1, -10, 1, -32)
StickerScroller.Position = UDim2.new(0, 5, 0, 28)
StickerScroller.BackgroundTransparency = 1
StickerScroller.CanvasSize = UDim2.new(0, 0, 0, 0)
StickerScroller.ScrollBarThickness = 4
StickerScroller.ZIndex = 11
StickerScroller.Parent = StickerPanel

local StickerLayout = Instance.new("UIGridLayout")
StickerLayout.CellSize = UDim2.new(0, 85, 0, 85)
StickerLayout.CellPadding = UDim2.new(0, 15, 0, 15)
StickerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
StickerLayout.Parent = StickerScroller

local StickerIDs = {
    "rbxthumb://type=Asset&id=126155452969559&w=420&h=420",
    "rbxthumb://type=Asset&id=76528918733148&w=420&h=420",
    "rbxthumb://type=Asset&id=139746534721570&w=420&h=420",
    "rbxthumb://type=Asset&id=107882158860216&w=420&h=420",
    "rbxthumb://type=Asset&id=99467189295335&w=420&h=420",
    "rbxthumb://type=Asset&id=114738142020573&w=420&h=420",
    "rbxthumb://type=Asset&id=100644268219896&w=420&h=420",
    "rbxthumb://type=Asset&id=82732486060449&w=420&h=420",
    "rbxthumb://type=Asset&id=84345768144066&w=420&h=420",
    "rbxthumb://type=Asset&id=85611228914039&w=420&h=420",
    "rbxthumb://type=Asset&id=126857592936719&w=420&h=420",
    "rbxthumb://type=Asset&id=106945724992072&w=420&h=420",
    "rbxthumb://type=Asset&id=102454731178873&w=420&h=420",
}

for _, stickerID in ipairs(StickerIDs) do
    local StkBtn = Instance.new("ImageButton")
    StkBtn.Image = stickerID
    StkBtn.BackgroundColor3 = SecondaryBG
    StkBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
    StkBtn.ScaleType = Enum.ScaleType.Fit
    StkBtn.ZIndex = 50
    StkBtn.Parent = StickerScroller
    local SBCorn = Instance.new("UICorner")
    SBCorn.CornerRadius = UDim.new(0, 6)
    SBCorn.Parent = StkBtn
    StkBtn.Activated:Connect(function()
        StickerPanel.Visible = false
        StickerPanel.Position = UDim2.new(0, 15, 1, 10)
        if sendMessage then sendMessage(stickerID) end
    end)
end

task.delay(0.1, function()
    StickerScroller.CanvasSize = UDim2.new(0, 0, 0, StickerLayout.AbsoluteContentSize.Y + 15)
end)

-- Toggle handler
local StickerOpened = false
ImageMenuBtn.Activated:Connect(function()
    if not StickerOpened then
        StickerOpened = true
        StickerPanel.Visible = true
        StickerPanel.Position = UDim2.new(0, 15, 1, 10)
        TweenService:Create(StickerPanel, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, 15, 1, -238)
        }):Play()
    else
        StickerOpened = false
        local closeTween = TweenService:Create(StickerPanel, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0, 15, 1, 10)
        })
        closeTween:Play()
        closeTween.Completed:Connect(function()
            if not StickerOpened then StickerPanel.Visible = false end
        end)
    end
end)

Env.StickerPanel = StickerPanel
