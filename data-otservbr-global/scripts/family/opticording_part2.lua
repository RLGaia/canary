-- Gaia Family server: Opticording Sphere Quest (2026-12-09), part 2: the strange stone in the Otherworld, the broken
-- sphere, the Krailos colour puzzle, the platform rooms and An Observer Eye. Rules and sources:
-- data-otservbr-global/lib/others/family_opticording_part2.lua (objects and ways out run through
-- scripts/family/opticording.lua: O.useObject2, O.wayOut, O.useCompass, O.startup2).
local O = FamilyOpticording
local R = O and O.P2
if not R then
	return
end

local function enabled()
	return O.enabled()
end

local stone = MoveEvent()
function stone.onAddItem(moveitem, tileitem, position)
	if enabled() and moveitem and moveitem:isItem() then
		O.stoneItem(moveitem)
	end
	return true
end
stone:type("additem")
stone:aid(O.STONE_AID)
stone:register()

local broken = Action()
function broken.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.useBroken(player, item, target)
end
broken:id(O.ITEM.broken)
broken:register()

local lightsphere = Action()
function lightsphere.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.useLightsphere(player, item)
end
lightsphere:id(O.ITEM.lightsphere)
lightsphere:register()

local colours = MoveEvent()
function colours.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if player and enabled() then
		O.stepColour(player, position)
	end
	return true
end
colours:type("stepin")
for dx = 0, 4 do
	for dy = 0, 4 do
		colours:position(Position(R.grid.x + dx, R.grid.y + dy, R.grid.z))
	end
end
colours:register()

local emerald = MoveEvent()
function emerald.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if player and enabled() then
		O.stepEmerald(player)
	end
	return true
end
emerald:type("stepin")
emerald:position(R.emerald)
emerald:register()

local control = MoveEvent()
function control.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if player and enabled() then
		O.stepControl(player, position, fromPosition)
		if position == R.topaz then
			O.stepTopaz(player)
		end
	end
	return true
end
control:type("stepin")
for x = R.controlFrom.x, R.controlTo.x do
	for y = R.controlFrom.y, R.controlTo.y do
		control:position(Position(x, y, R.controlFrom.z))
	end
end
control:register()

local eyeRoom = MoveEvent()
function eyeRoom.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if player and enabled() then
		O.stepEyeRoom(player, position, fromPosition)
	end
	return true
end
eyeRoom:type("stepin")
for x = R.eyeRoomFrom.x, R.eyeRoomTo.x do
	for y = R.eyeRoomFrom.y, R.eyeRoomTo.y do
		local pos = Position(x, y, R.eyeRoomFrom.z)
		if pos ~= R.eyeExit then
			eyeRoom:position(pos)
		end
	end
end
eyeRoom:register()

local voidKill = CreatureEvent("FamilyOpticordingVoid")
function voidKill.onDeath(creature)
	local pos = creature:getPosition()
	if enabled() and pos.z == R.voidFrom.z and pos.x >= R.voidFrom.x and pos.x <= R.voidTo.x and pos.y >= R.voidFrom.y and pos.y <= R.voidTo.y then
		onDeathForDamagingPlayers(creature, function(_, player)
			O.onVoidKill(player)
		end)
	end
	return true
end
voidKill:register()

local eyeHealth = CreatureEvent("FamilyOpticordingEye")
function eyeHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	local p, s = O.eyeHealth(creature, primaryDamage, secondaryDamage)
	return p, primaryType, s, secondaryType
end
eyeHealth:register()

local eyeDeath = CreatureEvent("FamilyOpticordingEyeDeath")
function eyeDeath.onDeath(creature)
	O.eyeDeath(creature)
	return true
end
eyeDeath:register()
