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
--
-- Part 2 (2026-12-05): Till Death Do Us Part, Player vs. Player, Journey Onwards.
--   * Zao: the crate next to the arrival (our map 33558,31004,11) gives a wind-up loco every 20 hours, also after the
--     quest (BR). Yalahar: the black skull (33552,31039,11) until the quest is done (BR), the bridal wreath from the tree
--     stump (33564,31032,11); the wreath on the black skull makes a bridal black skull, which shows hearts every 30 s
--     (EN messages). Svargrond: the flask with paint from the eggs (33487,31044,11) for the three baby seals (EN: "paint
--     3 of them"; it opens nothing), the floating green flask in the water gives a blank paper (EN/BR). Liberty Bay: an
--     obsidian knife on the dragon (33463,31027,11) and a blessed wooden stake on the vampire (33496,31011,11) give,
--     between them, demon dust, green dragon leather, hardened bone, lizard leather, minotaur leather, a perfect
--     behemoth fang and vampire dust (BR list; which tool gives which, and once per character, ours).
--   * The portal out of Liberty Bay costs 5 soul points each time (EN, with its message); the portal from Ankrahmun to
--     Darashia needs the five regular blessings (BR/EN); the portal from Venore to Edron needs a promotion (BR/EN) and
--     the six skulls (EN: "once you have all the skulls"; they are rewards, BR, so they stay with you).
--   * Venore skulls (BR squares): green in the barrel, red in the dead human, yellow in the box, white in the coffin,
--     orange in the pile of bones; two more blank papers (Darashia chest, Venore box).
--   * Kazordoon: the commemorative platinum coin from the barrel (33433,31065,13) into the insertion slot (33468,31056,13)
--     opens the iron wall (33476,31057,13) to the portal to old Thais (BR/EN).
--   * Calcanea (through Frodo's forcefield, already on our map): the old health potion from the dead human (33408,31021,11;
--     EN one square south), once per character (ours).
--   * The blue fire of old Thais (33449,31015,14) leads to MUD (part 3: family_twenty_five_retro.lua); the purple shortcut forcefields (33416,31008,14
--     and 33495,31018,8, our map gives them destinations) open only after Lord Retro (BR/EN).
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

-- Blank paper (BR/EN spots).
Y.PAPERS = {
	Position(33472, 31044, 11), -- the floating green flask (Svargrond)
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
	{ a = Position(33490, 31012, 11), b = Position(33463, 30999, 12) }, -- Liberty Bay -> Tiquanda (Player vs. Player): 5 soul
	{ a = Position(33547, 31058, 12), b = Position(33523, 31062, 12) }, -- Ankrahmun -> Darashia: five blessings
	{ a = Position(33410, 31029, 12), b = Position(33448, 31006, 13) }, -- Venore -> Edron (Journey Onwards): promotion, skulls
	{ a = Position(33476, 31067, 13), b = Position(33384, 31064, 14) }, -- Kazordoon -> old Thais
}
Y.PORTAL_QUESTLINE = { [1] = 3, [2] = 4, [3] = 6, [4] = 7, [5] = 8, [6] = 9, [7] = 10 }
Y.SOUL_COST = 5 -- EN
Y.BLESSINGS = { 2, 3, 4, 5, 6 } -- the five regular blessings
Y.SKULLS = { 37335, 37341, 37338, 37339, 37337, 37340 } -- black, green, red, yellow, white, orange

Y.LOCO_CRATE = Position(33558, 31004, 11)
Y.LOCO = 37398
Y.LOCO_COOLDOWN = 20 * 60 * 60 -- BR
Y.BLACK_SKULL = Position(33552, 31039, 11)
Y.WREATH_STUMP = Position(33564, 31032, 11)
Y.WREATH, Y.BRIDAL_SKULL = 37336, 37342
Y.EGGS = Position(33487, 31044, 11)
Y.PAINT_FLASK = 7253
Y.SEALS = { Position(33493, 31066, 11), Position(33503, 31044, 11), Position(33509, 31054, 11) }
Y.SEAL, Y.SEAL_PAINTED = 7178, 7252
Y.BOTTLE = Position(33472, 31044, 11)
Y.DRAGON_CORPSE, Y.VAMPIRE_CORPSE = Position(33463, 31027, 11), Position(33496, 31011, 11)
Y.KNIFE, Y.STAKE = 5908, 5942
Y.KNIFE_LOOT = { 5877, 5876, 5878, 5925, 5893 } -- green dragon leather, lizard and minotaur leather, hardened bone, behemoth fang
Y.STAKE_LOOT = { 5905, 5906 } -- vampire dust, demon dust
Y.SKULL_SPOTS = {
	{ pos = Position(33477, 31036, 12), id = 37341, text = "a green skull in the barrel" },
	{ pos = Position(33459, 31063, 12), id = 37338, text = "a red skull on the dead human" },
	{ pos = Position(33434, 31053, 12), id = 37339, text = "a yellow skull in the box" },
	{ pos = Position(33420, 31056, 12), id = 37337, text = "a white skull in the coffin" },
	{ pos = Position(33407, 31035, 12), id = 37340, text = "an orange skull among the bones" },
}
Y.COIN_BARREL = Position(33433, 31065, 13)
Y.PLATINUM = 37410
Y.SLOT = Position(33468, 31056, 13)
Y.IRON_WALL = { pos = Position(33476, 31057, 13), north = Position(33476, 31056, 13), south = Position(33476, 31058, 13) }
Y.CALCANEA_BODY = Position(33408, 31021, 11)
Y.OLD_POTION = 37708
Y.BLUE_FIRE = Position(33449, 31015, 14)
Y.SHORTCUTS = {
	{ pos = Position(33416, 31008, 14), to = Position(33496, 31018, 8) },
	{ pos = Position(33495, 31018, 8), to = Position(33416, 31009, 14) },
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
			elseif i == 4 then -- EN: 5 soul points each time
				if player:getSoul() < Y.SOUL_COST then
					return nil, "Your soul is too weak to venture further into Tibia's past."
				end
				player:addSoul(-Y.SOUL_COST)
				msg(player, "Venturing forth into Tibia's past only costs you a small part of your soul. Go for it!") -- EN
			elseif i == 5 then
				for _, b in ipairs(Y.BLESSINGS) do
					if not player:hasBlessing(b) then
						return nil, "Only those protected by the five blessings may pass this portal."
					end
				end
			elseif i == 6 then
				if not player:isPromoted() then
					return nil, "Only promoted adventurers may pass this portal."
				end
				for _, id in ipairs(Y.SKULLS) do
					if player:getItemCount(id) < 1 then
						return nil, "The portal does not let you pass. You need the black, green, red, yellow, white and orange skulls."
					end
				end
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
	if step and Y.PORTAL_QUESTLINE[step] then
		Y.raise(player, Y.PORTAL_QUESTLINE[step])
	end
	if step == 1 then
		if player.addTitle then
			player:addTitle(92) -- Time Traveller (BR: on passing this portal)
		end
	elseif step == 2 then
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

-- ===== Part 2 objects =====
function Y.takeLoco(player)
	local kv = Y.kv(player)
	local now = os.time()
	if now - (kv:get("loco-time") or 0) < Y.LOCO_COOLDOWN then
		msg(player, "The crate is empty.")
		return true
	end
	kv:set("loco-time", now)
	player:addItem(Y.LOCO, 1)
	msg(player, "You find a wind-up loco in the crate.")
	return true
end

function Y.takeBlackSkull(player)
	if Y.done(player) then
		msg(player, "The skull does not move.")
		return true
	end
	return giveOnce(player, Y.SKULLS[1], "You take the black skull.", "You already carry a black skull.")
end

function Y.takeWreath(player)
	return giveOnce(player, Y.WREATH, "You find a bridal wreath in the tree stump.")
end

function Y.takeFlask(player)
	return giveOnce(player, Y.PAINT_FLASK, "You find a flask with paint in the nest.")
end

function Y.takeOncePerCharacter(player, key, id, text)
	local kv = Y.kv(player)
	if kv:get(key) then
		msg(player, "You find nothing else.")
		return true
	end
	kv:set(key, true)
	player:addItem(id, 1)
	msg(player, text)
	return true
end

function Y.takeSkull(player, pos)
	for _, spot in ipairs(Y.SKULL_SPOTS) do
		if spot.pos == pos then
			return giveOnce(player, spot.id, "You find " .. spot.text .. ".", "You already carry this skull.")
		end
	end
	return false
end

function Y.takePlatinum(player)
	if Y.kv(player):get("slot-paid") then
		msg(player, "The barrel is empty.")
		return true
	end
	return giveOnce(player, Y.PLATINUM, "You find a commemorative platinum coin in the barrel.")
end

function Y.useSlot(player, item)
	if item:getId() ~= Y.PLATINUM then
		return false
	end
	item:remove(1)
	Y.kv(player):set("slot-paid", true)
	Y.SLOT:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	msg(player, "The coin rattles down the slot. Somewhere a mechanism clicks.")
	return true
end

function Y.useIronWall(player)
	local pos = player:getPosition()
	if pos.y > Y.IRON_WALL.pos.y then
		player:teleportTo(Y.IRON_WALL.north)
	elseif Y.kv(player):get("slot-paid") then
		player:teleportTo(Y.IRON_WALL.south)
	else
		msg(player, "The iron wall does not move. There is a slot in the wall to the west.")
		return true
	end
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

-- The flask with paint on a baby seal of the dungeon (EN; upstream's Ice Islands script calls this first).
function Y.paintSeal(player, target, toPosition)
	if not Y.enabled() or not target or not target.getId or target:getId() ~= Y.SEAL or not Y.inDungeon(toPosition) then
		return false
	end
	target:transform(Y.SEAL_PAINTED)
	toPosition:sendMagicEffect(CONST_ME_GREEN_RINGS)
	player:say("You painted a baby seal.", TALKTYPE_MONSTER_SAY) -- upstream's Ice Islands line
	local where = Position(toPosition.x, toPosition.y, toPosition.z)
	addEvent(function()
		local tile = Tile(where)
		local seal = tile and tile:getItemById(Y.SEAL_PAINTED)
		if seal then
			seal:transform(Y.SEAL)
		end
	end, 30 * 1000)
	return true
end

-- Obsidian knife on the dragon, blessed wooden stake on the vampire (BR; skinning.lua calls this first).
function Y.skinCorpse(player, item, toPosition)
	if not Y.enabled() or not toPosition or not Y.inDungeon(toPosition) then
		return false
	end
	local loot, key
	if item:getId() == Y.KNIFE and toPosition == Y.DRAGON_CORPSE then
		loot, key = Y.KNIFE_LOOT, "corpse-dragon"
	elseif item:getId() == Y.STAKE and toPosition == Y.VAMPIRE_CORPSE then
		loot, key = Y.STAKE_LOOT, "corpse-vampire"
	else
		return false
	end
	local kv = Y.kv(player)
	if kv:get(key) then
		msg(player, "There is nothing left to take.")
		return true
	end
	kv:set(key, true)
	for _, id in ipairs(loot) do
		player:addItem(id, 1)
	end
	toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	msg(player, "The memory of the creature leaves you a few precious remains.")
	return true
end

function Y.adornSkull(player, wreath, skull)
	if skull:getId() ~= Y.SKULLS[1] then
		return false
	end
	wreath:remove(1)
	skull:transform(Y.BRIDAL_SKULL)
	player:getPosition():sendMagicEffect(CONST_ME_HEARTS)
	msg(player, "You adorn the black skull with the bridal wreath. It seems to like it. It looks considerably happier at least.") -- EN/BR
	return true
end

function Y.useBridalSkull(player)
	local kv = Y.kv(player)
	local now = os.time()
	if now - (kv:get("bridal-time") or 0) < 30 then -- EN
		return true
	end
	kv:set("bridal-time", now)
	player:getPosition():sendMagicEffect(CONST_ME_HEARTS)
	msg(player, "The black skull still loves its bridal wreath. So cute.") -- EN
	return true
end

-- Quest log (texts ours).
function Y.describe(player)
	local q = Y.get(player)
	if q >= 20 then
		return "You defeated Lord Retro in his game of four rooms and earned the Formal Dress outfit. His treasure may hold a brass button and a decorative plume for its addons. The purple forcefields now take you between old Thais and the werelions."
	elseif q >= 11 then
		return "MUD sent you to Lord Retro's lever room. Pull the lever with your team in the lanes. Keep your counter low next to the Community Manager and play through Rookgaard, Thais castle, the Demon Oak and Ferumbras' Citadel."
	elseif q >= 10 then
		return "You reached the old Thais of Tibia's past. Frodo's forcefield leads to Calcanea, the last picture of your album. Fill the album; then the blue fire in the north-east of old Thais leads on."
	elseif q == 9 then
		return "In the Kazordoon area, a barrel holds a commemorative platinum coin. Put it into the slot west of the iron wall, then use the wall; the portal behind it leads to old Thais."
	elseif q == 8 then
		return "Gather the skulls of Venore: green in a barrel, red on a dead human, yellow in a box, white in a coffin and orange among bones. With all six skulls and a promotion, the portal to the north leads on."
	elseif q == 7 then
		return "Walk through the jungle and the desert. The portal in the south only lets those with the five blessings pass."
	elseif q == 6 then
		return "The crate next to you holds a wind-up loco. Take the black skull of the Yalahar area and look for a bridal wreath. The portal in the Liberty Bay area costs a little of your soul each time."
	elseif q >= 5 then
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
