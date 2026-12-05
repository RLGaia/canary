-- Gaia Family server: 25 Years of Tibia Quest (2026-12-05). The map objects of the Time Travel Dungeon and the
-- picture album. Sources and what is ours: data-otservbr-global/lib/others/family_twenty_five_years.lua.
-- The hoe and the four machine parts already belong to scripts/family/oramond_tasks.lua, which calls
-- FamilyTwentyFive.useHoe / mountPart first; the debris and copper valve objects too, so ours are position actions.
local Y = FamilyTwentyFive

local function enabled()
	return Y and Y.enabled()
end

-- The two time machines (position actions win over upstream's item action on part 25096).
local machine = Action()
function machine.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return Y.useMachine(player, toPosition)
end
for _, m in ipairs({ Y.MACHINE_THAIS, Y.MACHINE_DUNGEON }) do
	for x = m.from.x, m.to.x do
		for y = m.from.y, m.to.y do
			machine:position(Position(x, y, m.from.z))
		end
	end
end
machine:register()

local lion = Action()
function lion.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return Y.lionStatue(player, toPosition)
end
lion:position(Y.LION.west)
lion:position(Y.LION.east)
lion:register()

local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if toPosition == Y.SARCOPHAGUS then
		return Y.takePalette(player)
	elseif toPosition == Y.ALBUM_CHEST then
		return Y.takeAlbum(player)
	elseif toPosition == Y.GAUGE_PILE then
		return Y.takeGauge(player)
	elseif toPosition == Y.TUBE_CHEST then
		return Y.takeTube(player)
	end
	for _, pos in ipairs(Y.PAPERS) do
		if toPosition == pos then
			return Y.takePaper(player)
		end
	end
	return false
end
for _, pos in ipairs({ Y.SARCOPHAGUS, Y.ALBUM_CHEST, Y.GAUGE_PILE, Y.TUBE_CHEST }) do
	objects:position(pos)
end
for _, pos in ipairs(Y.PAPERS) do
	objects:position(pos)
end
objects:register()

-- The brighter copper valves on the Oramond pipes (EN: a new one after 5 minutes).
local valves = Action()
function valves.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local tile = Tile(toPosition)
	local valve = tile and tile:getItemById(Y.ITEM.valveObject)
	if not valve then
		Y.msg(player, "The valve on this pipe is too worn to be of any use.")
		return true
	end
	valve:remove()
	player:addItem(Y.ITEM.valve, 1)
	Y.msg(player, "You demount a copper valve from the pipe.")
	local where = Position(toPosition.x, toPosition.y, toPosition.z)
	addEvent(function()
		local t = Tile(where)
		if t and not t:getItemById(Y.ITEM.valveObject) then
			Game.createItem(Y.ITEM.valveObject, 1, where)
		end
	end, Y.VALVE_BACK * 1000)
	return true
end
for _, pos in ipairs(Y.VALVES) do
	valves:position(pos)
end
valves:register()

-- Palette and brushes on a blank paper; a picture on the album.
local palette = Action()
function palette.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if not target or type(target) ~= "userdata" or not target.getId or target:getId() ~= Y.ITEM.paper then
		Y.msg(player, "Use the palette and brushes on a blank paper.")
		return true
	end
	return Y.paint(player, target)
end
palette:id(Y.ITEM.palette)
palette:register()

local picture = Action()
function picture.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if not target or type(target) ~= "userdata" or not target.getId or target:getId() < Y.ITEM.albumFirst or target:getId() > Y.ITEM.albumFull then
		return false
	end
	return Y.fillAlbum(player, item, target)
end
for _, p in ipairs(Y.PICTURES) do
	picture:id(p.id)
end
picture:register()

-- The portals between the stages (our map: no destination; the script decides).
local portals = MoveEvent()
function portals.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	Y.enterPortal(player, position, fromPosition)
	return true
end
portals:type("stepin")
for _, pair in ipairs(Y.PORTALS) do
	portals:position(pair.a)
	portals:position(pair.b)
end
portals:register()

-- ===== Part 2: Zao to old Thais =====
local stageObjects = Action()
function stageObjects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if toPosition == Y.LOCO_CRATE then
		return Y.takeLoco(player)
	elseif toPosition == Y.BLACK_SKULL then
		return Y.takeBlackSkull(player)
	elseif toPosition == Y.WREATH_STUMP then
		return Y.takeWreath(player)
	elseif toPosition == Y.EGGS then
		return Y.takeFlask(player)
	elseif toPosition == Y.COIN_BARREL then
		return Y.takePlatinum(player)
	elseif toPosition == Y.IRON_WALL.pos then
		return Y.useIronWall(player)
	elseif toPosition == Y.CALCANEA_BODY then
		return Y.takeOncePerCharacter(player, "old-potion", Y.OLD_POTION, "You find an old health potion on the body.")
	end
	return Y.takeSkull(player, toPosition)
end
for _, pos in ipairs({ Y.LOCO_CRATE, Y.BLACK_SKULL, Y.WREATH_STUMP, Y.EGGS, Y.COIN_BARREL, Y.IRON_WALL.pos, Y.CALCANEA_BODY }) do
	stageObjects:position(pos)
end
for _, spot in ipairs(Y.SKULL_SPOTS) do
	stageObjects:position(spot.pos)
end
stageObjects:register()

local platinum = Action()
function platinum.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not toPosition or toPosition ~= Y.SLOT then
		return false
	end
	return Y.useSlot(player, item)
end
platinum:id(Y.PLATINUM)
platinum:register()

local wreath = Action()
function wreath.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or type(target) ~= "userdata" or not target.getId then
		return false
	end
	return Y.adornSkull(player, item, target)
end
wreath:id(Y.WREATH)
wreath:register()

local bridal = Action()
function bridal.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return Y.useBridalSkull(player)
end
bridal:id(Y.BRIDAL_SKULL)
bridal:register()

-- The blue fire (part 3) and the purple shortcut (after Lord Retro): our map gives them destinations.
local gates = MoveEvent()
function gates.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == Y.BLUE_FIRE then
		if Y.blueFire then
			return Y.blueFire(player, fromPosition)
		end
		player:teleportTo(fromPosition, true)
		Y.msg(player, "The blue flames do not let you pass yet.")
		return true
	end
	for _, s in ipairs(Y.SHORTCUTS) do
		if position == s.pos then
			if not Y.done(player) then
				player:teleportTo(fromPosition, true)
				Y.msg(player, "The forcefield does not let you pass yet.")
				return true
			end
			player:teleportTo(s.to)
			s.to:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	return true
end
gates:type("stepin")
gates:position(Y.BLUE_FIRE)
for _, s in ipairs(Y.SHORTCUTS) do
	gates:position(s.pos)
end
gates:register()

local startup = GlobalEvent("FamilyTwentyFiveStartup")
function startup.onStartup()
	if not enabled() then
		return true
	end
	local cleared = 0
	for _, pos in ipairs({ Y.BLUE_FIRE, Y.SHORTCUTS[1].pos, Y.SHORTCUTS[2].pos }) do
		local tile = Tile(pos)
		for _, it in ipairs(tile and tile:getItems() or {}) do
			if it:isTeleport() then
				it:setDestination(Position(0, 0, 0)) -- the move event decides
				cleared = cleared + 1
			end
		end
	end
	logger.info("[Family] 25 Years of Tibia: {} forcefields under script control", cleared)
	return true
end
startup:register()
