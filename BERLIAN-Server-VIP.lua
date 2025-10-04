-- Script diperbaiki, jarak antara title dan VIP diperlebar, tombol + dan - diperbaiki agar teks jumlah terlihat, serta tombol Hop Now dan On/Off sekarang berfungsi dengan benar.

local TweenService = game:GetService("TweenService")
local Player = game.Players.LocalPlayer

-- GUI Utama
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KingBerlianGUI"
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 280)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Title KING BERLIAN
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "👑KING BERLIAN👑"
Title.TextColor3 = Color3.fromRGB(0, 170, 255)
Title.TextStrokeTransparency = 0
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.Parent = MainFrame

-- Tambah jarak antara title dan VIP
local VIPFrame = Instance.new("Frame")
VIPFrame.Size = UDim2.new(1, 0, 0, 60)
VIPFrame.Position = UDim2.new(0, 0, 0, 50)
VIPFrame.BackgroundTransparency = 1
VIPFrame.Parent = MainFrame

local VIPText = Instance.new("TextLabel")
VIPText.Size = UDim2.new(1, 0, 0, 30)
VIPText.Position = UDim2.new(0, 0, 0, 15)
VIPText.BackgroundTransparency = 1
VIPText.Text = "VIP"
VIPText.Font = Enum.Font.GothamBold
VIPText.TextSize = 28
VIPText.TextColor3 = Color3.fromRGB(255, 255, 200)
VIPText.TextStrokeTransparency = 0.5
VIPText.Parent = VIPFrame

-- Mahkota berputar di atas VIP
local Crown = Instance.new("TextLabel")
Crown.Size = UDim2.new(1, 0, 0, 30)
Crown.Position = UDim2.new(0, 0, 0, -10)
Crown.BackgroundTransparency = 1
Crown.Text = "👑"
Crown.TextColor3 = Color3.fromRGB(255, 223, 0)
Crown.Font = Enum.Font.GothamBold
Crown.TextSize = 26
Crown.Parent = VIPFrame

-- Animasi mahkota berputar
spawn(function()
	while task.wait() do
		TweenService:Create(Crown, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Rotation = 360}):Play()
		task.wait(2)
		Crown.Rotation = 0
	end
end)

-- Efek Shine Sweep di VIP
local Shine = Instance.new("UIGradient")
Shine.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 100)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 100))
}
Shine.Rotation = 0
Shine.Parent = VIPText

task.spawn(function()
	while true do
		for i = -1, 1, 0.02 do
			Shine.Offset = Vector2.new(i, 0)
			task.wait(0.05)
		end
	end
end)

-- Tombol jumlah pemain + dan -
local CountFrame = Instance.new("Frame")
CountFrame.Size = UDim2.new(1, 0, 0, 40)
CountFrame.Position = UDim2.new(0, 0, 0, 120)
CountFrame.BackgroundTransparency = 1
CountFrame.Parent = MainFrame

local MinusButton = Instance.new("TextButton")
MinusButton.Size = UDim2.new(0, 40, 1, 0)
MinusButton.Position = UDim2.new(0, 20, 0, 0)
MinusButton.Text = "-"
MinusButton.Font = Enum.Font.GothamBold
MinusButton.TextSize = 24
MinusButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MinusButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinusButton.Parent = CountFrame

local CountLabel = Instance.new("TextLabel")
CountLabel.Size = UDim2.new(0, 80, 1, 0)
CountLabel.Position = UDim2.new(0.5, -40, 0, 0)
CountLabel.BackgroundTransparency = 1
CountLabel.Text = "10"
CountLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CountLabel.Font = Enum.Font.GothamBold
CountLabel.TextSize = 20
CountLabel.Parent = CountFrame

local PlusButton = Instance.new("TextButton")
PlusButton.Size = UDim2.new(0, 40, 1, 0)
PlusButton.Position = UDim2.new(1, -60, 0, 0)
PlusButton.Text = "+"
PlusButton.Font = Enum.Font.GothamBold
PlusButton.TextSize = 24
PlusButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
PlusButton.TextColor3 = Color3.fromRGB(255, 255, 255)
PlusButton.Parent = CountFrame

local playerCount = 10
MinusButton.MouseButton1Click:Connect(function()
	playerCount = math.max(1, playerCount - 1)
	CountLabel.Text = tostring(playerCount)
end)
PlusButton.MouseButton1Click:Connect(function()
	playerCount = playerCount + 1
	CountLabel.Text = tostring(playerCount)
end)

-- Tombol Hop Now
local HopButton = Instance.new("TextButton")
HopButton.Size = UDim2.new(0.4, 0, 0, 40)
HopButton.Position = UDim2.new(0.05, 0, 1, -50)
HopButton.Text = "Hop Now"
HopButton.Font = Enum.Font.GothamBold
HopButton.TextSize = 22
HopButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
HopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HopButton.Parent = MainFrame

-- Tombol On/Off
local OnOffButton = Instance.new("TextButton")
OnOffButton.Size = UDim2.new(0.4, 0, 0, 40)
OnOffButton.Position = UDim2.new(0.55, 0, 1, -50)
OnOffButton.Text = "OFF"
OnOffButton.Font = Enum.Font.GothamBold
OnOffButton.TextSize = 22
OnOffButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
OnOffButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OnOffButton.Parent = MainFrame

-- Fungsi Hop Now & On/Off
local isOn = false
OnOffButton.MouseButton1Click:Connect(function()
	isOn = not isOn
	if isOn then
		OnOffButton.Text = "ON"
		OnOffButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
	else
		OnOffButton.Text = "OFF"
		OnOffButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
	end
end)

HopButton.MouseButton1Click:Connect(function()
	if not isOn then return end
	-- Contoh hop sederhana
	local Http = game:GetService("HttpService")
	local servers = Http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
	for _, v in pairs(servers.data) do
		if v.playing <= playerCount and v.id ~= game.JobId then
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, v.id, Player)
			break
		end
	end
end)

-- Tombol kecil 👑 di pojok kanan atas untuk show/hide
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 40, 0, 40)
ToggleButton.Position = UDim2.new(1, -50, 0, 10)
ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ToggleButton.Text = "👑"
ToggleButton.TextSize = 24
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Parent = ScreenGui

local visible = true
ToggleButton.MouseButton1Click:Connect(function()
	visible = not visible
	local goal = {BackgroundTransparency = visible and 0 or 1}
	TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency = visible and 0 or 1}):Play()
	for _, v in pairs(MainFrame:GetDescendants()) do
		if v:IsA("GuiObject") then
			TweenService:Create(v, TweenInfo.new(0.5), {BackgroundTransparency = visible and 0 or 1, TextTransparency = visible and 0 or 1}):Play()
		end
	end
end)
