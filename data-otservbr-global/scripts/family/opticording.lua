-- Gaia Family server: Opticording Sphere Quest (2026-12-08), part 1: the Ab'Dendriel torch bearers, skull, crate and
-- chest, the sphere, the egg's parchment and compass, the Kazordoon floor squares, torch bearer and forge. Rules and
-- sources: data-otservbr-global/lib/others/family_opticording.lua. The metal egg runs through upstream's
-- scripts/quests/mysterious_ornate/actions_mysterious_metal_egg.lua (it asks FamilyOpticording.useEgg first).
local O = FamilyOpticording
local R1 = O and O.P1

local function enabled()
	return O and O.enabled()
end

local function positionAction(pos, handler)
	local a = Action()
	function a.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if not enabled() then
			return false
		end
		return handler(player, item, toPosition)
	end
	a:position(pos)
	a:register()
end

positionAction(R1.northTorch, O.useNorthTorch)
positionAction(R1.southTorch, O.useSouthTorch)
positionAction(R1.skull, O.useSkull)
positionAction(R1.chestTorch, O.useSkull) -- EN: the torch bearer west of the chest opens the way from that side
positionAction(R1.chest, O.useChest)

local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local pos = item:getPosition()
	if pos == R1.crate then
		return O.useCrate(player)
	elseif pos == R1.innerTorch then
		return O.useInnerTorch(player)
	elseif pos == R1.forge then
		return O.useForge(player, item)
	end
	if O.useObject2 then
		return O.useObject2(player, item, pos, target, toPosition)
	end
	return false
end
objects:aid(O.OBJECT_AID)
objects:register()

local exits = MoveEvent()
function exits.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if O.wayOut then
		return O.wayOut(player, position, fromPosition)
	end
	return true
end
exits:type("stepin")
exits:aid(O.EXIT_AID)
exits:register()

local floor = MoveEvent()
function floor.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if player and enabled() then
		O.stepTile(player, position)
	end
	return true
end
floor:type("stepin")
for _, pos in pairs(R1.tiles) do
	floor:position(pos)
end
floor:register()

local sphere = Action()
function sphere.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.useSphere(player, item, target, toPosition)
end
sphere:id(O.ITEM.sphere, O.ITEM.aligned, O.ITEM.complete)
sphere:register()

local parchment = Action()
function parchment.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	O.msg(player, O.MSG.parchment)
	return true
end
parchment:id(O.ITEM.parchment)
parchment:register()

local compass = Action()
function compass.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if O.useCompass then
		return O.useCompass(player, item)
	end
	O.msg(player, O.MSG.compass)
	return true
end
compass:id(O.ITEM.compass)
compass:register()

local startup = GlobalEvent("FamilyOpticordingStartup")
function startup.onStartup()
	if enabled() then
		O.startup1()
		if O.startup2 then
			O.startup2()
		end
		if O.startup3 then
			O.startup3()
		end
	end
	return true
end
startup:register()
