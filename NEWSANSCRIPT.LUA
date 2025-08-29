-- NEWSAN SCRIPTS🔥 Simple GUI
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NS_OP_AllInOne"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui
screenGui.DisplayOrder = 999

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 260, 0, 270)
mainFrame.Position = UDim2.new(0.05,0,0.1,0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local uicorner = Instance.new("UICorner")
uicorner.CornerRadius = UDim.new(0,15)
uicorner.Parent = mainFrame

-- Header
local headerLabel = Instance.new("TextLabel")
headerLabel.Size = UDim2.new(1,-10,0,40)
headerLabel.Position = UDim2.new(0,5,0,5)
headerLabel.BackgroundTransparency = 1
headerLabel.Text = "🔥 Newsan Scripts 🔥"
headerLabel.TextColor3 = Color3.fromRGB(255,255,255)
headerLabel.Font = Enum.Font.GothamBold
headerLabel.TextSize = 16
headerLabel.TextXAlignment = Enum.TextXAlignment.Center
headerLabel.Parent = mainFrame

-- Money Giver
local moneyBox = Instance.new("TextBox")
moneyBox.Size = UDim2.new(0, 240, 0, 40)
moneyBox.Position = UDim2.new(0,10,0,50)
moneyBox.PlaceholderText = "Enter money (1 → 9e925)"
moneyBox.BackgroundColor3 = Color3.fromRGB(70,70,70)
moneyBox.TextColor3 = Color3.fromRGB(255,255,255)
moneyBox.BorderSizePixel = 0
moneyBox.Font = Enum.Font.GothamBold
moneyBox.TextSize = 14
moneyBox.ClearTextOnFocus = false
moneyBox.Text = ""
moneyBox.Parent = mainFrame

local uicMoney = Instance.new("UICorner")
uicMoney.CornerRadius = UDim.new(0,10)
uicMoney.Parent = moneyBox

local giveBtn = Instance.new("TextButton")
giveBtn.Size = UDim2.new(0,240,0,40)
giveBtn.Position = UDim2.new(0,10,0,100)
giveBtn.Text = "💰 Give Money"
giveBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
giveBtn.BorderSizePixel = 0
giveBtn.TextColor3 = Color3.fromRGB(255,255,255)
giveBtn.Font = Enum.Font.GothamBold
giveBtn.TextSize = 14
giveBtn.Parent = mainFrame

local uicGive = Instance.new("UICorner")
uicGive.CornerRadius = UDim.new(0,10)
uicGive.Parent = giveBtn

giveBtn.MouseButton1Click:Connect(function()
	local val = tonumber(moneyBox.Text)
	if val and val >= 1 then
		local args = {val}
		local moneyRemote = ReplicatedStorage:WaitForChild("Events"):WaitForChild("AddMoney")
		pcall(function()
			moneyRemote:FireServer(unpack(args))
		end)
	end
end)

-- Get All Brainrots
local getAllBtn = Instance.new("TextButton")
getAllBtn.Size = UDim2.new(0,240,0,40)
getAllBtn.Position = UDim2.new(0,10,0,150)
getAllBtn.Text = "💎 Get All Brainrots [Need 12,305,000 Money]"
getAllBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
getAllBtn.BorderSizePixel = 0
getAllBtn.TextColor3 = Color3.fromRGB(255,255,255)
getAllBtn.Font = Enum.Font.GothamBold
getAllBtn.TextSize = 14
getAllBtn.Parent = mainFrame

local uicGet = Instance.new("UICorner")
uicGet.CornerRadius = UDim.new(0,10)
uicGet.Parent = getAllBtn

getAllBtn.MouseButton1Click:Connect(function()
	local shopIDs = {1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,21,200,201}
	for _, id in ipairs(shopIDs) do
		pcall(function()
			ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ShopMoneyCheck"):InvokeServer(id)
		end)
	end
end)

-- INF Jump Toggle
local infJumpLabel = Instance.new("TextLabel")
infJumpLabel.Size = UDim2.new(0, 120, 0, 25)
infJumpLabel.Position = UDim2.new(0,10,0,210)
infJumpLabel.BackgroundTransparency = 1
infJumpLabel.Text = "⛹️ INF Jump"
infJumpLabel.TextColor3 = Color3.fromRGB(255,255,255)
infJumpLabel.Font = Enum.Font.GothamBold
infJumpLabel.TextSize = 14
infJumpLabel.TextXAlignment = Enum.TextXAlignment.Left
infJumpLabel.Parent = mainFrame

local infJumpBtn = Instance.new("TextButton")
infJumpBtn.Size = UDim2.new(0,80,0,25)
infJumpBtn.Position = UDim2.new(0,150,0,210)
infJumpBtn.Text = "OFF"
infJumpBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
infJumpBtn.BorderSizePixel = 0
infJumpBtn.TextColor3 = Color3.fromRGB(255,255,255)
infJumpBtn.Font = Enum.Font.GothamBold
infJumpBtn.TextSize = 14
infJumpBtn.Parent = mainFrame

local uicInf = Instance.new("UICorner")
uicInf.CornerRadius = UDim.new(0,10)
uicInf.Parent = infJumpBtn

local infJumpEnabled = false
infJumpBtn.MouseButton1Click:Connect(function()
	infJumpEnabled = not infJumpEnabled
	infJumpBtn.Text = infJumpEnabled and "ON" or "OFF"
end)

RunService.RenderStepped:Connect(function()
	if infJumpEnabled and player.Character then
		local humanoid = player.Character:FindFirstChild("Humanoid")
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
