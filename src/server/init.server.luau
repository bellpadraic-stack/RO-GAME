--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PickupRules = require(ReplicatedStorage.Shared.PickupRules)

local collect = Instance.new("RemoteEvent")
collect.Name = "Collect"
collect.Parent = ReplicatedStorage

local lastPickup: { [Player]: number } = {}

-- The client only says which coin. The server decides whether it counts.
collect.OnServerEvent:Connect(function(player: Player, coin: unknown)
	if typeof(coin) ~= "Instance" or not coin:IsA("BasePart") or not coin:HasTag("Coin") then
		return
	end
	if not coin:IsDescendantOf(workspace) then
		return
	end
	local character = player.Character
	if not character then
		return
	end
	local distance = (character:GetPivot().Position - coin.Position).Magnitude
	local now = os.clock()
	if not PickupRules.canCollect(distance, now - (lastPickup[player] or -math.huge)) then
		return
	end
	lastPickup[player] = now
	coin:Destroy()
	local score = player:GetAttribute("Coins")
	player:SetAttribute("Coins", (if typeof(score) == "number" then score else 0) + 1)
end)

Players.PlayerRemoving:Connect(function(player)
	lastPickup[player] = nil
end)
