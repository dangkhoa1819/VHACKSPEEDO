local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- UI Setup
local gui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
gui.Name = "FlyOtherGUI"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 250, 0, 130)
frame.Position = UDim2.new(0.05, 0, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", frame)
title.Text = "✨ VHACK: Cho người khác bay"
title.Size = UDim2.new(1, 0, 0, 30)
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 16

local nameBox = Instance.new("TextBox", frame)
nameBox.PlaceholderText = "Nhập tên người chơi..."
nameBox.Size = UDim2.new(0.9, 0, 0, 30)
nameBox.Position = UDim2.new(0.05, 0, 0, 40)
nameBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
nameBox.TextColor3 = Color3.new(1, 1, 1)
nameBox.Font = Enum.Font.Gotham
nameBox.TextSize = 14
Instance.new("UICorner", nameBox).CornerRadius = UDim.new(0, 6)

local applyButton = Instance.new("TextButton", frame)
applyButton.Text = "Cho Bay"
applyButton.Size = UDim2.new(0.4, 0, 0, 30)
applyButton.Position = UDim2.new(0.05, 0, 0, 80)
applyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
applyButton.TextColor3 = Color3.new(1, 1, 1)
applyButton.Font = Enum.Font.GothamBold
applyButton.TextSize = 14
Instance.new("UICorner", applyButton).CornerRadius = UDim.new(0, 6)

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(0.5, 0, 0, 30)
status.Position = UDim2.new(0.5, 0, 0, 80)
status.Text = ""
status.TextColor3 = Color3.new(0, 1, 0)
status.Font = Enum.Font.Gotham
status.TextSize = 14
status.BackgroundTransparency = 1

-- Fly Function
local function makeFly(target)
	local char = target.Character
	if not char then return false end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return false end

	local bv = Instance.new("BodyVelocity")
	bv.Velocity = Vector3.new(0, 2, 0)
	bv.MaxForce = Vector3.new(0, math.huge, 0)
	bv.P = 1250
	bv.Parent = root

	return true
end

-- On Apply
applyButton.MouseButton1Click:Connect(function()
	local name = nameBox.Text
	local target = Players:FindFirstChild(name)

	if target then
		local success = makeFly(target)
		if success then
			status.Text = "✅ Đã cho bay"
			status.TextColor3 = Color3.fromRGB(0, 255, 0)
		else
			status.Text = "❌ Không tìm thấy nhân vật"
			status.TextColor3 = Color3.fromRGB(255, 0, 0)
		end
	else
		status.Text = "❌ Không tìm thấy người chơi"
		status.TextColor3 = Color3.fromRGB(255, 0, 0)
	end
end)