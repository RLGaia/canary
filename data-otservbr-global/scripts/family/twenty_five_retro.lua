-- Gaia Family server: 25 Years of Tibia part 3 (2026-12-05): the lever, the ways out, the fight objects and the
-- Formal Dress addon items. Rules and sources: data-otservbr-global/lib/others/family_twenty_five_retro.lua.
local Y = FamilyTwentyFive
local R = Y and Y.R

local function enabled()
	return Y and R and Y.enabled()
end

local lever = Action()
function lever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	R.useLever(player)
	item:transform(item:getId() == 8911 and 8912 or 8911)
	return true
end
lever:position(R.LEVER)
lever:register()

-- The magic forcefields in the north-west corner of every room: out of the fight.
local exits = MoveEvent()
function exits.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	local f = R.fight
	if f and f.players[player:getId()] then
		R.kick(player:getId(), "You leave Lord Retro's game.") -- ours
	else
		player:teleportTo(R.EXIT)
		R.EXIT:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
exits:type("stepin")
exits:aid(R.EXIT_AID)
exits:register()

-- The chest with the unremarkable hammer (stage 3, BR: west of the room).
local chest = Action()
function chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return R.takeHammer(player)
end
chest:position(R.STAGES[3].chest) -- the chest carries action id 100 so nobody can carry it off (2026-12-08)
chest:register()

local fightItems = Action()
function fightItems.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target then
		return false
	end
	local id = item:getId()
	if id == R.ITEM.cake then
		return R.useCake(player, item, target)
	elseif id == R.ITEM.hammer then
		return R.chargeHammer(player, item, target)
	elseif id == R.ITEM.banHammer then
		return R.useBanHammer(player, item, target)
	elseif id == R.ITEM.egg then
		return R.useEgg(player, item, target)
	end
	return false
end
fightItems:id(R.ITEM.cake, R.ITEM.hammer, R.ITEM.banHammer, R.ITEM.egg)
fightItems:register()

-- Bots on open traps, spoilers on Ignore Buttons (BR).
local floorTraps = MoveEvent()
function floorTraps.onStepIn(creature, item, position, fromPosition)
	if not enabled() or not creature:isMonster() then
		return true
	end
	if item:getId() == R.ITEM.trap then
		R.onTrap(creature, item)
	else
		R.onButton(creature)
	end
	return true
end
floorTraps:type("stepin")
floorTraps:id(R.ITEM.trap, R.ITEM.button)
floorTraps:register()

local addons = Action()
function addons.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return R.useAddonItem(player, item)
end
addons:id(R.ITEM.brassButton, R.ITEM.plume)
addons:register()

-- Nobody left in the rooms after a restart.
local startup = GlobalEvent("FamilyTwentyFiveRetroStartup")
function startup.onStartup()
	if enabled() then
		R.reset()
	end
	return true
end
startup:register()
