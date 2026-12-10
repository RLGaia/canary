-- Gaia Family server: Opticording Sphere Quest (Quest Roadmap #35), part 1 (2026-12-08): the Opticording Sphere, the
-- five visions, the five walls of testimony, the Opticorder Forge, "Marionettes", the Mysterious Metal Egg.
-- Rodrigo (2026-12-08): four parts, all 30 rooms of the Supreme Cube, the wiki requirements kept, exactly two players
-- where Tibia needs two; own rooms where the map lacks them (tools/family/otbm/opticording_rooms.py).
--
-- Upstream Canary v3.6.1 had only the Mysterious Ornate Chest NPC without dialogue, a metal egg that never opens and
-- some creatures. Our map has the Ab'Dendriel Planegazer site (32672-32679,31601-31610,8: torch bearers, skull, the
-- chest NPC, the crate square, the books) but not the Kazordoon one (ours, floor 9 east of the flooded tunnel).
--
-- Sources: TibiaWiki BR backup "Opticording Sphere Quest" (every step, the seven spots, the chest's questions,
-- "Accepted.", the forge lines and messages, "Marionettes"), TibiaWiki EN "Opticording Sphere Quest/Spoiler" (the
-- torch bearers, the crate, the spots, the floor order "walking diagonally", the messages, 24 h for a new sphere)
-- and item pages (ids, the parchment's text, the compass message), the book pages (texts).
--
--   * Ab'Dendriel: shovel the stone pile south of the fruit store (32682,31604,7), go down. Light the northern torch
--     bearer of the chamber's east wall (32679,31607), then use the southern one (32679,31609): the wall between them
--     opens (2 minutes, ours); the southern one opens it from inside too (EN). The crate in the south-west corner
--     gives an opticording sphere (EN: 24 h). The skull in the chamber opens the way north to the chest (BR); the
--     torch bearer west of the chest opens it from that side (EN).
--   * Use the sphere at the seven spots (BR; within 3 squares, ours): Ab'Dendriel temple (Garsharak), Horestis Tomb
--     (Zoralurk), three in Venore (Zathroth), the Gnomegate mushroom gardens (Ferumbras), Fiehonja (QJ-((). The order
--     of the five places is the order of the walls; Venore counts at its first spot (ours: BR asks for all seven
--     spots, EN treats Venore as one vision).
--   * The chest: hi -> "What veils the <first..fifth> wall of testimony." -> the place's name in that order (BR).
--   * Kazordoon (ours): walk the four engraved squares in the stone tablet's order (sun, burning hand, snake, nothing,
--     nothing again); the wall opens (2 minutes, ours). The Opticorder Forge: hi -> "isolated cradle"; then use the
--     forge with the sphere: it becomes an aligned opticording sphere (item 19392, ours by its description).
--   * The chest: hi -> "Marionettes" (BR/EN) -> use the chest: a mysterious metal egg; use the egg: an Opticompass
--     Sphere and a rolled-up parchment (EN).
FamilyOpticording = FamilyOpticording or {}
local O = FamilyOpticording
Family = Family or {}
Family.opticording = true

O.S = Storage.Quest.U10_10.OpticordingSphere
local P = function(x, y, z)
	return Position(x, y, z)
end

O.ITEM = {
	sphere = 19063,
	aligned = 19392,
	complete = 23572,
	egg = 19065,
	egg2 = 22739,
	openEgg = 19066,
	compass = 22707,
	parchment = 22706,
	chest = 19068,
	crate = 19079,
	forge = 19388,
	forgeLit = 19389,
	torch = 19080,
	northTorch = 2942,
	northTorchLit = 2943,
	skull = 19081,
	wallH = 1546,
	wallV = 1545,
	wallDoor = 1548,
	book = 2824,
	document = 637,
}
O.OBJECT_AID = 48831
O.EXIT_AID = 48830
O.OPEN_TIME = 2 * 60 -- ours
O.CRATE_TIME = 24 * 60 * 60 -- EN
O.SPOT_RANGE = 3 -- ours

O.P1 = {
	crate = P(32674, 31610, 8),
	northTorch = P(32679, 31607, 8),
	southTorch = P(32679, 31609, 8),
	door = P(32679, 31608, 8),
	chamber = { from = P(32673, 31605, 8), to = P(32678, 31610, 8) },
	skull = P(32673, 31605, 8),
	chestTorch = P(32672, 31602, 8),
	chestWall = P(32675, 31604, 8),
	chest = P(32675, 31601, 8),
	firstBook = P(32675, 31608, 8),
	-- Kazordoon (ours)
	tiles = { sun = P(32579, 32011, 9), hand = P(32580, 32012, 9), snake = P(32579, 32013, 9), nothing = P(32578, 32012, 9) },
	entrance = P(32583, 32013, 9),
	innerTorch = P(32583, 32015, 9),
	forge = P(32595, 32006, 9),
	block = P(32598, 32011, 9),
	table = P(32586, 32007, 9),
}
local R1 = O.P1
O.WALK = { "sun", "hand", "snake", "nothing", "nothing" } -- "The sun with its burning grasp devours the nothingness twice."

-- The seven spots (BR; EN for the second square) and their visions.
O.SPOTS = {
	{ vision = "abdendriel", pos = { P(32732, 31633, 7), P(32731, 31636, 7) } },
	{ vision = "horestis", pos = { P(33006, 32751, 8), P(33005, 32749, 8) } },
	{ vision = "venore", pos = { P(32976, 32044, 5), P(32975, 32045, 5) } },
	{ vision = "venore", pos = { P(32898, 32092, 6), P(32897, 32089, 6) } },
	{ vision = "venore", pos = { P(32898, 32136, 6), P(32897, 32140, 6) } },
	{ vision = "gnomebase", pos = { P(32972, 31880, 11), P(32971, 31880, 11) } },
	{ vision = "fiehonja", pos = { P(33463, 31177, 11) } },
}
O.ANSWER = {
	abdendriel = { "garsharak" },
	horestis = { "zoralurk" },
	venore = { "zathroth" },
	gnomebase = { "ferumbras" },
	fiehonja = { "qj-((" },
}
O.ORDINAL = { "first", "second", "third", "fourth", "fifth" }

O.MSG = {
	nothing = "Nothing happens except... no, absolutely nothing is happening at all.", -- BR/EN
	bright = "Suddenly, the opticording sphere emits an extremely bright light. It seems something inside the sphere has changed.", -- BR/EN
	glow = "The sphere shows a faint glow. You seem to recognise several words: 'Manipulated from above, dancing on a string.'", -- BR/EN
	aligned = "You seem to recognise several words: 'Key mechanism adjusted' and 'Opticorder key mechanism adjusted. Password required.'", -- EN
	forge1 = "The device fits into the recess just perfectly. A lock clicks and two strange mechanical arms begin to fiddle with the device.", -- BR
	forge2 = "After several seconds the fires of the forge die down and the device gets released from the contraption.", -- BR
	compass = "The needle spins inside the compass.", -- EN
	parchment = "°°°°°'''''°'''°°", -- EN (BR: 11111011100)
}

-- Questline: 1 sphere, 2 visions, 3 walls, 4 forge activated, 5 aligned, 6 Marionettes, 7 egg, 8 egg opened.
function O.enabled()
	return Family.opticording == true
end

function O.get(player)
	return math.max(0, player:getStorageValue(O.S.Questline))
end

function O.set(player, value)
	player:setStorageValue(O.S.Questline, value)
end

function O.raise(player, value)
	if O.get(player) < value then
		O.set(player, value)
	end
end

function O.kv(player)
	return player:kv():scoped("family-opticording")
end

local function inBox(pos, box)
	return pos.x >= box.from.x and pos.x <= box.to.x and pos.y >= box.from.y and pos.y <= box.to.y and pos.z == box.from.z
end
O.inBox = inBox

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end
O.msg = msg

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end
O.near = near

-- ===== Walls that open for a while =====
O.open = O.open or {}
function O.openWall(pos, wallId)
	local key = pos.x .. "," .. pos.y .. "," .. pos.z
	local tile = Tile(pos)
	local wall = tile and tile:getItemById(wallId)
	if wall then
		wall:remove()
		pos:sendMagicEffect(CONST_ME_POFF)
	end
	O.open[key] = os.time() + O.OPEN_TIME
	local function close()
		if (O.open[key] or 0) > os.time() then
			addEvent(close, (O.open[key] - os.time()) * 1000 + 100)
			return
		end
		local t = Tile(pos)
		if not t then
			return
		end
		if t:getCreatureCount() > 0 then
			addEvent(close, 5000)
			return
		end
		if not t:getItemById(wallId) then
			Game.createItem(wallId, 1, pos)
		end
		O.open[key] = nil
	end
	addEvent(close, O.OPEN_TIME * 1000 + 100)
	return true
end

function O.isOpen(pos, wallId)
	local tile = Tile(pos)
	return tile ~= nil and tile:getItemById(wallId) == nil
end

-- ===== Ab'Dendriel =====
O.northLitUntil = O.northLitUntil or 0
function O.useNorthTorch(player, item)
	if item and item:getId() == O.ITEM.northTorch then
		item:transform(O.ITEM.northTorchLit)
	end
	O.northLitUntil = os.time() + O.OPEN_TIME
	addEvent(function()
		if os.time() >= O.northLitUntil then
			local tile = Tile(R1.northTorch)
			local lit = tile and tile:getItemById(O.ITEM.northTorchLit)
			if lit then
				lit:transform(O.ITEM.northTorch)
			end
		end
	end, O.OPEN_TIME * 1000 + 100)
	return true
end

function O.useSouthTorch(player)
	local inside = inBox(player:getPosition(), R1.chamber)
	if inside or os.time() < O.northLitUntil then
		O.openWall(R1.door, O.ITEM.wallDoor)
		return true
	end
	msg(player, "Nothing happens.") -- ours
	return true
end

function O.useSkull(player)
	O.openWall(R1.chestWall, O.ITEM.wallH)
	return true
end

function O.useCrate(player)
	for _, id in ipairs({ O.ITEM.sphere, O.ITEM.aligned, O.ITEM.complete }) do
		if player:getItemCount(id) > 0 then
			msg(player, "The crate is empty.") -- ours
			return true
		end
	end
	local kv = O.kv(player)
	if (tonumber(kv:get("crate-next")) or 0) > os.time() then
		msg(player, "The crate is empty.") -- ours
		return true
	end
	kv:set("crate-next", os.time() + O.CRATE_TIME)
	player:addItem(O.ITEM.sphere, 1)
	O.raise(player, 1)
	msg(player, "You find an opticording sphere in the crate.") -- ours
	return true
end

-- ===== The seven spots =====
function O.visions(player)
	local order = O.kv(player):get("order") or ""
	local list = {}
	for v in string.gmatch(order, "[^,]+") do
		list[#list + 1] = v
	end
	return list
end

function O.useSphere(player, item)
	local id = item and item:getId() or O.ITEM.sphere
	if id == O.ITEM.aligned then
		msg(player, O.MSG.aligned)
		return true
	elseif id == O.ITEM.complete then
		if O.useComplete then
			return O.useComplete(player, item)
		end
		msg(player, O.MSG.nothing)
		return true
	end
	local kv = O.kv(player)
	local mask = tonumber(kv:get("spots")) or 0
	local all = 2 ^ #O.SPOTS - 1
	if mask == all then
		msg(player, O.MSG.glow)
		return true
	end
	local pos = player:getPosition()
	for i, spot in ipairs(O.SPOTS) do
		for _, p in ipairs(spot.pos) do
			if near(pos, p, O.SPOT_RANGE) then
				local bit = 2 ^ (i - 1)
				if math.floor(mask / bit) % 2 == 1 then
					msg(player, O.MSG.nothing)
					return true
				end
				mask = mask + bit
				kv:set("spots", mask)
				local list = O.visions(player)
				local seen = false
				for _, v in ipairs(list) do
					seen = seen or v == spot.vision
				end
				if not seen then
					list[#list + 1] = spot.vision
					kv:set("order", table.concat(list, ","))
				end
				O.raise(player, 1)
				pos:sendMagicEffect(CONST_ME_ENERGYAREA)
				msg(player, O.MSG.bright)
				if mask == all then
					O.raise(player, 2)
				end
				return true
			end
		end
	end
	msg(player, O.MSG.nothing)
	return true
end

-- ===== The Mysterious Ornate Chest (NPC) =====
-- Returns the lines to say and the new topic (nil ends the talk). Greeting: topic nil, message "hi".
function O.chestGreet(player)
	local q = O.get(player)
	if q == 2 then
		local walls = tonumber(O.kv(player):get("walls")) or 0
		return { "What veils the " .. O.ORDINAL[walls + 1] .. " wall of testimony." }, 1 -- BR
	elseif q >= 3 and q <= 5 then
		return { "State the meaning of the first five walls of testimony." }, 2 -- BR/EN
	end
	return nil, nil -- the chest stays silent (ours)
end

local function clean(message)
	return (message or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
end

function O.chestSay(player, message, topic)
	local text = clean(message)
	if topic == 1 and O.get(player) == 2 then
		local kv = O.kv(player)
		local walls = tonumber(kv:get("walls")) or 0
		local vision = O.visions(player)[walls + 1]
		for _, answer in ipairs(O.ANSWER[vision] or {}) do
			if text == answer then
				walls = walls + 1
				kv:set("walls", walls)
				if walls >= 5 then
					O.raise(player, 3)
				end
				return { "Accepted." }, nil -- BR
			end
		end
		return { "Rejected." }, nil -- ours
	elseif topic == 2 then
		if text == "marionettes" and O.get(player) >= 5 then
			O.raise(player, 6)
			return { "Accepted." }, nil -- EN (BR: "Accept.")
		end
		return { "Rejected." }, nil -- ours
	end
	return nil, topic
end

function O.useChest(player)
	local q = O.get(player)
	if q >= 6 and not O.kv(player):get("egg") then
		O.kv(player):set("egg", 1)
		player:addItem(O.ITEM.egg, 1)
		O.raise(player, 7)
		R1.chest:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		msg(player, "The chest opens with a click. Inside lies a mysterious metal egg.") -- ours
		return true
	end
	msg(player, "This mysterious chest is strangely shaped and feels slightly unnatural.") -- items.xml look text
	return true
end

function O.useEgg(player, item)
	if not item or (item:getId() ~= O.ITEM.egg and item:getId() ~= O.ITEM.egg2) then
		return false
	end
	item:transform(O.ITEM.openEgg)
	player:addItem(O.ITEM.compass, 1)
	player:addItem(O.ITEM.parchment, 1)
	O.raise(player, 8)
	msg(player, "The metal egg clicks open. Inside you find an opticompass sphere and a rolled-up parchment.") -- ours
	return true
end

-- ===== Kazordoon (ours) =====
O.walking = O.walking or {}
function O.stepTile(player, position)
	local which
	for name, p in pairs(R1.tiles) do
		if p == position then
			which = name
		end
	end
	if not which then
		return
	end
	local cid = player:getId()
	local n = O.walking[cid] or 0
	if O.WALK[n + 1] == which then
		n = n + 1
	elseif O.WALK[1] == which then
		n = 1
	else
		n = 0
	end
	O.walking[cid] = n
	if n >= #O.WALK then
		O.walking[cid] = 0
		player:say("*click*", TALKTYPE_MONSTER_SAY, false, player, R1.entrance) -- BR: you hear a click
		O.openWall(R1.entrance, O.ITEM.wallV)
	end
end

function O.useInnerTorch(player)
	O.openWall(R1.entrance, O.ITEM.wallV)
	return true
end

function O.forgeGreet(player)
	return { "State the meaning of walls VB and VC of testimony." }, 1 -- BR/EN
end

function O.forgeSay(player, message, topic)
	if topic ~= 1 then
		return nil, topic
	end
	local text = clean(message)
	if (text == "isolated cradle" or text == "isolated cradles") and O.get(player) >= 3 then -- BR / EN transcript
		O.raise(player, 4)
		return { "Accepted. Forge activated." }, nil -- BR/EN
	end
	return { "Rejected." }, nil -- ours
end

O.forging = O.forging or false
function O.useForge(player, item)
	if O.get(player) < 4 then
		msg(player, "The forge is cold.") -- ours
		return true
	end
	local sphere = player:getItemById(O.ITEM.sphere, true)
	if not sphere then
		msg(player, O.get(player) >= 5 and "The forge has already adjusted your device." or "The forge has a strangely shaped recess.") -- ours
		return true
	end
	if O.forging then
		msg(player, "The forge is busy.") -- ours
		return true
	end
	O.forging = true
	msg(player, O.MSG.forge1)
	local forge = Tile(R1.forge) and Tile(R1.forge):getItemById(O.ITEM.forge)
	if forge then
		forge:transform(O.ITEM.forgeLit)
	end
	local cid = player:getId()
	addEvent(function()
		O.forging = false
		local tile = Tile(R1.forge)
		local lit = tile and tile:getItemById(O.ITEM.forgeLit)
		if lit then
			lit:transform(O.ITEM.forge)
		end
		local p = O.player(cid)
		if not p then
			return
		end
		local s = p:getItemById(O.ITEM.sphere, true)
		if s then
			s:transform(O.ITEM.aligned)
			O.raise(p, 5)
			msg(p, O.MSG.forge2)
		end
	end, O.FORGE_DELAY or 5000)
	return true
end

function O.player(cid)
	return Player(cid)
end

-- ===== Startup: the crate, the books, the notes, the block's carvings =====
O.TEXT = {
	firstBook = "Dolis, Planegazer and Headmaster of the Scriptorum\nThis log seems to be more than a few decades old and is nearly illegible. One passage reads:\n\"...what seems to be the very first of many mysterious chests. We tried everything to open it. But it refuses to spill its secrets. My assistants suggested to request advice from the council. Secretive and hesitant as they are, they suggested not to proceed until we know more about what we're dealing with.\"\n\nAnother illegible passage is followed by:\n\n\"...we shall never find him if we continue hiding in the shadows, prying old rubble and dusty tomes. My own plan was deemed too radical an approach. Instead, the council recommended to erect a chamber of knowledge around this recent discovery. My group was commanded to guard the chest and to hide its existence like we did with all our recent findings. Me? A mere custodian of what might have been the missing part to a puzzle I spent a lifetime of research on?\nNevertheless, we shall obey. We will guard it and keep it secret. But know that the creature never sleeps, never rests and never falters. Ever walking the planes he is bound to arrive here sooner or later. What the council fails to understand is that this is not and never has been a chase, it's an assault on our very existence.\"",
	farles = "Instigation from Farles, Ward of the Forge\nAll remaining devices currently in use shall be collected and returned to Forgemaster Logur within two days time! Lapsus is insubordination!\nShroud your knowledge, guardians.",
	exclave = "Private property of Logur, Forgemaster of the Planegazers\n<Expedition Project 'Exclave', Scientific Site XIV>\n<Private Notes>\n\nOur shared goal is in jeopardy. The council has sealed off most of the sites by now. We are trying to gather enough information from this one to be able to move on. Unfortunately, most of the useful equipment has already been withdrawn, right after decoding (the following paragraph looks as if it has been hastily effaced). We are basically working with sticks and stones here.\n\nI will file a report concerning recent regulation changes and the conditions under which we have to operate. My complaints will be sent to the council as soon as we leave this post. Our mission is indeed clear, secrecy is highly advised. However, right now all this does is to hinder our progress. I am beginning to think there is something more at work here. Why are so many sites closed in a hurry, why does it seem the council nowaddays confuses giving advice with issuing orders, and caution with secret-mongering? I shall keep these thoughts to myself. All those doubts may unsettle my colleagues and that would be nothing but counterproductive.\n\nOur detailed findings have been recorded (note: Compendium Site XIV). The state of the forge is operational. On a more personal note I want to express my worries concerning our current situation. We all know the directive in case of an 'Erasure', which will undoubtedly be upon us in a matter of days. However, our time window is far too narrow. While most of the equipment is already off site (compare with my notes from the first paragraph), I highly doubt we will be able to move the forge itself in time. We have gathered all remaining devices from this site and can only hope that all other teams have followed the directive to the letter. Should an outsider come into the possession of a leftover device, with the forge still active I cannot guarantee that this individual can be kept from deciphering what we found. Mechanical contraptions will advance over time and nothing will be safe. We shall heed our principle for we are without guide if we do not. Or as they always say: \"Shroud your knowledge, veil the end.\"",
	block = "Dots and dashes are carved into its walls: 01101001 01110011 01101111 01101100 01100001 01110100 01100101 01100100 01100011 01110010 01100001 01100100 01101100 01100101", -- EN (the code); wording ours
}

function O.startup1()
	-- the crate (Heavy) in the south-west corner instead of the map's quest chest (EN: a crate)
	local tile = Tile(R1.crate)
	if tile then
		local chest = tile:getItemById(2481)
		if chest then
			chest:remove()
		end
		if not tile:getItemById(O.ITEM.crate) then
			local crate = Game.createItem(O.ITEM.crate, 1, R1.crate)
			if crate then
				crate:setActionId(O.OBJECT_AID)
			end
		end
	end
	local function text(pos, id, body)
		local t = Tile(pos)
		local it = t and t:getItemById(id)
		if not it then
			it = Game.createItem(id, 1, pos)
		end
		if it then
			it:setAttribute(ITEM_ATTRIBUTE_TEXT, body)
			it:setActionId(IMMOVABLE_ACTION_ID)
		end
	end
	text(R1.firstBook, O.ITEM.book, O.TEXT.firstBook)
	text(R1.table, O.ITEM.document, O.TEXT.farles)
	text(R1.table, O.ITEM.book, O.TEXT.exclave)
	local bt = Tile(R1.block)
	local block = bt and bt:getItemById(19390)
	if block then
		block:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, O.TEXT.block)
	end
end

-- ===== Quest log (texts ours) =====
function O.describe(player)
	local q = O.get(player)
	local texts = {
		[1] = "Use the opticording sphere where strange symbols are engraved: seven spots in Ab'Dendriel, the Horestis Tomb, Venore (three), the Gnomegate mushroom gardens and Fiehonja. Remember the order of the places.",
		[2] = "The sphere has seen all the visions. Tell the Mysterious Ornate Chest under Ab'Dendriel what veils each wall of testimony, in the order you saw them.",
		[3] = "The chest wants the meaning of the five walls. Find the Planegazers' forge in the Dwarf Mines west of Kazordoon.",
		[4] = "The Opticorder Forge is active. Use it with your opticording sphere.",
		[5] = "Your sphere is aligned. Tell the chest the meaning of the first five walls of testimony: 'Manipulated from above, dancing on a string.'",
		[6] = "The chest accepted your answer. Open it.",
		[7] = "Open the mysterious metal egg.",
		[8] = "You found an opticompass sphere and a rolled-up parchment in the egg. The sphere is not complete: look for the missing part in the Otherworld below The Void, south-west of Dwarf Bridge (kill ten of its creatures to use the vortex; the Otherworld collapses after ten minutes).",
		[9] = "Your opticording sphere is complete. Use the opticompass sphere on Krailos and find the Planegazers' analyser.",
		[10] = "The Opticorder Analyser on Krailos is active. Optional: with a partner, say the password to the Mysterious Device in the Cosmic Chamber. Then look for another Planegazer site under the Gnome Deep Hub: use the skull pillar and the pillar vine of the old gate ruin in Gnomus' task area.",
		[11] = "You found blue spectacles in the Planegazers' gate room under the Gnome Deep Hub. Use them at the five Planegazer sites to see their ghosts: the gate room, Ab'Dendriel, Kazordoon, Krailos and the hidden room below the Rathleton sewers.",
		[12] = "You saw the ghosts of all five sites. Use the Opticorder Rectifier in the gate room while you carry your complete opticording sphere.",
		[13] = "A gate leads into the Headquarters of the Planegazers. Greet its three prisoners with the password and win their vocal keys.",
		[14] = "You have the three vocal keys. Take the gate in the north-east of the headquarters to the Chamber of Reflections and defeat the reflections and the Last Planegazer (up to five players).",
		[15] = "You defeated the Last Planegazer and took The Cube. The rest of the Planegazers' trail is not open yet.",
	}
	return texts[math.min(math.max(q, 1), #texts)]
end
