
local GROUP_LINK = "https://roblox.com.sy/communities/8818770979/"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NexusScript"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(390, 285)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(12, 15, 25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(55, 115, 255)
stroke.Thickness = 1.4
stroke.Transparency = 0.15

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 75)
header.BackgroundColor3 = Color3.fromRGB(17, 23, 39)
header.BorderSizePixel = 0
header.Parent = frame

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -30, 0, 35)
title.Position = UDim2.fromOffset(15, 10)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBlack
title.Text = "NEXUS"
title.TextSize = 27
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 18)
subtitle.Position = UDim2.fromOffset(15, 45)
subtitle.BackgroundTransparency = 1
subtitle.Font = Enum.Font.GothamMedium
subtitle.Text = "SCRIPT  •  KEY SYSTEM"
subtitle.TextSize = 10
subtitle.TextColor3 = Color3.fromRGB(105, 155, 255)
subtitle.Parent = header

local keyLabel = Instance.new("TextLabel")
keyLabel.Size = UDim2.new(1, -50, 0, 20)
keyLabel.Position = UDim2.fromOffset(25, 92)
keyLabel.BackgroundTransparency = 1
keyLabel.Font = Enum.Font.GothamBold
keyLabel.Text = "LICENSE KEY"
keyLabel.TextSize = 12
keyLabel.TextXAlignment = Enum.TextXAlignment.Left
keyLabel.TextColor3 = Color3.fromRGB(170, 185, 215)
keyLabel.Parent = frame

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -50, 0, 43)
box.Position = UDim2.fromOffset(25, 117)
box.BackgroundColor3 = Color3.fromRGB(22, 29, 46)
box.BorderSizePixel = 0
box.Font = Enum.Font.Gotham
box.PlaceholderText = "Enter your key..."
box.Text = ""
box.TextSize = 13
box.ClearTextOnFocus = false
box.TextColor3 = Color3.fromRGB(255, 255, 255)
box.PlaceholderColor3 = Color3.fromRGB(105, 120, 150)
box.Parent = frame

Instance.new("UICorner", box).CornerRadius = UDim.new(0, 7)

local padding = Instance.new("UIPadding", box)
padding.PaddingLeft = UDim.new(0, 12)

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -50, 0, 43)
btn.Position = UDim2.fromOffset(25, 174)
btn.BackgroundColor3 = Color3.fromRGB(45, 100, 230)
btn.BorderSizePixel = 0
btn.Font = Enum.Font.GothamBold
btn.Text = "GET KEY"
btn.TextSize = 14
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Parent = frame

Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

local gradient = Instance.new("UIGradient", btn)
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 135, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 70, 190))
})

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -50, 0, 20)
status.Position = UDim2.fromOffset(25, 230)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "System ready."
status.TextSize = 11
status.TextColor3 = Color3.fromRGB(130, 150, 185)
status.TextXAlignment = Enum.TextXAlignment.Center
status.Parent = frame

btn.MouseButton1Click:Connect(function()
    if GROUP_LINK == "SEU LINK" or GROUP_LINK == "" then
        status.Text = "Configure o link primeiro."
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end

    status.Text = "Opening key page..."
    status.TextColor3 = Color3.fromRGB(100, 170, 255)

    local ok = pcall(function()
        GuiService:OpenBrowserWindow(GROUP_LINK)
    end)

    if not ok then
        status.Text = "Não foi possível abrir o navegador."
    else
        status.Text = "Key page opened."
    end
end)

frame.BackgroundTransparency = 1
frame.Size = UDim2.fromOffset(350, 255)

TweenService:Create(
    frame,
    TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    {
        Size = UDim2.fromOffset(390, 285),
        BackgroundTransparency = 0
    }
):Play()
