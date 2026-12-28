--!strict
local process = require("@lune/process")
local PickupRules = require("../src/shared/PickupRules")

local failures = 0
local function expect(name: string, got: boolean, want: boolean)
	if got ~= want then
		failures += 1
		print(`FAIL {name}: got {got}, want {want}`)
	end
end

local max, cool = PickupRules.MAX_DISTANCE, PickupRules.COOLDOWN_SECONDS
expect("in range and ready", PickupRules.canCollect(0, cool), true)
expect("edge of range", PickupRules.canCollect(max, cool), true)
expect("too far", PickupRules.canCollect(max + 0.01, cool), false)
expect("too soon", PickupRules.canCollect(0, cool - 0.01), false)
expect("negative distance", PickupRules.canCollect(-1, cool), false)
expect("NaN distance", PickupRules.canCollect(0 / 0, cool), false)

process.exit(if failures == 0 then 0 else 1)
