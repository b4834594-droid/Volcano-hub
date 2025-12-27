-- LocalScript (StarterPlayerScripts)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Settings
local aimbotEnabled = false
local targetPlayer = nil
local menuVisible = false

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VolcanoAimbotGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = localPlayer:WaitForChild("PlayerGui")

-- Menu frame
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 200, 0, 100)
menuFrame.Position = UDim2.new(0, 50, 0, 50)
menuFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
menuFrame.Visible = menuVisible
menuFrame.Parent = screenGui

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.Text = "Volcano Aimbot"
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Parent = menuFrame

-- Aimbot button
local aimbotButton = Instance.new("TextButton")
aimbotButton.Size = UDim2.new(0, 150, 0, 50)
aimbotButton.Position = UDim2.new(0, 25, 0, 40)
aimbotButton.Text = "Aimbot: OFF"
aimbotButton.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
aimbotButton.TextColor3 = Color3.fromRGB(255, 255, 255)
aimbotButton.TextScaled = true
aimbotButton.Parent = menuFrame

-- Small toggle button outside menu
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 40, 0, 40)
toggleButton.Position = UDim2.new(0, 10, 0, 10)
toggleButton.Text = "🌋"
toggleButton.TextScaled = true
toggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Parent = screenGui

-- Toggle menu visibility
toggleButton.MouseButton1Click:Connect(function()
	menuVisible = not menuVisible
	menuFrame.Visible = menuVisible
end)

-- Toggle Aimbot
aimbotButton.MouseButton1Click:Connect(function()
	aimbotEnabled = not aimbotEnabled
	aimbotButton.Text = "Aimbot: " .. (aimbotEnabled and "ON" or "OFF")
end)

-- Remove target if player leaves
Players.PlayerRemoving:Connect(function(player)
	if targetPlayer == player then
		targetPlayer = nil
	end
end)

-- Get nearest player
local function getLockOnPlayer()
	if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Head") then
		return targetPlayer
	end

	local nearestPlayer
	local shortestDistance = math.huge

	for _, otherPlayer in pairs(Players:GetPlayers()) do
		if otherPlayer ~= localPlayer then
			if otherPlayer.Character and otherPlayer.Character:FindFirstChild("Head") then
				local distance = (otherPlayer.Character.Head.Position - localPlayer.Character.Head.Position).Magnitude
				if distance < shortestDistance then
					shortestDistance = distance
					nearestPlayer = otherPlayer
				end
			end
		end
	end

	return nearestPlayer
end

-- Aimbot loop
RunService.RenderStepped:Connect(function()
	if aimbotEnabled then
		local character = localPlayer.Character
		if character then
			local root = character:FindFirstChild("HumanoidRootPart")
			if root then
				local lockPlayer = getLockOnPlayer()
				if lockPlayer and lockPlayer.Character then
					local targetHead = lockPlayer.Character:FindFirstChild("Head")
					if targetHead then
						local camPos = camera.CFrame.Position
						local direction = (targetHead.Position - camPos).Unit
						camera.CFrame = CFrame.new(camPos, camPos + direction)
					end
				end
			end
		end
	end
end)
