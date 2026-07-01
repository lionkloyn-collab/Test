local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local RANGE = 100
local SMOOTH = 0.15

local function getClosestTarget()
	local closest = nil
	local distance = RANGE

	for _, obj in pairs(workspace:GetChildren()) do
		if obj:FindFirstChild("Humanoid") 
		and obj:FindFirstChild("Head")
		and obj ~= player.Character then
			
			local dist = (obj.Head.Position - camera.CFrame.Position).Magnitude
			
			if dist < distance then
				distance = dist
				closest = obj.Head
			end
		end
	end

	return closest
end

RunService.RenderStepped:Connect(function()
	local target = getClosestTarget()

	if target then
		local goal = CFrame.new(
			camera.CFrame.Position,
			target.Position
		)

		camera.CFrame = camera.CFrame:Lerp(goal, SMOOTH)
	end
end)
