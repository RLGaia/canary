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
