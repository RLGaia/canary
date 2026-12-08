-- Gaia Family server: 20 Years a Cook Quest, part 3 (2026-12-08): the Bulltaur Lair trashcans, the Teleport
-- Controller, the Ankrahmun trashcan and the Ley Triangulator. The vault lever and the ways out run through the part 2
-- script (action ids 48829 and 48828). Rules and sources: data-otservbr-global/lib/others/family_twenty_years_cook_part3.lua.
local C = FamilyCook
local R3 = C and C.P3

local function enabled()
	return C and R3 and C.enabled()
end

local trashcans = MoveEvent()
function trashcans.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	C.trashcan(player, position, fromPosition)
	return true
end
trashcans:type("stepin")
trashcans:position(C.TRASH.cemetery)
trashcans:position(C.TRASH.lair2)
trashcans:position(C.TRASH.ankrahmun)
trashcans:register()

local controller = Action()
function controller.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.useController(player)
end
for _, pos in ipairs(R3.controller) do
	controller:position(pos)
end
controller:register()

local triangulator = Action()
function triangulator.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.useTriangulator(player, item)
end
triangulator:id(C.ITEM.triangulator)
triangulator:register()

local startup = GlobalEvent("FamilyCookStartup3")
function startup.onStartup()
	if enabled() then
		C.startup3()
	end
	return true
end
startup:register()
