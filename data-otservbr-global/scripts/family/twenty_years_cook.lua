-- Gaia Family server: 20 Years a Cook Quest, part 1 (2026-12-08): the trashcans, Ratha's apartment, the Ghost Hunt
-- and the Fryclops task. Rules and sources: data-otservbr-global/lib/others/family_twenty_years_cook.lua.
local C = FamilyCook

local function enabled()
	return C and C.enabled()
end

-- The ominous trashcans of part 1 (they have no destination on the map).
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
for _, key in ipairs({ "venore", "lair", "ghostlands", "roomSouth", "roomNorthEast", "roomNorthWest", "isle" }) do
	trashcans:position(C.TRASH[key])
end
trashcans:register()

-- The light blue teleport to Ratha's apartment (its map destination is cleared at startup).
local apartment = MoveEvent()
function apartment.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	C.apartmentTeleport(player, fromPosition)
	return true
end
apartment:type("stepin")
apartment:position(C.APARTMENT_TELEPORT)
apartment:register()

local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local pos = item:getPosition()
	if pos == C.DOOR_LEVER then
		return C.useDoorLever(player)
	elseif pos == C.HARP then
		return C.useHarp(player) or false
	elseif pos == C.RACK then
		return C.useRack(player)
	elseif pos == C.PLANT_LEVER then
		return C.usePlantLever(player)
	elseif pos == C.CRATE then
		return C.takeAxe(player)
	end
	for _, box in ipairs(C.BOXES) do
		if pos == box then
			return C.takeContainer(player)
		end
	end
	return false
end
for _, pos in ipairs({ C.DOOR_LEVER, C.HARP, C.RACK, C.PLANT_LEVER, C.CRATE, C.BOXES[1], C.BOXES[2] }) do
	objects:position(pos)
end
objects:register()

local items = Action()
function items.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local id = item:getId()
	if id == C.ITEM.emptyContainer then
		return C.fillContainer(player, item, toPosition)
	elseif id == C.ITEM.fullContainer then
		return C.emptyContainer(player, item, target)
	elseif id == C.ITEM.axe then
		return C.cutRope(player, item, toPosition)
	end
	return false
end
items:id(C.ITEM.emptyContainer, C.ITEM.fullContainer, C.ITEM.axe)
items:register()

-- Hitting the Ghost Duster: no damage, but the beam.
local duster = CreatureEvent("FamilyCookDuster")
function duster.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if enabled() and attacker then
		C.dusterHit(creature, attacker)
	end
	return 0, primaryType, 0, secondaryType
end
duster:register()

-- Mission 1: finding Ratha in his apartment.
local finder = GlobalEvent("FamilyCookFinder")
function finder.onThink(interval)
	if not enabled() then
		return true
	end
	local center = Position(33387, 31445, 15)
	for _, spectator in ipairs(Game.getSpectators(center, false, true, 12, 12, 10, 10)) do
		if C.inBox(spectator:getPosition(), C.APARTMENT) then
			C.checkFound(spectator)
		end
	end
	return true
end
finder:interval(1000)
finder:register()

local startup = GlobalEvent("FamilyCookStartup")
function startup.onStartup()
	if not enabled() then
		return true
	end
	local tile = Tile(C.APARTMENT_TELEPORT)
	for _, item in ipairs(tile and tile:getItems() or {}) do
		if item:isTeleport() then
			item:setDestination(Position(0, 0, 0))
		end
	end
	C.ratha()
	return true
end
startup:register()
