
-- RobberRun.lua
-- Painel de interface para seu próprio jogo Roblox
-- Coloque como LocalScript em StarterPlayerScripts

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "RobberRunPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 190)
frame.Position = UDim2.new(0.5, -135, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ROBERRUN PANEL"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 55)
info.Position = UDim2.fromOffset(10, 55)
info.BackgroundTransparency = 1
info.Text = "Painel carregado com sucesso!"
info.TextColor3 = Color3.fromRGB(100, 255, 150)
info.TextSize = 14
info.Font = Enum.Font.Gotham
info.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 40)
button.Position = UDim2.fromOffset(15, 125)
button.Text = "BOTÃO DE TESTE"
button.TextColor3 = Color3.new(1, 1, 1)
button.BackgroundColor3 = Color3.fromRGB(90, 65, 200)
button.Font = Enum.Font.GothamBold
button.TextSize = 14
button.Parent = frame

button.MouseButton1Click:Connect(function()
    info.Text = "RobberRun: painel funcionando!"
end)
