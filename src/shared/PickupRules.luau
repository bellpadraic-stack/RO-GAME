--!strict
-- Game rules only: no Roblox services here, so Lune can test it.
local PickupRules = {}

PickupRules.MAX_DISTANCE = 10
PickupRules.COOLDOWN_SECONDS = 0.5

function PickupRules.canCollect(distance: number, secondsSinceLast: number): boolean
	-- NaN fails both comparisons, so bad input is rejected.
	return distance >= 0 and distance <= PickupRules.MAX_DISTANCE and secondsSinceLast >= PickupRules.COOLDOWN_SECONDS
end

return PickupRules
