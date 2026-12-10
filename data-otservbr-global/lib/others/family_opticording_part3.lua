-- Gaia Family server: Opticording Sphere Quest (Quest Roadmap #35), part 3 (2026-12-10): the Planegazers' gate room
-- under the Gnome Deep Hub (Opticorder Rectifier, Blue Spectacles), the ghosts of the five sites, the Headquarters of
-- the Planegazers (WOX, Yielothax, Glimpse of Allusion and their vocal keys) and the Chamber of Reflections (Reflection
-- of a Mage, of Mawhawk, of Obujos, the Last Planegazer and The Cube).
-- Sources: TibiaWiki BR backup "Opticording Sphere Quest" (stages 4-5: the pillars, the room with rice, pig and sheep,
-- the box with the spectacles, the five ghosts, the gate "no norte", the three NPC dialogues, the teleport at
-- 33954,32076,15, the lever room with five squares, the order of the four creatures, 10 minutes, every 7 days), the BR
-- NPC, creature and book pages; TibiaWiki EN "Opticording Sphere Quest/Spoiler" (the site squares, the rectifier's
-- message, the NPC transcripts, up to five players), "Headquarters of the Planegazers" (its map: our headquarters is
-- drawn from it square by square), the NPC, creature and item pages. Rooms: tools/family/otbm/opticording_rooms.py.
-- Lines and numbers marked "ours" are in neither wiki. Part 1 and the switch: family_opticording.lua.
local O = FamilyOpticording
if not O then
	return
end

local P = function(x, y, z)
	return Position(x, y, z)
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function inBox(pos, a, b)
	return pos.z >= a.z and pos.z <= b.z and pos.x >= a.x and pos.x <= b.x and pos.y >= a.y and pos.y <= b.y
end

O.ITEM.rectifier = 27588
O.ITEM.spectacles = 27522
O.ITEM.gate = 27589 -- "teleport" (EN: Energy Gate)
O.ITEM.cube = 27511
O.ITEM.chest3 = 4073 -- the chest with the spectacles (ours: an immovable treasure chest)
O.ITEM.skullPillar = 10841
O.ITEM.pillarVine = 10856

O.P3 = {
	skullPillar = P(33978, 32177, 14), -- BR/EN: the Deep Hub ruin
	vinePillar = P(33982, 32177, 14),
	ruin = P(33980, 32177, 14),
	-- the gate room (ours, at the BR square of Luis' diary)
	gateFrom = P(33845, 32232, 15),
	gateTo = P(33863, 32248, 15),
	rectifier = P(33855, 32240, 15),
	chest = P(33856, 32240, 15),
	diary = P(33858, 32240, 15), -- BR
	gate = P(33855, 32234, 15), -- EN: "a gate directly across the room"; BR: "no norte"
	gateArrival = P(33855, 32246, 15),
	gateExit = P(33862, 32247, 15),
	field = P(33848, 32240, 15), -- the rice field (BR: the Deep Hub ghost)
	-- the headquarters (EN map)
	hqFrom = P(33864, 32070, 15),
	hqTo = P(33960, 32144, 15),
	hqArrival = P(33881, 32129, 15), -- ours
	hqExit = P(33878, 32132, 15), -- ours
	hqGate = P(33954, 32076, 15), -- BR
	hqBeforeGate = P(33954, 32078, 15),
	council = P(33919, 32086, 15), -- BR book squares
	dolis1 = P(33901, 32092, 15),
	savant = P(33907, 32090, 15),
	dolis2 = P(33877, 32080, 15),
	tassondis = P(33678, 31913, 11), -- BR: on the table of the Oramond site
	-- the Chamber of Reflections (ours)
	leverFrom = P(33986, 32098, 15),
	leverTo = P(33998, 32104, 15),
	leverArrival = P(33989, 32101, 15),
	leverExit = P(33987, 32101, 15),
	lever = P(33996, 32101, 15),
	tilesY = 32101,
	tilesX = { 33991, 33995 }, -- BR: five squares
	bossFrom = P(33984, 32106, 15),
	bossTo = P(34000, 32124, 15),
	bossCenter = P(33992, 32116, 15),
	bossExit = P(33992, 32123, 15),
	arrivalY = 32122,
	cells = { P(33986, 32107, 15), P(33989, 32107, 15), P(33992, 32107, 15), P(33995, 32107, 15), P(33998, 32107, 15) },
}
local R = O.P3

-- BR: from the left, Last Planegazer, Reflection of Obujos, of a Mage, of Mawhawk and an empty prison
O.FIGURES = { 27617, 27616, 27615, 27614 }
-- BR: the order in which they break free
O.ORDER = {
	{ name = "Reflection of a Mage", cell = 3 },
	{ name = "Reflection of Mawhawk", cell = 4 },
	{ name = "Reflection of Obujos", cell = 2 },
	{ name = "Last Planegazer", cell = 1 },
}

-- The five sites where the spectacles show a ghost (BR: the Deep Hub rice field, Ab'Dendriel, Kazordoon, Krailos,
-- Oramond; EN squares where the wikis give them, the rooms ours where our rooms are ours).
O.GHOST_SITES = {
	{ key = "deephub", from = R.gateFrom, to = R.gateTo, spot = R.field },
	{ key = "abdendriel", from = P(32672, 31601, 8), to = P(32679, 31610, 8), spot = P(32676, 31608, 8) },
	{ key = "kazordoon", from = P(32583, 32006, 9), to = P(32598, 32016, 9), spot = P(32596, 32015, 9) },
	{ key = "krailos", from = P(33694, 31669, 8), to = P(33703, 31677, 8), spot = P(33700, 31673, 8) },
	{ key = "oramond", from = P(33670, 31909, 11), to = P(33680, 31921, 11), spot = P(33676, 31916, 11) },
}

O.GATE_TIME = 60 -- ours: how long the energy gate stays
O.PILLAR_TIME = 60 -- ours: both pillars within a minute
O.CHAMBER_TIME = 10 * 60 -- BR/EN
O.CHAMBER_WAIT = 164 * 60 * 60 -- EN cooldown 164 h (BR: 6 days 20 hours); our boss rule applies (Family.bossWaitEnd)
O.RELEASE_DELAY = 3 -- ours: seconds before the next reflection breaks free
O.MAX_TEAM = 5 -- BR/EN

O.MSG.rectifier = "The very moment you place the opticorder into the rectifier a beam of light emerges to create a gate directly across the room." -- EN
O.MSG.rectifierIdle = "A strangely shaped hollow rests in the center of a workbench." -- EN look text
O.MSG.rectifierGhosts = "The rectifier does not react. Something is still hidden from your eyes." -- ours
O.MSG.spectacles = "You find a pair of blue spectacles." -- ours
O.MSG.chestEmpty = "The chest is empty." -- ours
O.MSG.ghost = "Through the blue lenses you glimpse the ghost of a Planegazer." -- ours
O.MSG.ghostAgain = "The ghost of this site has already shown itself to you." -- ours
O.MSG.allGhosts = "You have seen the ghosts of all five Planegazer sites." -- ours
O.MSG.noGhost = "The lenses show nothing unusual here." -- ours
O.MSG.gateClosed = "The gate does not let you pass." -- ours
O.MSG.psychicLock = "A psychic lock holds you back. You need the three vocal keys." -- ours
O.MSG.vocalKey = "You received a vocal key (%d/3)." -- ours
O.MSG.allKeys = "You have all three vocal keys. The gate to the Chamber of Reflections lets you pass." -- ours
O.MSG.chamberBusy = "Someone is already facing the reflections. Wait until they are done." -- ours
O.MSG.chamberNoKeys = "%s does not have the three vocal keys." -- ours
O.MSG.chamberWait = "%s has to wait until %s to face the reflections again." -- ours
O.MSG.chamberEmpty = "Stand on the five squares to enter the chamber." -- ours
O.MSG.breaksFree = "%s breaks free from its prison!" -- ours
O.MSG.cube = "The Last Planegazer is defeated. You take The Cube from its remains." -- ours (BR: every participant gets one)

-- NPC lines (BR/EN transcripts)
O.LINES = {
	wox = {
		idle = { "Can't comprehend..." }, -- BR
		ask = { "J-T 8OCLT'' J^BXT CW )|>|)- J°. CL J- JC( XC (T° 8O'''' -'' ''^°" }, -- BR/EN (Jekhr)
		answer = { "8OCLT'' ''^CW]| VCBO'' VBOX°" }, -- BR/EN
	},
	yielothax = {
		idle = { "..." }, -- BR
		ask = {
			"THERE IS SOMETHING I CANNOT FATHOM. HOW DOES THE ENERGY VORTEX WORK. I AM TRAPPED IN THIS COLD DIMENSION BECAUSE OF IT. THEN I OBSERVED AND AND AN IDEA EMERGED. ...",
			"I GAZED AT A THING AT THE ENERGY POOL ON THIS LEVEL. THE THING RESEMBLED SOMETHING LIKE YOU AND WAS ASKED 'EIGHT' AND SHAPED 'FIVE' WITH HIS MOUTH LIKE YOU DO. THE THING WAS THEN ASKED 'SIXTEEN' AND SHAPED 'SEVEN'. ...",
			"I ASK YOU 'SEVEN'. IF YOU KNOW THE ANSWER, I WILL MANIPULATE THE ENERGY VORTEX WHICH WILL FREE YOU AND ME.",
		},
		answer = {
			"YOU MUST BE RIGHT. THE VORTEX REACTS. YET IT DOES NOT FREE ME. ...",
			"I AM DISAPPOINTED. ...",
			"YOU. USE THE FREEDOM YOU JUST WON AND AVOID A FATE LIKE MINE. FIND THE CAUSE OF THIS FOR SWIFT RETALIATION.",
		},
	},
	glimpse = {
		idle = { "..." }, -- BR
		ask = {
			"There's a device in Roshamuul, the dreamcatcher, I receive... fragments of dreams from it. I am looking for something. If you help me, I will help you in return. ...",
			"A wise man resides in Edron. Before he dedicated his life to science, he travelled the world. I received vivid fragments of his dreams. ...",
			"I need to know where his third journey lead him, which artefact he obtained there and why he was able to do so. Are you prepared?", -- EN (BR leaves it out)
		},
		where = { "Where did he travel to on his third journey?" },
		what = { "I see. What die he aquire there?" }, -- EN and the BR NPC page ("die")
		how = { "A key, I understand. How did he aquire it?" },
		answer = { "You have travelled far and are knowledgeable. You helped me more than you could possibly imagine. The psychic lock of the energy gate on this floor can now be breached. I wish you well in your quest." },
	},
}

-- ===== Helpers =====
local function kv(player)
	return O.kv(player)
end

function O.ghostsSeen(player)
	local seen = {}
	for key in tostring(kv(player):get("ghosts") or ""):gmatch("[^,]+") do
		seen[key] = true
	end
	return seen
end

local function countKeys(t)
	local n = 0
	for _ in pairs(t) do
		n = n + 1
	end
	return n
end

function O.allGhosts(player)
	local seen = O.ghostsSeen(player)
	for _, site in ipairs(O.GHOST_SITES) do
		if not seen[site.key] then
			return false
		end
	end
	return true
end

-- the quest log only moves on from the analyser (stage 10); the objects themselves work for everyone
local function advance(player, value)
	if O.get(player) >= 10 then
		O.raise(player, value)
	end
end

-- ===== The Deep Hub pillars =====
local pillars = {} -- player id -> { skull = time, vine = time }

function O.usePillar(player, which)
	local cid = player:getId()
	local now = os.time()
	local used = pillars[cid] or {}
	used[which] = now
	pillars[cid] = used
	local pos = which == "skull" and R.skullPillar or R.vinePillar
	pos:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	if used.skull and used.vine and math.abs(used.skull - used.vine) <= O.PILLAR_TIME then
		pillars[cid] = nil
		player:teleportTo(R.gateArrival)
		R.gateArrival:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

-- ===== The gate room =====
function O.useSpectaclesChest(player)
	if player:getItemCount(O.ITEM.spectacles) > 0 then
		msg(player, O.MSG.chestEmpty)
		return true
	end
	if player:addItem(O.ITEM.spectacles, 1) then
		kv(player):set("spectacles", 1)
		advance(player, 11)
		msg(player, O.MSG.spectacles)
	end
	return true
end

function O.useSpectacles(player, item)
	local pos = player:getPosition()
	for _, site in ipairs(O.GHOST_SITES) do
		if inBox(pos, site.from, site.to) then
			site.spot:sendMagicEffect(CONST_ME_BLUE_GHOST, player)
			local seen = O.ghostsSeen(player)
			if seen[site.key] then
				msg(player, O.MSG.ghostAgain)
				return true
			end
			seen[site.key] = true
			local list = {}
			for _, s in ipairs(O.GHOST_SITES) do
				if seen[s.key] then
					list[#list + 1] = s.key
				end
			end
			kv(player):set("ghosts", table.concat(list, ","))
			msg(player, O.MSG.ghost)
			if O.allGhosts(player) then
				advance(player, 12)
				msg(player, O.MSG.allGhosts)
			end
			return true
		end
	end
	msg(player, O.MSG.noGhost)
	return true
end

local gateStamp = nil

function O.closeGate(stamp)
	if stamp and gateStamp ~= stamp then
		return
	end
	gateStamp = nil
	local tile = Tile(R.gate)
	local gate = tile and tile:getItemById(O.ITEM.gate)
	if gate then
		gate:remove()
	end
end

function O.useRectifier(player)
	if player:getItemCount(O.ITEM.complete) < 1 then
		msg(player, O.MSG.rectifierIdle)
		return true
	end
	if not O.allGhosts(player) then
		msg(player, O.MSG.rectifierGhosts)
		return true
	end
	kv(player):set("gate", 1)
	advance(player, 13)
	msg(player, O.MSG.rectifier)
	R.rectifier:sendMagicEffect(CONST_ME_ENERGYAREA)
	local tile = Tile(R.gate)
	if tile and not tile:getItemById(O.ITEM.gate) then
		local gate = Game.createItem(O.ITEM.gate, 1, R.gate)
		if gate then
			gate:setActionId(O.EXIT_AID)
		end
	end
	R.gate:sendMagicEffect(CONST_ME_TELEPORT)
	local stamp = os.time() .. ":" .. math.random(100000)
	gateStamp = stamp
	addEvent(O.closeGate, O.GATE_TIME * 1000, stamp)
	return true
end

function O.canEnterHq(player)
	return (tonumber(kv(player):get("gate")) or 0) == 1
end

-- ===== The prisoners and their vocal keys =====
local topics = {} -- "<npc>:<player id>" -> topic

local function norm(message)
	return message:lower():gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s+", " ")
end

function O.vocalKeys(player)
	local n = 0
	for _, who in ipairs({ "wox", "yielothax", "glimpse" }) do
		if (tonumber(kv(player):get("key-" .. who)) or 0) == 1 then
			n = n + 1
		end
	end
	return n
end

local function giveKey(player, who)
	if (tonumber(kv(player):get("key-" .. who)) or 0) == 1 then
		return
	end
	kv(player):set("key-" .. who, 1)
	local n = O.vocalKeys(player)
	msg(player, string.format(O.MSG.vocalKey, n))
	if n >= 3 then
		advance(player, 14)
		msg(player, O.MSG.allKeys)
	end
end

function O.hasVocalKeys(player)
	return O.vocalKeys(player) >= 3
end

-- returns the lines the prisoner says to this player (nil: no answer)
function O.prisonerSay(who, player, message)
	local L = O.LINES[who]
	local id = who .. ":" .. player:getId()
	local topic = topics[id]
	topics[id] = nil
	local word = norm(message)
	if not O.canEnterHq(player) then
		return L.idle
	end
	local password = word == "plnstrdr" or (who == "wox" and word == "mok") -- BR NPC page: MOK; quest pages: PLNSTRDR
	if password then
		topics[id] = 1
		return L.ask
	end
	if who == "wox" then
		if topic == 1 and word == "buhel" then
			giveKey(player, who)
			return L.answer
		end
	elseif who == "yielothax" then
		if topic == 1 and word == "five" then
			giveKey(player, who)
			return L.answer
		end
	elseif who == "glimpse" then
		if topic == 1 and word == "yes" then
			topics[id] = 2
			return L.where
		elseif topic == 2 and word == "fiehonja" then
			topics[id] = 3
			return L.what
		elseif topic == 3 and word == "tin key" then
			topics[id] = 4
			return L.how
		elseif topic == 4 and word == "food crate" then
			giveKey(player, who)
			return L.answer
		end
	end
	return L.idle
end

-- the NPC files call this: lines one after another (about 3 s apart, like the NPC library's long talks)
function O.prisonerTalk(npc, player, message, who)
	if player:getPosition():getDistance(npc:getPosition()) > 3 or player:getPosition().z ~= npc:getPosition().z then
		return
	end
	local lines = O.prisonerSay(who, player, message)
	if not lines then
		return
	end
	local npcId = npc:getId()
	for i, line in ipairs(lines) do
		addEvent(function()
			local n = Npc(npcId)
			if n then
				n:say(line, TALKTYPE_SAY)
			end
		end, 500 + (i - 1) * 3000)
	end
end

-- ===== The Chamber of Reflections =====
O.CHAMBER = nil -- { stamp, step, creature, players }

local function chamberPlayers()
	return O.playersIn(R.bossFrom, R.bossTo)
end

function O.chamberWait(player)
	return tonumber(kv(player):get("wait-chamber")) or 0
end

local function setChamberWait(player)
	local value = os.time() + O.CHAMBER_WAIT
	if Family.bossWaitEnd then
		value = Family.bossWaitEnd(value)
	end
	kv(player):set("wait-chamber", value)
end

local function clearChamber()
	for _, c in ipairs(Game.getSpectators(R.bossCenter, false, false, 9, 9, 10, 10)) do
		if c:isMonster() and inBox(c:getPosition(), R.bossFrom, R.bossTo) then
			c:remove()
		end
	end
	for i, fig in ipairs(O.FIGURES) do
		local t = Tile(R.cells[i])
		if t and not t:getItemById(fig) then
			Game.createItem(fig, 1, R.cells[i])
		end
	end
end
O.clearChamber = clearChamber

function O.release(stamp, step)
	local C = O.CHAMBER
	if not C or C.stamp ~= stamp then
		return
	end
	local entry = O.ORDER[step]
	local pos = R.cells[entry.cell]
	local t = Tile(pos)
	local fig = t and t:getItemById(O.FIGURES[entry.cell])
	if fig then
		fig:remove()
	end
	local monster = Game.createMonster(entry.name, pos, false, true)
	C.step = step
	C.creature = monster and monster:getId()
	if monster then
		monster:registerEvent("FamilyOpticordingReflection")
		pos:sendMagicEffect(CONST_ME_MIRRORHORIZONTAL)
		for _, p in ipairs(chamberPlayers()) do
			msg(p, string.format(O.MSG.breaksFree, monster:getName()))
		end
	end
end

function O.chamberTimeout(stamp)
	local C = O.CHAMBER
	if not C or C.stamp ~= stamp then
		return
	end
	for _, p in ipairs(chamberPlayers()) do
		p:teleportTo(R.hqBeforeGate)
		msg(p, O.MSG.timeUp)
	end
	R.hqBeforeGate:sendMagicEffect(CONST_ME_TELEPORT)
	O.CHAMBER = nil
	clearChamber()
end

function O.useChamberLever(player)
	local team = {}
	for x = R.tilesX[1], R.tilesX[2] do
		local t = Tile(P(x, R.tilesY, R.lever.z))
		local c = t and t:getTopCreature()
		local p = c and c:getPlayer()
		if p then
			team[#team + 1] = p
		end
	end
	if #team == 0 then
		msg(player, O.MSG.chamberEmpty)
		return true
	end
	if O.CHAMBER then
		msg(player, O.MSG.chamberBusy)
		return true
	end
	local now = os.time()
	for _, p in ipairs(team) do
		if not O.hasVocalKeys(p) then
			msg(player, string.format(O.MSG.chamberNoKeys, p:getName()))
			return true
		end
		if O.chamberWait(p) > now then
			msg(player, string.format(O.MSG.chamberWait, p:getName(), os.date("%d %b %H:%M", O.chamberWait(p))))
			return true
		end
	end
	O.startChamber(team)
	return true
end

function O.startChamber(team)
	clearChamber()
	local stamp = os.time() .. ":" .. math.random(100000)
	O.CHAMBER = { stamp = stamp, step = 0 }
	for i, p in ipairs(team) do
		setChamberWait(p)
		local dest = P(R.bossCenter.x - 3 + i, R.arrivalY, R.bossCenter.z)
		p:teleportTo(dest)
		dest:sendMagicEffect(CONST_ME_TELEPORT)
	end
	addEvent(O.release, O.RELEASE_DELAY * 1000, stamp, 1)
	addEvent(O.chamberTimeout, O.CHAMBER_TIME * 1000, stamp)
end

function O.reflectionDeath(creature)
	local C = O.CHAMBER
	if not C or creature:getId() ~= C.creature then
		return
	end
	C.creature = nil
	if C.step < #O.ORDER then
		addEvent(O.release, O.RELEASE_DELAY * 1000, C.stamp, C.step + 1)
		return
	end
	-- the Last Planegazer: The Cube for every participant (BR), the chamber is free again (ours)
	for _, p in ipairs(chamberPlayers()) do
		advance(p, 15)
		kv(p):set("cube", (tonumber(kv(p):get("cube")) or 0) + 1)
		if not p:addItem(O.ITEM.cube, 1) then
			Game.createItem(O.ITEM.cube, 1, p:getPosition())
		end
		msg(p, O.MSG.cube)
	end
	O.CHAMBER = nil
	addEvent(function()
		if not O.CHAMBER then
			clearChamber()
		end
	end, 5000)
end

-- ===== Objects and ways out =====
local useObject2 = O.useObject2
function O.useObject2(player, item, pos, target, toPosition)
	if pos == R.rectifier then
		return O.useRectifier(player)
	elseif pos == R.chest then
		return O.useSpectaclesChest(player)
	elseif pos == R.lever then
		return O.useChamberLever(player)
	end
	return useObject2 and useObject2(player, item, pos, target, toPosition) or false
end

local function send(player, dest)
	player:teleportTo(dest)
	dest:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

local wayOut2 = O.wayOut
function O.wayOut(player, position, fromPosition)
	if position == R.gateExit then
		return send(player, R.ruin)
	elseif position == R.gate then
		if O.canEnterHq(player) then
			return send(player, R.hqArrival)
		end
		msg(player, O.MSG.gateClosed)
		return send(player, R.gateArrival)
	elseif position == R.hqExit then
		return send(player, R.gateArrival)
	elseif position == R.hqGate then
		if O.hasVocalKeys(player) then
			return send(player, R.leverArrival)
		end
		msg(player, O.MSG.psychicLock)
		return send(player, R.hqBeforeGate)
	elseif position == R.leverExit or position == R.bossExit then
		return send(player, R.hqBeforeGate)
	end
	return wayOut2 and wayOut2(player, position, fromPosition) or true
end

-- ===== Startup =====
local function setBookText(pos, text)
	local t = Tile(pos)
	if not t then
		return false
	end
	local book = t:getItemById(O.ITEM.book)
	if not book then
		book = Game.createItem(O.ITEM.book, 1, pos)
	end
	if book then
		book:setAttribute(ITEM_ATTRIBUTE_TEXT, text)
		return true
	end
	return false
end

function O.startup3()
	local ok = 0
	for _, b in ipairs({
		{ R.diary, O.TEXT.diary },
		{ R.council, O.TEXT.council },
		{ R.dolis1, O.TEXT.dolis1 },
		{ R.savant, O.TEXT.savant },
		{ R.dolis2, O.TEXT.dolis2 },
		{ R.tassondis, O.TEXT.tassondis },
	}) do
		if setBookText(b[1], b[2]) then
			ok = ok + 1
		end
	end
	O.closeGate()
	clearChamber()
	logger.info("[Family] Opticording Sphere part 3: {} books, rectifier {}", ok, Tile(R.rectifier) and Tile(R.rectifier):getItemById(O.ITEM.rectifier) and "set" or "missing")
end

-- ===== Book texts (TibiaWiki BR backup, the English originals) =====
O.TEXT.diary = "Diary of Luis, Gatekeeper of the Planegazers\n\n(most entries are personal thoughts about working in silence and life in isolation)\n\nDay 34: I maintain this little patch of soil now and the pig and sheep are quite happy now. The rice I have sown this afternoon will make for a great meal some day.\n\nDay 36: The mechanism to access the headquarters is now complete. It will take some time for everyone to adjust to the procedure but it was necessary. For the cause.\n\nDay 56: Not everyone seems to get used to how the gates work. I refrain from making this any simpler, our security and safety is at risk. Not to mention the whole operation. You just need to have the right coordinates in your sphere. It's not hard and I certainly won't give them any hints.\n\nDay 68: A great day down here today. That is... if it is actually daytime. I really hope I didn't miscount or something. At least I know which day it is. Note: ah I forgot to write down if it's a weekday or not, I'll have to ask some of the other Planegazers next time they come through here.\n\nDay 131: Rice and vegetables, every day rice and vegetables. I cannot... I just don't want to eat the same stuff everyday. My trusty Erna here will be a tasty change on the menu.\n\nDay 187: No pig on the menu this year, Erna will be spared. Since I don't like sheep meat eather, I'll just have rice and vegetables today. Again.\n\nDay 225: Nobody came through this week. Maybe next week, it's getting quite boring here.\n\nDay 269: I wonder if I can ask for a day off? Nobody cam through for over a month now, guess I will just stay here. Someone needs to secure this entrance.\n\nDay 342: I couldn't bring myself over eating Erna. She was pregnant and... well it's more pigs now! So at least I got some new company. The sheep did produce a lot of wool this year.\n\nDay 378: Nobody comes. I wonder what everyone's doing? Where is everyone? Should I leave my post? I don't know what to do. I'm not authorised to just enter and take a look. But what if I'm forced to one day? When will that day be?\n\nDay 425: I cannot leave my post. I decided to stay here and wait for whatever happens. There must be a reason for this, a serious reason. These halls were bustling with fellow Planegazers and I bet they still are. They just won't come out for... some reason. I will stay here and hold out.\n\nDay 426: I cannot wait here any longer. I need to go in myself and take a look, something's not right. I will leave my diary here for... well, I guess it won't be of much use to anyone, since I didn't write anything about how all this works! Ha! Oh yes, I kept this secret entrance well and I will continue to keep it. Now to grab some vegetables before I leave and off I go."
O.TEXT.council = "Cannos, Planegazer and Coadjutor of the Scriptorum\n\nAbbridged report of council meeting (a strange number or sign you cannot quite decipher follows), held with selected audience.\n\nThere is a dispute among the council and headmaster Dolis. The council advised prudence, to stay vigilant as we always have. The head seems to want the contrary. In the time between this meeting and the last, he ordered to built at least two additional forges already and demanded Cannos to copy all of our previous records at least twice. It's not manageable anymore, I already contacted one of my suppliers but it's just not possible to press any harder. Furthermore, it does not look like this dispute is going to end well, the council will not have anymore of these escapades. As was evident by several open remarks or to quote Sentif: \"If headmaster Dolis conceits himself to be some kind of benevolent autocrat, that's fine but that would also mean the end of his role as the head of this society. We are not a... (loud interjections) ... please, we are not a royal household, Dolis is not a king and this is certainly not a war! (louder and impertinent interjections)\".\n\nThe general consent was that if Dolis continues to press the research, the council will be forced to take steps. The headmaster defended himself, and I quote: \"We do not yet know what awaits us and we cannot afford to take this lightly. The more we know about the this entity, the better and the faster we learn, the safer we can sleep. (very loud and sometimes mocking remarks, several rebukes from council-members towards the audience) We have evidence that (laughter) ... evidence that this being is sentient and watching us - but for how long? It may be watching us, following our every word, every snide remark of yours and everything we plan - right now! (abrupt silence in the audience, the headmaster paused). Now, I will bow to the council but you cannot stop me in taking my own precautions. In the interest of this whole society and everyone's future we try to protect, we have to contain the Planestrider. (Dolis leaves, the council members jump from their seats with harsh remarks, the audience bursts into loud discussions).\n\nPersonal comment: the Head Planegazer is growing weary of waiting, he demands results. His reckless behaviour will endanger the whole society as well as himself. He could jeopardise everything including everyone's safety, he so valiantly tries to protect. We can only hope he will abide to the will of the council. We all share a common goal, this is no group you can just leave, nor can we put any reprisals on our members. Our credo is to prevent panic, not to give it more room. \"Canvas your knowledge, veil the end.\" Dolis should remember what this is all about.\n\nPreliminaries: I will talk to forgemaster Logur to continue analysing the replicas and enhance our equipment. We will see what we can do but it's not possible to go any faster, we're working day an night as it is."
O.TEXT.dolis1 = "Research Notes of Dolis, Headmaster of the Planegazers\n\n(the paper seems to be extremely old and some parts are hard to read)\n\nWe successfully sped up the process, disregarding the council's suggestions. I ordered my team to focus on the places we already know as being visited by the Planestrider. The original sites of its arrival are probably the most visited, yet not very well documented. If we find the origin of the cubes, we find the origin of this being itself. Yet all the cubes we found so far seem incomplete.\n\n(extensive maps may have been drawn here, time has rendered them completely unreadable, what is still there seems to not make much sense)\n\nComments on active projects:\n\n(the first 20 or so notes are mostly uninteresting and common observations)\n\n- 26: Dimensional Beings\n\nWe found evidence of what we assume to be visitors from another dimension. A whole race of interdimensional beings has been traced to an uncharted and unexplored content approximately far to the north-east. Travellers have confirmed sightings of hideous creatures with multiple lags, mouths and eyes, devouring or carrying large amounts of energy. All reports described very unnatural beings appearing out of nowhere.\n\n- 26/2,addendum: Successful Capture\n\nOne specimen was found bound and half-dead on a ship. The captain abandoned the remainder of his crew on this floating coffin only shortly after it arrived in the Venore harbour so we do not know who captured it or how it got onto the ship. It must have been a truly daunting task, however, for as we tried to pull it out of the ship's hold, it came alive and started attacking us immediately, causing a lot of damage. We managed to contain it using one of the advanced holding cells our craftsmen designed. Studying this thing may bring us one step closer to the truth. What are these things and are they the origin of all this?\n\n- 26/3,addendum: One Step Back\n\nWhile we can confirm the specimen from 26/2 is not from our dimension, it is not in any way connected to the being we're after. I conclude that the Planestrider may not even be a \"being\" in the actual sense. All things considered it may be more of a \"concept\" but to what end? What is the purpose and why this trail of unmistakable evidence on its existence? The words it offers us are a part of something it wants us to know. It must all be connected to form a meaning, a message. It is clear that we are close to decipher it but what if it is not even in our hands anymore, what if it never was? Note: I should keep trivial or personal thoughts in a diary or something, I will leave these in here for now."
O.TEXT.dolis2 = "Research Notes of Dolis (#28-#54), Headmaster of the Planegazers\n\n(the paper seems to be extremely old and some parts are hard to read)\n\nComments on active projects:\n\n28: Uncovered Planestrider Site Investigating every old hag's tale, local folklore and thread of sailor's yarn we could find has finally paid off: we found at least one site of the Planestrider's presence underwater in what appears to be a sunken city or temple (reference area 28/VI). It was completely empty but we cannot deem it safe as we had only very limited time to explore the area. Note to the craftsmen: we NEED to find a way to stay underwater for a longer time-span. Any progress on this issue is paramount.\n\n28/2,addendum: Aquatic Danger Trying to dive deeper into the sunken area has lead us to heavy restistance. We expected some form of resistance but weren't prepared to encounter intelligent beings with weapons. One specimen could be injured and was successfully captured. All further excursions have been withdrawn until we have recovered from this skirmish. Work on analysing the creature and adding to our existing research continues in the safety of our laboratories. Note: this is quite a collection now, I will order some of these species to be transferred soon.\n\n(the next entry is full of personal notes and many parts are underlined)\n\n29: The Cubes All cubes seem to be imperfect. I have yet to find a complete exemplar. They MUST be the key. One of my coadjutors assumes it is some kind of map, I would say it is a weapon but it may also be a key. If the map theory is true, however, there could be a way to get to the origin, we just have to look hard enough for a complete cube. An incomplete cube seems to not have any function at all.\n\n29/2, addendum: Missing Pieces We cannot find a complete exemplar. In a joint effort we managed to secure several more cubes to analyse but not a single one was perfect. I ordered every cube that is discovered to be brought directly to me. I keep one cube with me all the time now. We have (the writings go on about the necessity of a breakthrough and the cube's potential).\n\n(all other entries are studies of the cubes, all reaching the same conclusions)"
O.TEXT.savant = "The Travelling Savant\n\nA savant from Edron once travelled our world far and wide. He took seven journeys to the highest reaches and deepest depths.\n\nOn his seven journeys, he visited Fiehonja, the Ice Islands, Oramond, the Plains of Havoc, Razachai, Roshamuul, and Tiquanda.\n\nHis souvenirs included a painting of a gozzler, an opticording sphere, a tin key, a basket with puppies, a werewolf amulet, a pillow backpack, and a ghost detector.\n\nHe obtained those things in various ways: from a fresh corpse, through fishing, from a dustbin, through a magic experiment, from a food crate, from a forgotten loot bag, and from remains of a bonfire.\n\nHis dreams were once caught in shreds:\n\n1. His journey to Tiquanda took place before he found something in the remains of a bonfire. He discovered something in the remains of a bonfire on a trip that happened before he got hold of a painting of a gozzler.\n\n2. Once, something in a fresh corpse caught his eye. This neither happened on his journey to the Ice Islands nor when he visited Oramond.\n\n3. The werewolf amulet was not the result of a magic experiment.\n\n4. The savant found the opticording sphere neither in a forgotten loot bag nor in a dustbin.\n\n5. He obtained something through fishing on the journey that took place right after he had returned from Fiehonja and directly before he set out to the place where he acquired the werewolf amulet.\n\n6. The ghost detector was neither a souvenir from Razachai nor from Roshamuul.\n\n7. He acquired the tin key on the trip that directly followed the expedition on which he had found something near a fresh corpse.\n\n8. When he obtained the ghost detector, he had already found something in a food crate one of his previous journeys. His discovery in a food crate happened at a later point of time than his visit of the Plains of Havoc.\n\n9. He headed for the Ice Islands directly after the expedition on which he had acquired something as a result of a magic experiment.\n\n10. It was not in Roshamuul where something in the remains of a bonfire caught his attention.\n\n11. On his seventh and last journey, the savant came into the possesion of a pillow backpack. His first expedition led him to Oramond.\n\n12. He did not find the basket of puppies in a forgotten loot bag.\n\n13. He did not obtain the tin key through fishing."
O.TEXT.tassondis = "Cannos, Planegazer and Coadjutor of the Scriptorum\n\nThe Scriptorum has put much effort in the stones at Site XIV, however, even they could not completely lift their secrets - they needed us! Our valued assistant Tassondis, whom I always held in the highest regard, had a remarkable idea - replicas! We established Site XVII and rebuilt the two exhibits the other researchers found - near perfect copies - so both our teams could study them separately! Of course we had the advantage of being able to work in a practically ideal environment as well as in secret. We used this to our advantage and, due to the help of Tassondis, managed to decipher the second relic in no time! The results have been added both to the current research documents, as well as our own records (note: Compendium Site XIV and XVII, edited) and will be removed from this document for obvious reasons.\n\n<the next pages of this document have been removed, the last page has some notes scribbled on the back>\n\nGetting to the bottom of walls VB and VC was pretty obvious, Tassondis wasn't even the first one to understand them. Both engraved walls are part of the larger Ab'Dendriel exhibit, very similar to the smaller one, which is located on the surface. The other two sides on the back of the exhibit, VA and VD, are not even part of the solution. And when I told him that both walls are probably interconnected with a single unique meaning, he reacted quite surprised and immediately got to work. He made quick progress and suddenly HE was the one who saved the day. He didn't even mention me! And I doubt he would have even perceived the engravings on the stones at all! He called all exhibits they found \"magic stones\"! Magic stones? What is this! He clearly has no idea what he is talking about, nor how significant our work here actually is. Careful observation of the Ab'Dendriel exhibits would have shown him that there is more to the surface of these strange menhirs than meets the eye. Who could have known that a considered researcher like him would literally only get a hint if it jumped right at him?\n\nIf you ever take the time to read this, Cannos, don't just let Tassondis get away with this. This discovery was a team effort, you of all people should know this.\n\nKhuun"
