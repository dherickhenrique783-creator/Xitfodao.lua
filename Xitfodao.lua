-- FLING HUB v3 - "Agora com matemática duvidosa"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- GUI BASE
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "FlingHub"

-- HUB FRAME
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 240, 0, 160)
Frame.Position = UDim2.new(0, 30, 0, 200)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Active = true
Frame.Draggable = true

-- BOTÃO FECHAR
local CloseButton = Instance.new("TextButton", Frame)
CloseButton.Size = UDim2.new(0, 25, 0, 25)
CloseButton.Position = UDim2.new(1, -30, 0, 5)
CloseButton.Text = "X"
CloseButton.BackgroundColor3 = Color3.fromRGB(90, 0, 0)
CloseButton.TextColor3 = Color3.new(1,1,1)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 18

-- BOTÃO FLING
local FlingButton = Instance.new("TextButton", Frame)
FlingButton.Size = UDim2.new(1, -20, 0, 40)
FlingButton.Position = UDim2.new(0, 10, 0, 35)
FlingButton.Text = "FLING OFF"
FlingButton.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
FlingButton.TextColor3 = Color3.new(1,1,1)
FlingButton.Font = Enum.Font.SourceSansBold
FlingButton.TextSize = 20

-- LABEL FORÇA
local ForceLabel = Instance.new("TextLabel", Frame)
ForceLabel.Size = UDim2.new(1, -20, 0, 20)
ForceLabel.Position = UDim2.new(0, 10, 0, 85)
ForceLabel.Text = "Força do Fling:"
ForceLabel.TextColor3 = Color3.new(1,1,1)
ForceLabel.BackgroundTransparency = 1
ForceLabel.Font = Enum.Font.SourceSans
ForceLabel.TextSize = 16
ForceLabel.TextXAlignment = Enum.TextXAlignment.Left

-- TEXTBOX FORÇA
local ForceBox = Instance.new("TextBox", Frame)
ForceBox.Size = UDim2.new(1, -20, 0, 30)
ForceBox.Position = UDim2.new(0, 10, 0, 110)
ForceBox.Text = "9000000000"
ForceBox.BackgroundColor3 = Color3.fromRGB(40,40,40)
ForceBox.TextColor3 = Color3.new(1,1,1)
ForceBox.Font = Enum.Font.SourceSansBold
ForceBox.TextSize = 18
ForceBox.ClearTextOnFocus = false

-- BOLA PRETA REABRIR
local ReopenButton = Instance.new("TextButton", ScreenGui)
ReopenButton.Size = UDim2.new(0, 50, 0, 50)
ReopenButton.Position = UDim2.new(0, 30, 0, 380)
ReopenButton.BackgroundColor3 = Color3.new(0,0,0)
ReopenButton.Text = ""
ReopenButton.Visible = false
ReopenButton.Active = true
ReopenButton.Draggable = true

local Corner = Instance.new("UICorner", ReopenButton)
Corner.CornerRadius = UDim.new(1,0)

-- FLING CONFIG
local fling = false
local flingForce = tonumber(ForceBox.Text) or 9e9

local angular = Instance.new("BodyAngularVelocity")
angular.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
angular.P = math.huge

-- ATUALIZAR FORÇA
ForceBox.FocusLost:Connect(function()
	local value = tonumber(ForceBox.Text)
	if value then
		flingForce = value
	end
end)

-- TOGGLE FLING
FlingButton.MouseButton1Click:Connect(function()
	fling = not fling
	FlingButton.Text = fling and "FLING ON" or "FLING OFF"

	local char = LocalPlayer.Character
	if char and char:FindFirstChild("HumanoidRootPart") then
		if fling then
			angular.AngularVelocity = Vector3.new(flingForce, flingForce, flingForce)
			angular.Parent = char.HumanoidRootPart
		else
			angular.Parent = nil
		end
	end
end)

-- FECHAR / REABRIR
CloseButton.MouseButton1Click:Connect(function()
	Frame.Visible = false
	ReopenButton.Visible = true
end)

ReopenButton.MouseButton1Click:Connect(function()
	Frame.Visible = true
	ReopenButton.Visible = false
end)

-- FLING QUALQUER COISA
RunService.Stepped:Connect(function()
	if fling and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = LocalPlayer.Character.HumanoidRootPart
		for _, part in ipairs(workspace:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				if (part.Position - hrp.Position).Magnitude < 8 then
					part.Velocity = Vector3.new(flingForce, flingForce, flingForce)
					part.RotVelocity = Vector3.new(flingForce, flingForce, flingForce)
				end
			end
		end
	end
end)
