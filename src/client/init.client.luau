--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local collect = ReplicatedStorage:WaitForChild("Collect") :: RemoteEvent
local localPlayer = Players.LocalPlayer

local function watch(character: Model)
	local root = character:WaitForChild("HumanoidRootPart") :: BasePart
	root.Touched:Connect(function(part)
		if part:HasTag("Coin") then
			collect:FireServer(part)
		end
	end)
end

localPlayer.CharacterAdded:Connect(watch)
if localPlayer.Character then
	watch(localPlayer.Character)
end
