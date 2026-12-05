-- Gaia Family server: 25 Years of Tibia Quest (ours, 2026-12-05). Upstream v3.6.1 has the Time Travel Dungeon on the
-- map (the six stages under Nostalgia, floors 8-14, with their objects and portals), its Memory creatures and spawns,
-- and a time machine script that only moves you back and forth (forgotten_knowledge/actions_time_machine.lua). It
-- has no quest: the portals have no destination, no object gives anything, NPC MUD, Lord Retro and his rooms are
-- missing. Rodrigo (2026-12-05): three parts, our own rooms for Lord Retro, family numbers for the fight.
--
-- Sources: TibiaWiki BR backup "25 Years of Tibia Quest" (steps, positions), "Formal Dress Outfits Quest", item and
-- creature pages; TibiaWiki EN "25 Years of Tibia Quest/Spoiler", item pages (ids, Time Machine, picture spots).
--
-- Part 1 (2026-12-05): the time machine, Journey Backwards, Take a Picture! and Back and Forth.
--   * The time machine under the north-east tower of Thais takes you to the dungeon and back (EN/BR). Once you reach
--     the Oramond area it is broken (EN): use a bronze gear wheel, a copper valve, a calibrated indicator gauge and a
--     glass tube on it, in any order, to repair it (EN/BR).
--   * The lion statue lets you through its wall only with a white silk flower (EN/BR).
--   * Palette and brushes from the sarcophagus (BR 33524,31035,8), the half empty picture album from the brass-shod
--     chest (BR 33539,31026,8). Blank paper from 8 spots in the dungeon; all spots share one cooldown per character
--     (EN: 2 minutes; BR: 3 minutes - EN's "per-character" text is the more specific one).
--   * Pictures (EN/BR): palette and brushes on a blank paper near a picture spot paints that spot's picture; a
--     picture used on the album fills it if it is the one the album asks for next (the album's own text, items.xml).
--     Order: Falcon banner, Halls of Hope, Adventurers' Guild, Colossus, Carlin bank, Venore, Ab'Dendriel, Calcanea.
--     The Colossus picture gives First Achievement (BR).
--   * The first portal gives the title Time Traveller (BR).
--   * A hoe on the golden quartzes of the Krailos area gives a Tibia Coin every 10 minutes until the quest is done
--     (EN/BR); the portal to the Oramond area takes it the first time you pass (EN).
--   * Copper valves from the brighter valves on the Oramond pipes (EN: a new one 5 minutes later), the calibrated
--     indicator gauge from the pile of rubbish (BR 33489,31032,10), the glass tube from the chest (BR 33476,31001,10).
--   * The portals between the stages lead to the next stage and back (our map: the portals have no destination; each
--     leads to the square south of its partner, ours).
-- Ours: the messages not quoted, the squares you arrive on, how close you must stand to paint (3 squares), a second
-- palette/album/gauge/tube only when you carry none, the lion statue on the far side letting you back without the
-- flower.
Family = Family or {}
Family.twentyFiveYears = true

FamilyTwentyFive = FamilyTwentyFive or {}
local Y = FamilyTwentyFive
Y.S = Storage.Quest.U12_80.TwentyFiveYears

Y.ITEM = {
	flower = 34008, -- white silk flower
	palette = 37313,
	paper = 2813,
	albumFirst = 37303, albumFull = 37311, -- 37303-37310: one missing picture less each
	coin = 37317, -- Tibia Coin (item)
	hoe = 3455,
	quartz = 37318, -- the golden quartzes of the dungeon (our map)
	gear = 21755, valve = 21758, gauge = 21757, tube = 21766,
	valveObject = 21792,
}

-- The album asks for the pictures in this order (items.xml texts of 37303-37310).
Y.PICTURES = {
	{ id = 37312, name = "the Falcon banner", spots = { Position(33546, 30993, 9) } },
	{ id = 37321, name = "the Halls of Hope", spots = { Position(32332, 32089, 7), Position(32332, 32090, 7) } }, -- BR, EN
	{ id = 37333, name = "the Adventurers' Guild", spots = { Position(32200, 32295, 7), Position(32200, 32294, 7) } },
	{ id = 37334, name = "the Colossus", spots = { Position(32589, 31915, 0), Position(32591, 31912, 0) } },
	{ id = 37406, name = "the Carlin bank", spots = { Position(32326, 31783, 7), Position(32325, 31783, 7) } },
	{ id = 37409, name = "Venore's statue", spots = { Position(32955, 32036, 2), Position(32954, 32038, 2) } },
	{ id = 37407, name = "an elven house", spots = { Position(32643, 31691, 7), Position(32643, 31693, 7) } },
	{ id = 37408, name = "Calcanea", spots = { Position(33407, 31027, 11), Position(33413, 31029, 11) } },
}
Y.PAINT_RANGE = 3 -- ours

Y.MACHINE_THAIS = { from = Position(32429, 32164, 8), to = Position(32431, 32167, 8), arrival = Position(32430, 32167, 8) }
Y.MACHINE_DUNGEON = { from = Position(33452, 31027, 8), to = Position(33454, 31030, 8), arrival = Position(33453, 31030, 8) }
Y.PARTS = { [21755] = "gear", [21758] = "valve", [21757] = "gauge", [21766] = "tube" }

Y.LION = {
	west = Position(33516, 31043, 8), east = Position(33521, 31043, 8),
	westSide = Position(33517, 31045, 8), eastSide = Position(33519, 31045, 8),
}
Y.SARCOPHAGUS = Position(33524, 31035, 8)
Y.ALBUM_CHEST = Position(33539, 31026, 8)
Y.GAUGE_PILE = Position(33489, 31032, 10)
Y.TUBE_CHEST = Position(33476, 31001, 10)
Y.VALVES = { Position(33475, 31046, 10), Position(33482, 31046, 10) } -- our map (EN: one square south-east of each)
Y.VALVE_BACK = 5 * 60 -- EN

-- Blank paper (BR/EN spots; the floating bottle of the Svargrond area follows in part 2).
Y.PAPERS = {
	Position(33565, 31028, 8), -- the coffin with the blue flower
	Position(33548, 31051, 9), -- the tree trunk
	Position(33516, 30994, 10), -- the drawers (Roshamuul)
	Position(33578, 31008, 10), -- the blue chest (Fiehonja)
	Position(33507, 31048, 12), -- the chest (Darashia)
	Position(33432, 31063, 12), -- the box (Venore)
	Position(33458, 31013, 13), -- the drawers (Edron)
}
Y.PAPER_COOLDOWN = 2 * 60 -- EN (BR: 3 minutes)
Y.COIN_COOLDOWN = 10 * 60 -- EN/BR
Y.DUNGEON = { from = Position(33340, 30940, 8), to = Position(33720, 31140, 15) }

-- The portals of the dungeon (our map, item 35502 without destination): each pair links two stages.
Y.PORTALS = {
	{ a = Position(33547, 30998, 8), b = Position(33526, 31014, 9) }, -- Kilmaresh -> Secret Library (Take a Picture!)
	{ a = Position(33465, 31039, 9), b = Position(33464, 31054, 10) }, -- Krailos -> Oramond (Back and Forth): Tibia Coin
	{ a = Position(33570, 30993, 10), b = Position(33564, 31000, 11) }, -- Fiehonja -> Zao (Till Death Do Us Part)
}

function Y.enabled()
	return Family.twentyFiveYears == true
end

function Y.get(player)
	return math.max(0, player:getStorageValue(Y.S.Questline))
end

function Y.raise(player, value)
	if Y.get(player) < value then
		player:setStorageValue(Y.S.Questline, value)
	end
end

function Y.kv(player)
	return player:kv():scoped("family-twenty-five")
end

local function inBox(pos, from, to)
	return pos.x >= from.x and pos.x <= to.x and pos.y >= from.y and pos.y <= to.y and pos.z >= from.z and pos.z <= to.z
end
Y.inBox = inBox

function Y.inDungeon(pos)
	return inBox(pos, Y.DUNGEON.from, Y.DUNGEON.to)
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end
Y.msg = msg

function Y.albumIndex(player)
	for id = Y.ITEM.albumFirst, Y.ITEM.albumFull do
		if player:getItemCount(id) > 0 then
			return id - Y.ITEM.albumFirst + 1, id
		end
	end
end

function Y.done(player)
	return Y.get(player) >= 20 -- Lord Retro defeated (part 3)
end

-- ===== The time machine =====
function Y.machineAt(pos)
	if inBox(pos, Y.MACHINE_THAIS.from, Y.MACHINE_THAIS.to) then
		return "thais"
	elseif inBox(pos, Y.MACHINE_DUNGEON.from, Y.MACHINE_DUNGEON.to) then
		return "dungeon"
	end
end

function Y.broken(player)
	local kv = Y.kv(player)
	return kv:get("machine-broken") == true and kv:get("machine-repaired") ~= true
end

function Y.useMachine(player, pos)
	local where = Y.machineAt(pos)
	if not where then
		return false
	end
	if where == "thais" then
		Y.raise(player, 1)
		player:teleportTo(Y.MACHINE_DUNGEON.arrival)
	else
		if Y.broken(player) then
			msg(player, "The time machine is broken. Some of its parts are missing.")
			return true
		end
		player:teleportTo(Y.MACHINE_THAIS.arrival)
	end
	player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	msg(player, "The mechanism takes you back in time.") -- upstream line
	return true
end

-- A part used on the broken machine (EN/BR: the four parts in any order).
function Y.mountPart(player, item, toPosition)
	if Y.machineAt(toPosition) ~= "dungeon" then
		return false
	end
	local name = Y.PARTS[item:getId()]
	if not name then
		return false
	end
	local kv = Y.kv(player)
	if not Y.broken(player) then
		msg(player, "The time machine works. It does not need this.")
		return true
	end
	if kv:get("part-" .. name) then
		msg(player, "This part is already in place.")
		return true
	end
	item:remove(1)
	kv:set("part-" .. name, true)
	toPosition:sendMagicEffect(CONST_ME_ENERGYAREA)
	for part in pairs({ gear = 1, valve = 1, gauge = 1, tube = 1 }) do
		if not kv:get("part-" .. part) then
			msg(player, "You fit the part into the time machine. It still needs more.")
			return true
		end
	end
	kv:set("machine-repaired", true)
	Y.raise(player, 5)
	msg(player, "The time machine hums again. It can take you back to Thais.")
	return true
end

-- ===== The portals =====
local function arrival(portal)
	return Position(portal.x, portal.y + 1, portal.z)
end

-- Returns where a portal leads for this player, or nil and a reason.
function Y.portalTarget(player, pos)
	for i, pair in ipairs(Y.PORTALS) do
		if pos == pair.b then
			return arrival(pair.a)
		elseif pos == pair.a then
			if i == 2 then -- the Tibia Coin (EN: taken the first time)
				local kv = Y.kv(player)
				if not kv:get("coin-paid") then
					if player:getItemCount(Y.ITEM.coin) < 1 then
						return nil, "The portal does not let you pass. It seems to want something precious."
					end
					player:removeItem(Y.ITEM.coin, 1)
					kv:set("coin-paid", true)
					msg(player, "The Tibia Coin vanishes as you step through.")
				end
			elseif i == 3 and not Y.kv(player):get("machine-repaired") then
				return nil, "The portal flickers. Repair the time machine first."
			end
			return arrival(pair.b), i
		end
	end
end

function Y.enterPortal(player, pos, fromPosition)
	local to, step = Y.portalTarget(player, pos)
	if not to then
		player:teleportTo(fromPosition, true)
		if step then
			msg(player, step)
		end
		return
	end
	player:teleportTo(to)
	to:sendMagicEffect(CONST_ME_TELEPORT)
	if step == 1 then
		Y.raise(player, 3)
		if player.addTitle then
			player:addTitle(92) -- Time Traveller (BR: on passing this portal)
		end
	elseif step == 2 then
		Y.raise(player, 4)
		local kv = Y.kv(player)
		if not kv:get("machine-broken") then
			kv:set("machine-broken", true)
			msg(player, "Far behind you, the time machine falls silent. It will need repairs before it takes you back.")
		end
	end
end

-- ===== Objects =====
function Y.lionStatue(player, pos)
	if pos == Y.LION.west then
		if player:getItemCount(Y.ITEM.flower) < 1 then
			msg(player, "The lion statue watches you. It seems to want an offering of the Lion's Rock.")
			return true
		end
		Y.raise(player, 2)
		player:teleportTo(Y.LION.eastSide)
	else
		player:teleportTo(Y.LION.westSide)
	end
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

local function giveOnce(player, id, text, already)
	if player:getItemCount(id) > 0 then
		msg(player, already or "You already have what you found here.")
		return true
	end
	player:addItem(id, 1)
	msg(player, text)
	return true
end

function Y.takePalette(player)
	return giveOnce(player, Y.ITEM.palette, "You find a palette and brushes in the sarcophagus.")
end

function Y.takeAlbum(player)
	if Y.albumIndex(player) then
		msg(player, "The chest is empty.")
		return true
	end
	player:addItem(Y.ITEM.albumFirst, 1)
	msg(player, "You find a half empty picture album in the chest.")
	return true
end

function Y.takeGauge(player)
	return giveOnce(player, Y.ITEM.gauge, "You find a calibrated indicator gauge in the rubbish.")
end

function Y.takeTube(player)
	return giveOnce(player, Y.ITEM.tube, "You find a glass tube in the chest.")
end

function Y.takePaper(player)
	local kv = Y.kv(player)
	local now = os.time()
	local last = kv:get("paper-time") or 0
	if now - last < Y.PAPER_COOLDOWN then
		msg(player, "You find nothing here right now.")
		return true
	end
	kv:set("paper-time", now)
	player:addItem(Y.ITEM.paper, 1)
	msg(player, "You find a blank paper.")
	return true
end

-- A hoe on the golden quartzes of the dungeon (EN/BR): a Tibia Coin every 10 minutes until the quest is done.
function Y.useHoe(player, target, toPosition)
	if not Y.enabled() or not target or not target.getId or target:getId() ~= Y.ITEM.quartz or not Y.inDungeon(toPosition) then
		return false
	end
	toPosition:sendMagicEffect(CONST_ME_POFF)
	if Y.done(player) then
		msg(player, "You dig, but find nothing.")
		return true
	end
	local kv = Y.kv(player)
	local now = os.time()
	if now - (kv:get("coin-time") or 0) < Y.COIN_COOLDOWN then
		msg(player, "You dig, but find nothing.")
		return true
	end
	kv:set("coin-time", now)
	player:addItem(Y.ITEM.coin, 1)
	msg(player, "You dig up a Tibia Coin!")
	return true
end

-- Palette and brushes on a blank paper (EN/BR).
function Y.paint(player, paper)
	local pos = player:getPosition()
	for _, picture in ipairs(Y.PICTURES) do
		for _, spot in ipairs(picture.spots) do
			if pos.z == spot.z and math.abs(pos.x - spot.x) <= Y.PAINT_RANGE and math.abs(pos.y - spot.y) <= Y.PAINT_RANGE then
				if paper:getCount() > 1 then -- a stack of papers: paint one
					paper:remove(1)
					player:addItem(picture.id, 1)
				else
					paper:transform(picture.id)
				end
				pos:sendMagicEffect(CONST_ME_MAGIC_GREEN)
				msg(player, "You paint a picture of " .. picture.name .. ".")
				return true
			end
		end
	end
	msg(player, "There is nothing here worth painting.")
	return true
end

-- A picture used on the album (EN/BR: it must be the one the album asks for next).
function Y.fillAlbum(player, picture, album)
	local index = album:getId() - Y.ITEM.albumFirst + 1
	local wanted = Y.PICTURES[index]
	if not wanted or album:getId() >= Y.ITEM.albumFull then
		msg(player, "The album is already full.")
		return true
	end
	if picture:getId() ~= wanted.id then
		msg(player, "This picture does not belong on the next empty page. Look at the album to see which one is missing.")
		return true
	end
	picture:remove(1)
	album:transform(album:getId() + 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	if wanted.id == 37334 then
		player:addAchievement("First Achievement") -- BR
	end
	if album:getId() == Y.ITEM.albumFull then
		msg(player, "The picture album is complete.")
	else
		msg(player, "You put the picture into the album.")
	end
	return true
end

-- Quest log (texts ours).
function Y.describe(player)
	local q = Y.get(player)
	if q >= 5 then
		return "The time machine works again. The portal in the Fiehonja area leads further into Tibia's past. Fill your picture album: look at it to see which picture it misses next, paint it with palette and brushes on a blank paper near that place and use the picture on the album."
	elseif q == 4 then
		return "The time machine broke. Repair it with a bronze gear wheel (the golems carry them), a copper valve from the brighter valves on the pipes, the calibrated indicator gauge from the pile of rubbish and the glass tube from the chest to the north."
	elseif q == 3 then
		return "Paint the Falcon banner with your palette and brushes on a blank paper and put the picture into your album. Dig up a Tibia Coin from the golden quartzes with a hoe: the portal in the south of the Krailos area wants one."
	elseif q == 2 then
		return "Take the palette and brushes from the sarcophagus and the picture album from the brass-shod chest. Blank papers are hidden all along the way. Then find the portal in the pool to the north."
	elseif q >= 1 then
		return "A time machine under the north-east tower of Thais took you into Tibia's past. Bring a white silk flower: the lion statue lets only those who carry one pass."
	end
	return ""
end
