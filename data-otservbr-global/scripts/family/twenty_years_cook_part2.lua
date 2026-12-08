-- Gaia Family server: 20 Years a Cook Quest, part 2 (2026-12-08): the Edron and Gray Beach trashcans, the levers,
-- crates, crystals, the machine's levers, the paddle, the ways out of our rooms and the damage reflection.
-- Rules and sources: data-otservbr-global/lib/others/family_twenty_years_cook_part2.lua.
local C = FamilyCook
local Q = C and C.P2

local function enabled()
	return C and Q and C.enabled()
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
trashcans:position(C.TRASH.edron)
trashcans:position(C.TRASH.grayBeach)
trashcans:register()

local ways = MoveEvent()
function ways.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	C.wayOut(player, position, fromPosition)
	return true
end
ways:type("stepin")
ways:aid(Q.exitAid)
ways:register()

local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local pos = item:getPosition()
	if pos == Q.shabaalLever then
		item:transform(item:getId() == C.ITEM.startLever and C.ITEM.startLever + 1 or C.ITEM.startLever)
		return C.useShabaalLever(player)
	elseif pos == Q.doorLever then
		return C.useDoorLever2(player)
	elseif pos == Q.startLever then
		return C.useStartLever(player, item) or true
	elseif pos == Q.paddle then
		return C.usePaddle(player)
	end
	for _, lever in ipairs(Q.levers) do
		if pos == lever then
			return C.pullMachineLever(player, item, pos) or true
		end
	end
	if C.useObject3 then
		return C.useObject3(player, item, pos)
	end
	return false
end
objects:aid(Q.objectAid)
objects:register()

-- The six crates of crystals in the cave (map objects without an action id).
local crates = Action()
function crates.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if not C.takeCrystal(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Crates full of glowing crystals. The demons would notice you.") -- ours
	end
	return true
end
for _, pos in ipairs(Q.crates) do
	crates:position(pos)
end
crates:register()

local crystal = Action()
function crystal.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.handInCrystal(player, item, target)
end
crystal:id(C.ITEM.crystal)
crystal:register()

local reflect = CreatureEvent("FamilyCookReflect")
function reflect.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not enabled() then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end
	local p, s = C.reflect(creature, attacker, primaryDamage, primaryType, secondaryDamage)
	return p, primaryType, s, secondaryType
end
reflect:register()

local startup = GlobalEvent("FamilyCookStartup2")
function startup.onStartup()
	if enabled() then
		C.startup2()
	end
	return true
end
startup:register()
