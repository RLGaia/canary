-- Gaia Family server: 20 Years a Cook Quest, part 1 (2026-12-08): The Lair of the Draccoon, An Old Friend
-- (Ratha, Ghost Hunt, the rack) and Revenge Best Served Fried! (the Fryclops).
-- Upstream Canary v3.6.1 has none of it: no Cheaty, no Draccoon, no creatures, no scripts. Our map already has the
-- places with their objects: the Venore dumpster trashcan, the Draccoon's lair (32966-32980,32074-32089,8) with its
-- potion rack, the Kazordoon lever room (door lever 32583,31939,5) and Ratha's apartment (33376-33398,31436-31454,15)
-- with the harp, the Ghostlands trashcan room (32293-32305,31696-31705,8) and the Fryclops' isle (Fields of Glory:
-- plant lever 32364,31602,7, house and yard on floor 6, crate of axes, heavy catapult). Rodrigo (2026-12-08): four
-- parts, our own rooms where the map lacks them, family numbers.
--
-- Sources: TibiaWiki BR backup "20 Years a Cook Quest" (steps, squares, all NPC lines used here), "Cheaty", "The
-- Draccoon (NPC)", creature and object pages (Locked Door 1000 health, Some Ghost Dust gone after 6 s, Heavy
-- Catapult, Crate of Axes); TibiaWiki EN "20 Years a Cook Quest/Spoiler" (10 minutes per task, 20 h after each
-- task, the harp's three charges, equipment in the room), item pages (ids, weights, texts). Creature looks: the
-- Polish Tibiopedia data (Ratha 1692, Fryclops 1700, Draccoon 1703); others ours.
--
--   * Cheaty (32843,32138,6): hi, talk, yes (BR). The Venore dumpster trashcan (32974,32110,7) then leads to the
--     Draccoon's lair; the lair's trashcan leads back.
--   * The Draccoon (32973,32078,8): hi, mission, mission (BR) -> Kazordoon. The apartment teleport there takes you
--     to Ratha; come within 2 squares of him (ours) for the BR message.
--   * Ghost Hunt: the door lever in Kazordoon's small room (everyone in that room; the family wait after the start),
--     10 minutes (EN). In the apartment: a spirit container from the boxes, the Ghost Duster in the middle (it stays
--     there, ours: BR has you push it); hitting it sends an agony beam away from you (6 squares, ours); a beam on
--     Ratha leaves Some Ghost Dust next to him for 6 s (BR); the empty container on the dust, the full one on the big
--     Spirit Container: 20 times (BR 50). The harp, 3 times each (EN/BR), calls Ratha next to it.
--   * The rack in the lair: you drink Ratha's essence (EN).
--   * Fryclops: Ghostlands trashcan (32246,31832,7) -> the trashcan room; its north-east can -> the isle. Plant lever,
--     players on the five flower squares, 10 minutes (EN). Score 100 by your name (ours); his blows -5, his waves -10
--     (BR), at 0 you are out (ours). His waves on the Locked Door (north wall) take 250 of its 1000 (BR); then the
--     crate of axes (yard, south-west) gives the Fryclops axe; with him in the catapult's basket, the axe on the rope
--     (the square west of it) launches him (BR).
FamilyCook = FamilyCook or {}
local C = FamilyCook
Family = Family or {}
Family.twentyYearsCook = true

C.S = Storage.Quest.U13_30.TwentyYearsACook
local P = function(x, y, z)
	return Position(x, y, z)
end

C.ITEM = {
	trashcan = 44563,
	rack = 44597,
	harp = 44599,
	doorLever = 44569,
	plantLever = 44567,
	crate = 44562,
	axe = 44525,
	emptyContainer = 44527,
	fullContainer = 44528,
	dust = 3134, -- ours: the client has no "Some Ghost Dust" object we could find
	rope = 44410,
	box = 2469,
}

C.TRASH = {
	venore = P(32974, 32110, 7),
	venoreArrival = P(32974, 32111, 7),
	lair = P(32973, 32089, 8),
	lairArrival = P(32973, 32088, 8),
	ghostlands = P(32246, 31832, 7),
	ghostlandsArrival = P(32246, 31833, 7),
	roomSouth = P(32297, 31706, 8),
	roomArrival = P(32297, 31704, 8),
	roomNorthEast = P(32301, 31697, 8),
	roomNorthWest = P(32293, 31697, 8),
	isle = P(32367, 31596, 7),
	isleArrival = P(32367, 31597, 7),
	roomFromIsle = P(32299, 31698, 8),
}
C.RACK = P(32967, 32074, 8)

-- Kazordoon and Ratha's apartment
C.APARTMENT_TELEPORT = P(32591, 31936, 5)
C.LEVER_ROOM = { from = P(32579, 31936, 5), to = P(32594, 31939, 5) }
C.DOOR_LEVER = P(32583, 31939, 5)
C.KAZORDOON_BACK = P(32592, 31938, 5) -- where the apartment's own forcefield leads
C.APARTMENT = { from = P(33376, 31436, 15), to = P(33398, 31454, 15) }
C.APARTMENT_ARRIVAL = P(33389, 31452, 15)
C.HARP = P(33389, 31446, 15)
C.HARP_SPOTS = { P(33389, 31447, 15), P(33389, 31445, 15), P(33388, 31447, 15), P(33390, 31447, 15) }
C.DUSTER = P(33389, 31448, 15)
C.SPIRIT = P(33391, 31454, 15)
C.BOXES = { P(33391, 31443, 15), P(33392, 31443, 15) }
C.RATHA_HOME = P(33385, 31448, 15)

-- Fryclops' isle
C.LANES = { P(32365, 31602, 7), P(32366, 31602, 7), P(32367, 31602, 7), P(32368, 31602, 7), P(32369, 31602, 7) }
C.PLANT_LEVER = P(32364, 31602, 7)
C.HOUSE = { from = P(32344, 31589, 6), to = P(32367, 31610, 6) }
C.HOUSE_ARRIVAL = P(32358, 31606, 6)
C.FRYCLOPS_START = P(32358, 31603, 6)
C.LOCKED_DOOR = P(32357, 31600, 6)
C.CRATE = P(32346, 31601, 6)
C.ROPE = P(32348, 31595, 6)
C.BASKET = P(32349, 31595, 6)

C.N = {
	task = 10 * 60, -- EN
	wait = 20 * 60 * 60, -- EN, family rule: at most until midnight
	ghostTarget = 20, -- BR 50, family number
	harpCharges = 3, -- EN/BR
	beamLength = 6,
	beamEvery = 2,
	dustTime = 6, -- BR
	rathaJump = 8,
	findRange = 2,
	fryScore = 100,
	fryMelee = 5, -- BR
	fryWave = 10, -- BR
	waveEvery = 4,
	waveLength = 5,
	doorHits = 250, -- BR (1000 health, four hits)
}

function C.enabled()
	return Family.twentyYearsCook == true
end

function C.get(player)
	return math.max(0, player:getStorageValue(C.S.Questline))
end

function C.set(player, value)
	player:setStorageValue(C.S.Questline, value)
end

function C.raise(player, value)
	if C.get(player) < value then
		C.set(player, value)
	end
end

function C.kv(player)
	return player:kv():scoped("family-twenty-years-cook")
end

local function inBox(pos, box)
	return pos.x >= box.from.x and pos.x <= box.to.x and pos.y >= box.from.y and pos.y <= box.to.y and pos.z == box.from.z
end
C.inBox = inBox

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end
C.msg = msg

function C.player(cid)
	return Player(cid)
end

function C.creature(cid)
	return cid and Creature(cid) or nil
end

function C.hurt(player, min, max)
	if type(player) == "userdata" then
		doTargetCombatHealth(0, player, COMBAT_PHYSICALDAMAGE, -min, -max, CONST_ME_NONE)
	end
end

function C.freeSquare(box, tries)
	for _ = 1, tries or 40 do
		local pos = Position(math.random(box.from.x, box.to.x), math.random(box.from.y, box.to.y), box.from.z)
		local tile = Tile(pos)
		if tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:hasFlag(TILESTATE_FLOORCHANGE) and not tile:hasFlag(TILESTATE_TELEPORT) and not tile:getTopCreature() then
			return pos
		end
	end
	return nil
end

local function walkable(pos)
	local tile = Tile(pos)
	return tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature()
end

local function teleport(player, pos)
	player:teleportTo(pos)
	pos:sendMagicEffect(CONST_ME_TELEPORT)
end
C.teleport = teleport

-- ===== The family wait (20 h, at most until midnight) =====
function C.waitLeft(player, key)
	local value = tonumber(C.kv(player):get(key)) or 0
	return math.max(0, value - os.time())
end

function C.setWait(player, key)
	local value = os.time() + C.N.wait
	if Family.bossWaitEnd then
		value = Family.bossWaitEnd(value)
	end
	C.kv(player):set(key, value)
end

-- ===== Trashcans =====
-- Returns true when the trashcan moved the player.
function C.trashcan(player, position, fromPosition)
	local q = C.get(player)
	local dest = C.trashDest2 and C.trashDest2(position, q)
	if dest ~= nil then
		-- part 2 decides (false = not yet)
	elseif position == C.TRASH.venore then
		dest = q >= 1 and C.TRASH.lairArrival
	elseif position == C.TRASH.lair then
		dest = C.TRASH.venoreArrival
	elseif position == C.TRASH.ghostlands then
		dest = q >= 8 and C.TRASH.roomArrival
	elseif position == C.TRASH.roomSouth then
		dest = C.TRASH.ghostlandsArrival
	elseif position == C.TRASH.roomNorthEast then
		dest = q >= 8 and C.TRASH.isleArrival
	elseif position == C.TRASH.isle then
		dest = C.TRASH.roomFromIsle
	end
	if dest then
		teleport(player, dest)
		return true
	end
	if fromPosition and fromPosition ~= position then
		player:teleportTo(fromPosition, true)
	end
	msg(player, "It is just a smelly trash can.") -- ours
	return false
end

-- ===== Ratha =====
function C.ratha()
	local m = C.creature(C.rathaId)
	if m then
		return m
	end
	local pos = walkable(C.RATHA_HOME) and C.RATHA_HOME or C.freeSquare(C.APARTMENT)
	m = pos and Game.createMonster("The Rest of Ratha", pos, false, true)
	C.rathaId = m and m:getId()
	return m
end

function C.apartmentTeleport(player, fromPosition)
	if C.task and C.task.kind == "ghost" then
		player:teleportTo(fromPosition, true)
		msg(player, "Someone is busy in Ratha's apartment right now.") -- ours
		return false
	end
	if C.get(player) < 2 then
		player:teleportTo(fromPosition, true)
		msg(player, "The teleporter does not react.") -- ours
		return false
	end
	C.ratha()
	teleport(player, C.APARTMENT_ARRIVAL)
	return true
end

-- Mission 1: come close to Ratha (BR/EN message).
function C.checkFound(player)
	if C.get(player) ~= 2 then
		return false
	end
	local ratha = C.creature(C.rathaId)
	if ratha and near(ratha:getPosition(), player:getPosition(), C.N.findRange) then
		C.set(player, 3)
		msg(player, "You have found the friend of the Draccoon - or what's left of him. You should tell the Draccoon about it!")
		return true
	end
	return false
end

-- ===== The tasks (one at a time each) =====
C.task = nil

local function taskPlayers(t)
	local out = {}
	for cid, e in pairs(t.players) do
		local p = C.player(cid)
		if p then
			out[#out + 1] = { player = p, entry = e, cid = cid }
		end
	end
	return out
end
C.taskPlayers = taskPlayers

local function tell(t, text)
	for _, e in ipairs(taskPlayers(t)) do
		msg(e.player, text)
	end
end

function C.setIcon(target, value)
	if target and target.setIcon then
		target:setIcon("family-cook", CreatureIconCategory_Quests, CreatureIconQuests_WhiteCross, value)
	end
end

function C.removeIcon(target)
	if target and target.removeIcon then
		target:removeIcon("family-cook")
	end
end

-- Everyone in `box` (or on `squares`) with Questline >= need joins; the user must be one of them.
local function gather(player, need, key, box, squares)
	-- (also C.gather)
	if C.task then
		msg(player, "Someone is already busy with this task.") -- ours
		return nil
	end
	local list = {}
	local function consider(p)
		if C.get(p) >= need then
			list[#list + 1] = p
		end
	end
	if squares then
		for _, pos in ipairs(squares) do
			local tile = Tile(pos)
			local c = tile and tile:getTopCreature()
			c = c and c:getPlayer()
			if c then
				consider(c)
			end
		end
	else
		for _, p in ipairs(Game.getPlayers()) do
			if inBox(p:getPosition(), box) then
				consider(p)
			end
		end
	end
	local me = false
	for _, p in ipairs(list) do
		if p:getId() == player:getId() then
			me = true
		end
	end
	if not me then
		msg(player, squares and "Stand on one of the squares next to the lever first." or "You are not ready for this yet.") -- ours
		return nil
	end
	for _, p in ipairs(list) do
		local left = C.waitLeft(p, key)
		if left > 0 and p:getGroup():getId() < GROUP_TYPE_GOD then
			msg(player, (p == player and "You have" or p:getName() .. " has") .. " to wait " .. Game.getTimeInWords(left) .. " to try this again.") -- ours
			return nil
		end
	end
	return list
end

C.gather = gather

function C.startTask(kind, list, key, options)
	local t = { kind = kind, players = {}, n = 0, started = os.time(), token = math.random(1, 2 ^ 30), key = key }
	C.task = t
	for _, p in ipairs(list) do
		C.setWait(p, key)
		t.players[p:getId()] = {}
	end
	if not (options and options.noLoop) then
		C.loop(t.token)
	end
	return t
end

function C.loop(token)
	local t = C.task
	if not t or t.token ~= token then
		return
	end
	C.tick()
	if C.task and C.task.token == token then
		addEvent(C.loop, 1000, token)
	end
end

function C.endTask(t)
	t = t or C.task
	if not t then
		return
	end
	for _, e in ipairs(taskPlayers(t)) do
		C.removeIcon(e.player)
	end
	for _, cid in ipairs(t.mons or {}) do
		local m = C.creature(cid)
		if m then
			m:remove()
		end
	end
	for _, d in ipairs(t.dust or {}) do
		local tile = Tile(d.pos)
		local item = tile and tile:getItemById(C.ITEM.dust)
		if item then
			item:remove()
		end
	end
	if C.task == t then
		C.task = nil
	end
end

function C.fail(text, out)
	local t = C.task
	if not t then
		return
	end
	for _, e in ipairs(taskPlayers(t)) do
		C.removeIcon(e.player)
		teleport(e.player, out)
		msg(e.player, text)
	end
	C.endTask(t)
end

function C.tick()
	local t = C.task
	if not t then
		return
	end
	t.n = t.n + 1
	local K = C.KINDS[t.kind]
	for cid in pairs(t.players) do
		local p = C.player(cid)
		if not p or not K.inside(p:getPosition(), t) then
			if p then
				C.removeIcon(p)
			end
			t.players[cid] = nil
		end
	end
	if next(t.players) == nil then
		C.endTask(t)
		return
	end
	if t.done then
		return
	end
	if os.time() - t.started > (K.limit or C.N.task) then
		C.fail("Time is up.", K.out) -- ours
		return
	end
	K.tick(t)
end

-- ===== Ghost Hunt =====
function C.useDoorLever(player)
	if C.get(player) < 4 then
		msg(player, "The door is locked.") -- ours
		return true
	end
	local list = gather(player, 4, "ghost-next", C.LEVER_ROOM)
	if not list then
		return true
	end
	C.startGhost(list)
	return true
end

function C.startGhost(list, options)
	local t = C.startTask("ghost", list, "ghost-next", options)
	t.count = 0
	t.dust = {}
	t.mons = {}
	t.lastBeam = 0
	local ratha = C.ratha()
	if ratha then
		local pos = C.freeSquare(C.APARTMENT)
		if pos then
			ratha:teleportTo(pos, true)
		end
	end
	local duster = Game.createMonster("Ghost Duster", C.DUSTER, false, true)
	if duster then
		duster:setMoveLocked(true)
		t.duster = duster:getId()
		t.mons[#t.mons + 1] = t.duster
	end
	local spirit = Game.createMonster("Spirit Container", C.SPIRIT, false, true)
	if spirit then
		t.spirit = spirit:getId()
		t.mons[#t.mons + 1] = t.spirit
		C.setIcon(spirit, 0)
	end
	for _, e in ipairs(taskPlayers(t)) do
		e.entry.harp = C.N.harpCharges
		C.setIcon(e.player, e.entry.harp)
		teleport(e.player, C.APARTMENT_ARRIVAL)
	end
	tell(t, "Hit the Ghost Duster so that its beam strikes Ratha, gather his ghost dust in a spirit container and empty it into the big Spirit Container. The harp calls Ratha closer.") -- ours
	return t
end

function C.ghostTick(t)
	for i = #t.dust, 1, -1 do
		local d = t.dust[i]
		if t.n >= d.until_ then
			local tile = Tile(d.pos)
			local item = tile and tile:getItemById(C.ITEM.dust)
			if item then
				item:remove()
				d.pos:sendMagicEffect(CONST_ME_POFF)
			end
			table.remove(t.dust, i)
		end
	end
	if t.n % C.N.rathaJump == 0 then
		local ratha = C.creature(C.rathaId)
		local pos = C.freeSquare(C.APARTMENT)
		if ratha and pos then
			ratha:getPosition():sendMagicEffect(CONST_ME_GHOST_SMOKE)
			ratha:teleportTo(pos, true)
			pos:sendMagicEffect(CONST_ME_GHOST_SMOKE)
		end
	end
end

local function dominant(from, to)
	local dx, dy = to.x - from.x, to.y - from.y
	if math.abs(dx) >= math.abs(dy) then
		return dx >= 0 and 1 or -1, 0
	end
	return 0, dy >= 0 and 1 or -1
end

-- The beam runs from the duster away from whoever hit it.
function C.dusterHit(duster, attacker)
	local t = C.task
	if not t or t.kind ~= "ghost" or t.done or not attacker or not attacker:isPlayer() or not t.players[attacker:getId()] then
		return false
	end
	if t.n - t.lastBeam < C.N.beamEvery and t.lastBeam > 0 then
		return false
	end
	t.lastBeam = math.max(t.n, 1)
	local dpos = duster:getPosition()
	local sx, sy = dominant(attacker:getPosition(), dpos)
	local ratha = C.creature(C.rathaId)
	local rpos = ratha and ratha:getPosition()
	local hit = false
	for i = 1, C.N.beamLength do
		local p = Position(dpos.x + sx * i, dpos.y + sy * i, dpos.z)
		p:sendMagicEffect(CONST_ME_AGONY)
		if rpos and p == rpos then
			hit = true
		end
	end
	if hit then
		C.rathaHit(t, ratha)
	end
	return hit
end

function C.dropDust(t, pos)
	local tile = Tile(pos)
	if not tile or tile:getItemById(C.ITEM.dust) or tile:hasFlag(TILESTATE_BLOCKSOLID) then
		return false
	end
	local item = Game.createItem(C.ITEM.dust, 1, pos)
	if item then
		t.dust[#t.dust + 1] = { pos = Position(pos.x, pos.y, pos.z), until_ = t.n + C.N.dustTime }
		pos:sendMagicEffect(CONST_ME_GHOST_SMOKE)
		return true
	end
	return false
end

function C.rathaHit(t, ratha)
	local rpos = ratha:getPosition()
	C.dropDust(t, rpos)
	local dropped = 0
	for _, d in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { -1, -1 }, { 1, -1 }, { -1, 1 } }) do
		if dropped >= 2 then
			break
		end
		local p = Position(rpos.x + d[1], rpos.y + d[2], rpos.z)
		if walkable(p) and C.dropDust(t, p) then
			dropped = dropped + 1
		end
	end
end

function C.useHarp(player)
	local t = C.task
	local e = t and t.kind == "ghost" and t.players[player:getId()]
	if not e then
		return false
	end
	if (e.harp or 0) <= 0 then
		msg(player, "You have no charges left to play the harp.") -- ours
		return true
	end
	e.harp = e.harp - 1
	C.setIcon(player, e.harp)
	C.HARP:sendMagicEffect(CONST_ME_SOUND_BLUE)
	local ratha = C.creature(C.rathaId)
	if ratha then
		for _, pos in ipairs(C.HARP_SPOTS) do
			if walkable(pos) then
				ratha:teleportTo(pos, true)
				pos:sendMagicEffect(CONST_ME_GHOST_SMOKE)
				break
			end
		end
	end
	return true
end

function C.takeContainer(player)
	local t = C.task
	if not t or t.kind ~= "ghost" or not t.players[player:getId()] then
		return false
	end
	if player:getItemCount(C.ITEM.emptyContainer) > 0 or player:getItemCount(C.ITEM.fullContainer) > 0 then
		msg(player, "You already carry a spirit container.") -- ours
		return true
	end
	player:addItem(C.ITEM.emptyContainer, 1)
	msg(player, "You take a spirit container.") -- ours
	return true
end

function C.fillContainer(player, item, toPosition)
	local t = C.task
	if not t or t.kind ~= "ghost" then
		return false
	end
	for i, d in ipairs(t.dust) do
		if d.pos == toPosition then
			local tile = Tile(d.pos)
			local dust = tile and tile:getItemById(C.ITEM.dust)
			if dust then
				dust:remove()
			end
			table.remove(t.dust, i)
			item:transform(C.ITEM.fullContainer)
			toPosition:sendMagicEffect(CONST_ME_GHOST_SMOKE)
			return true
		end
	end
	return false
end

function C.emptyContainer(player, item, target)
	local t = C.task
	if not t or t.kind ~= "ghost" or t.done or not target or not target.getId or target:getId() ~= t.spirit then
		return false
	end
	item:transform(C.ITEM.emptyContainer)
	t.count = t.count + 1
	C.setIcon(target, t.count)
	target:getPosition():sendMagicEffect(CONST_ME_GHOST_SMOKE)
	if t.count >= C.N.ghostTarget then
		C.ghostDone(t)
	end
	return true
end

function C.ghostDone(t)
	t.done = true
	for _, e in ipairs(taskPlayers(t)) do
		if C.get(e.player) == 4 then
			C.set(e.player, 5)
		end
		C.removeIcon(e.player)
		msg(e.player, "Ratha's spirit is gathered. Leave through the teleporter and tell the Draccoon.") -- ours
	end
end

-- ===== The rack =====
function C.useRack(player)
	local q = C.get(player)
	if q == 6 then
		C.set(player, 7)
		player:getPosition():sendMagicEffect(CONST_ME_GHOST_SMOKE)
		msg(player, "You grab a potion from the rack and drink it. Oops, that was the vial with Ratha's essence! You start hearing a ghostly voice in your head.") -- ours (EN: you drink Ratha's essence instead)
		return true
	end
	if q > 6 then
		msg(player, "Ratha still mumbles in your head.") -- ours
		return true
	end
	msg(player, "A rack with potions. Better not touch them without asking the Draccoon.") -- ours
	return true
end

-- ===== Revenge Best Served Fried! =====
function C.usePlantLever(player)
	local list = gather(player, 8, "fryclops-next", nil, C.LANES)
	if not list then
		return true
	end
	C.startFryclops(list)
	return true
end

function C.startFryclops(list, options)
	local t = C.startTask("fryclops", list, "fryclops-next", options)
	t.mons = {}
	t.doorHits = 0
	local fry = Game.createMonster("The Fryclops", C.FRYCLOPS_START, false, true)
	t.fry = fry and fry:getId()
	t.mons[#t.mons + 1] = t.fry
	local door = Game.createMonster("Locked Door", C.LOCKED_DOOR, false, true)
	t.door = door and door:getId()
	t.mons[#t.mons + 1] = t.door
	for _, e in ipairs(taskPlayers(t)) do
		e.entry.score = C.N.fryScore
		C.setIcon(e.player, e.entry.score)
		teleport(e.player, C.HOUSE_ARRIVAL)
	end
	tell(t, "The Fryclops! Let his waves smash the Locked Door in the north wall, then get him into the catapult's basket outside.") -- ours
	return t
end

function C.addScore(t, cid, amount)
	local e = t.players[cid]
	local p = C.player(cid)
	if not e or not p then
		return
	end
	e.score = math.max(0, e.score + amount)
	C.setIcon(p, e.score)
	if e.score <= 0 then
		t.players[cid] = nil
		C.removeIcon(p)
		teleport(p, C.TRASH.roomFromIsle)
		msg(p, "The Fryclops got the better of you this time.") -- ours
	end
end

function C.fryTick(t)
	local fry = C.creature(t.fry)
	if not fry then
		return
	end
	local fpos = fry:getPosition()
	if t.n % 2 == 0 then
		for _, e in ipairs(taskPlayers(t)) do
			if near(e.player:getPosition(), fpos, 1) then
				C.hurt(e.player, 40, 120)
				C.addScore(t, e.cid, -C.N.fryMelee)
				break
			end
		end
	end
	if t.n % C.N.waveEvery == 0 then
		local target = fry.getTarget and fry:getTarget()
		local tpos
		if target and t.players[target:getId()] then
			tpos = target:getPosition()
		else
			local best
			for _, e in ipairs(taskPlayers(t)) do
				local d = fpos:getDistance(e.player:getPosition())
				if not best or d < best then
					best = d
					tpos = e.player:getPosition()
				end
			end
		end
		if tpos and tpos ~= fpos then
			C.fryWave(t, fpos, tpos)
		end
	end
end

function C.fryWave(t, fpos, tpos)
	local sx, sy = dominant(fpos, tpos)
	local door = C.creature(t.door)
	local dpos = door and door:getPosition()
	for i = 1, C.N.waveLength do
		local p = Position(fpos.x + sx * i, fpos.y + sy * i, fpos.z)
		p:sendMagicEffect(CONST_ME_FIREAREA)
		for _, e in ipairs(taskPlayers(t)) do
			if e.player:getPosition() == p then
				C.hurt(e.player, 80, 160)
				C.addScore(t, e.cid, -C.N.fryWave)
			end
		end
		if dpos and p == dpos then
			C.hitDoor(t, door)
			dpos = nil
		end
	end
end

function C.hitDoor(t, door)
	t.doorHits = t.doorHits + 1
	if door:getHealth() <= C.N.doorHits then
		local pos = door:getPosition()
		door:remove()
		t.door = nil
		pos:sendMagicEffect(CONST_ME_BLOCKHIT)
		tell(t, "The Locked Door breaks apart!") -- ours
		return true
	end
	door:addHealth(-C.N.doorHits, COMBAT_UNDEFINEDDAMAGE)
	door:getPosition():sendMagicEffect(CONST_ME_BLOCKHIT)
	return false
end

function C.takeAxe(player)
	if C.get(player) < 8 then
		msg(player, "A crate full of axes.") -- ours
		return true
	end
	if player:getItemCount(C.ITEM.axe) > 0 then
		msg(player, "You already carry a Fryclops axe.") -- ours
		return true
	end
	player:addItem(C.ITEM.axe, 1)
	msg(player, "You take a Fryclops axe from the crate.") -- ours
	return true
end

function C.cutRope(player, item, toPosition)
	if toPosition ~= C.ROPE then
		return false
	end
	local t = C.task
	local fry = t and t.kind == "fryclops" and C.creature(t.fry)
	if not fry or fry:getPosition() ~= C.BASKET then
		msg(player, "The Fryclops has to sit in the catapult's basket first.") -- ours
		return true
	end
	C.ROPE:sendMagicEffect(CONST_ME_HITAREA)
	C.BASKET:sendDistanceEffect(Position(C.BASKET.x - 7, C.BASKET.y - 6, C.BASKET.z), CONST_ANI_LARGEROCK)
	fry:remove()
	t.fry = nil
	t.done = true
	for _, e in ipairs(taskPlayers(t)) do
		if C.get(e.player) == 8 then
			C.set(e.player, 9)
		end
		C.removeIcon(e.player)
		msg(e.player, "The catapult hurls the Fryclops far, far away! Tell the Draccoon.") -- ours
	end
	return true
end

-- ===== Task kinds (part 2 adds more) =====
C.KINDS = C.KINDS or {}
C.KINDS.ghost = {
	inside = function(pos)
		return inBox(pos, C.APARTMENT)
	end,
	out = C.KAZORDOON_BACK,
	tick = function(t)
		C.ghostTick(t)
	end,
}
C.KINDS.fryclops = {
	inside = function(pos)
		return inBox(pos, C.HOUSE)
	end,
	out = C.TRASH.roomFromIsle,
	tick = function(t)
		C.fryTick(t)
	end,
}

-- ===== Quest log =====
function C.describe(player)
	local q = C.get(player)
	local texts = {
		[1] = "Cheaty told you to look for the secret lair of the Draccoon at the Venore dumpster.",
		[2] = "The Draccoon wants you to tell his old friend in Kazordoon, three floors above the depot, that he is back.",
		[3] = "You have found the friend of the Draccoon - or what's left of him. Tell the Draccoon about it.",
		[4] = "Extract Ratha's spirit: in the small room of Ratha's apartment in Kazordoon, use the door. Hit the Ghost Duster so its beam strikes Ratha, gather his ghost dust and fill the big Spirit Container.",
		[5] = "You gathered enough of Ratha's spirit. Report to the Draccoon.",
		[6] = "Grab the potion of spirit talking from the rack in the Draccoon's lair and drink it.",
		[7] = "Oops, you drank Ratha's essence. Tell the Draccoon.",
		[8] = "Punish the Fryclops on his isle north of Carlin. Look for an innocent looking trash can in the Ghostlands.",
		[9] = "The Fryclops was launched far away. Report to the Draccoon.",
		[10] = "The Draccoon wants infernal power crystals for the machine. The entrance is at an abandoned tower in Edron, close to a stone circle.",
	}
	return texts[math.min(q, 10)] or "Talk to Cheaty south of the Venore stable."
end

-- ===== NPC talk (BR transcripts; reminders marked ours) =====
C.DRACCOON = {
	intro = {
		"Well, the dragon Nimmersatt managed to catch me off guard and entrapped me with the intention to devour me. ...",
		"Knowing his insatiable appetite, I managed to talk him into accepting me as one of his cooks! Indeed, my cooking skills aren't garbage, so to say, and I managed to prolong my life for one year after the other. ...",
		"Over the years, even Nimmersatt himself let his guard down, and I learned many of his secrets. After 20 years, I finally managed to trick myself out of his clutches and managed to escape! ...",
		"Now the time of the revenge of the Draccoon has come! Nimmersatt will pay dearly for what he did to me! But not only that! ...",
		"There are also old friends to be contacted, debts to be called in, and some other culprits to be punished for their role in my capture and imprisonment! ...",
		"I'd like you to assist me in that mission.",
	},
	ratha = {
		"My dearest human friend must yet be informed of my return. I am sure he will join us in our campaign! ...",
		"He lives in an apartment in Kazordoon, as I understand he had some trouble in most other cities. I'm pretty sure you'll still find him there. ...",
		"Just pay him a visit and tell him, his good old pal, the Draccoon is back!",
	},
	found = {
		"<sigh> Rathas demise is most unfortunate, indeed! ...",
		"But well, as he is still around... to some capacity at least, I am sure we are able to communicate with him. Just travel to his apartment again, I'll sent one of my buddies to your assistance. ...",
		"He came into possession of the tools required to... extract Ratha. Meanwhile I'll do my best to acquire a potion of spirit talking!",
	},
	extracted = {
		"Excellent, the vial with Rathas essence arrived just minutes ago via our friends from the postman guild! ...",
		"Even better, I managed to get my paws on a potion of spirit talking, it's just over there in the potion rack. Sadly it only allows humans to talk with human spirits. ...",
		"But luckily for us, you ARE a human after all! So grab that potion and just drink it! Then we will start to have a conversation with Ratha!",
	},
	fryclops = {
		"Well I hope you and Ratha get along well. Fret not! I will find a way to extract Ratha from you... sooner or later that is! ...",
		"Now we have other things to care for, though! The master cook of Nimmersatt and cruel taskmaster for all of us cooks in Nimmersatt's service, was a cyclops of immense power and immensely bad taste. ...",
		"His answer to anything cooking related was 'fry it!'. So he became known only as ...",
		"THE FRYCLOPS! ...",
		"His skin became nearly impenetrable by constantly being burnt by frying oil. I learned he got a special reward for his service to Nimmersatt. ...",
		"A strange machine that is able to retrieve items from places anywhere in the world! We will conquer this item and also punish the evil Fryclops! ...",
		"According to my pal and guild mate in the fools guild, Bozo, the despicable Fryclops now resides on a small island north of Carlin from where he tries to sink ships at his leisure. ...",
		"I arranged for you a secret passage to his isle from the Ghostlands! Look there for an innocent looking trash can <winks>. A friend of mine will be waiting there with further directions.",
	},
	crystals = {
		"We got hand on the machine in his cellar. ...",
		"My mates are still trying to figure it out, yet one thing is clear, the stupid Fryclops used up all available charges and we need to refuel that thing! ...",
		"And I happen to know how to refuel this machine with ease! All we need is some infernal power crystals! ...",
		"I'm sure its just a name, don't worry! My informants told me where to find some of those! ...",
		"All we have to do is to steal them from some unsuspecting demons, a piece of cake for you, I am sure! ...",
		"To make things even easier Cheaty will assist you with her magic and provide you with a disguise! So absolutely nothing could possibly go wrong! ...",
		"You will find the entrance at an abandoned tower in Edron, it's close to a stone circle.",
	},
}

-- Returns the lines to say for "mission", or nil.
function C.draccoonMission(player)
	local q = C.get(player)
	local D = C.DRACCOON
	if q <= 1 then
		if C.kv(player):get("intro") then
			C.raise(player, 2)
			return D.ratha
		end
		C.kv(player):set("intro", 1)
		C.raise(player, 1)
		return D.intro
	elseif q == 2 then
		return { "Have you visited my old friend in Kazordoon yet? His apartment is three floors above the depot." } -- ours
	elseif q == 3 then
		C.set(player, 4)
		return D.found
	elseif q == 4 then
		return { "Go back to Ratha's apartment in Kazordoon. My buddy left the tools there for you." } -- ours
	elseif q == 5 then
		C.set(player, 6)
		return D.extracted
	elseif q == 6 then
		return { "The potion of spirit talking is just over there in the potion rack. Go on, drink it!" } -- ours
	elseif q == 7 then
		C.set(player, 8)
		return D.fryclops
	elseif q == 8 then
		return { "The Fryclops is still sinking ships north of Carlin! Look for the trash can in the Ghostlands." } -- ours
	elseif q == 9 then
		C.set(player, 10)
		return D.crystals
	end
	if C.draccoonMission2 then
		return C.draccoonMission2(player, q)
	end
	return { "My mates are still busy with the machine. Come back later, my friend!" } -- ours
end
