
local GROUP_LINK = "https://roblox.com.sy/communities/8818770979/"
local IMAGE_ID = "rbxassetid://89148259102657"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NexusBeta"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(340, 340)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(18, 15, 13)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 15)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 135, 45)
stroke.Thickness = 1.5
stroke.Transparency = 0.1

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 35)
title.Position = UDim2.fromOffset(10, 12)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBlack
title.Text = "NEXUS SCRIPT BETA"
title.TextSize = 21
title.TextColor3 = Color3.fromRGB(255, 155, 65)
title.Parent = frame

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 18)
subtitle.Position = UDim2.fromOffset(0, 45)
subtitle.BackgroundTransparency = 1
subtitle.Font = Enum.Font.GothamMedium
subtitle.Text = "KEY SYSTEM"
subtitle.TextSize = 10
subtitle.TextColor3 = Color3.fromRGB(170, 150, 130)
subtitle.Parent = frame

-- IMAGE
local image = Instance.new("ImageLabel")
image.Name = "ProfileImage"
image.Size = UDim2.fromOffset(125, 125)
image.Position = UDim2.new(0.5, -62, 0, 76)
image.BackgroundColor3 = Color3.fromRGB(35, 27, 20)
image.BorderSizePixel = 0
image.Image = IMAGE_ID
image.ScaleType = Enum.ScaleType.Crop
image.Parent = frame

Instance.new("UICorner", image).CornerRadius = UDim.new(0, 12)

local imageStroke = Instance.new("UIStroke", image)
imageStroke.Color = Color3.fromRGB(255, 135, 45)
imageStroke.Thickness = 1.5

-- INFORMATION
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -30, 0, 25)
info.Position = UDim2.fromOffset(15, 210)
info.BackgroundTransparency = 1
info.Font = Enum.Font.GothamBold
info.Text = "JOIN OUR COMMUNITY"
info.TextSize = 13
info.TextColor3 = Color3.fromRGB(235, 220, 205)
info.Parent = frame

-- COPY BUTTON
local btn = Instance.new("TextButton")
btn.Name = "CopyButton"
btn.Size = UDim2.new(1, -45, 0, 45)
btn.Position = UDim2.fromOffset(22, 247)
btn.BackgroundColor3 = Color3.fromRGB(230, 105, 30)
btn.BorderSizePixel = 0
btn.Font = Enum.Font.GothamBlack
btn.Text = "COPY GROUP LINK"
btn.TextSize = 14
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.AutoButtonColor = false
btn.Parent = frame

Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 20)
status.Position = UDim2.fromOffset(10, 302)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "System ready."
status.TextSize = 11
status.TextColor3 = Color3.fromRGB(165, 145, 125)
status.Parent = frame

-- BUTTON ANIMATION
btn.MouseEnter:Connect(function()
    TweenService:Create(btn, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(255, 135, 50)
    }):Play()
end)

btn.MouseLeave:Connect(function()
    TweenService:Create(btn, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(230, 105, 30)
    }):Play()
end)

-- COPY GROUP LINK
btn.MouseButton1Click:Connect(function()
    if not setclipboard then
        status.Text = "Clipboard unavailable."
        status.TextColor3 = Color3.fromRGB(255, 100, 80)
        return
    end

    local success = pcall(function()
        setclipboard(GROUP_LINK)
    end)

    if success then
        status.Text = "GROUP LINK COPIED!"
        status.TextColor3 = Color3.fromRGB(100, 220, 130)
        btn.Text = "COPIED!"
    else
        status.Text = "Failed to copy link."
        status.TextColor3 = Color3.fromRGB(255, 100, 80)
    end
end)

-- ENTRY ANIMATION
frame.BackgroundTransparency = 1
frame.Size = UDim2.fromOffset(300, 300)

TweenService:Create(
    frame,
    TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    {
        Size = UDim2.fromOffset(340, 340),
        BackgroundTransparency = 0
    }
):Play()
