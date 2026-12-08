-- Gaia Family server: 20 Years a Cook Quest, part 2 (2026-12-08): In Charge (the infernal power crystals), Ooopsy You
-- Did It Again! (the Fryclops' machine) and Lost in Translation (Doctor Rudebert Evul). Extends FamilyCook
-- (family_twenty_years_cook.lua). Rodrigo (2026-12-08): own rooms where the map lacks them, family numbers.
--
-- Our map has the crystal cave (33251-33340,31447-31508,15) with the six crates of crystals and its two ways out to
-- Edron, and the Edron trashcan; the lever room of Shabaal's Lair, the Fryclops' cellar and the doctor's house with
-- its cellars are missing: our rooms on floor 15 (tools/family/otbm/twenty_years_cook_rooms.py). The Gray Beach
-- trashcan (BR 33491,31316,7) is missing too: placed at startup.
--
-- Sources: TibiaWiki BR backup "20 Years a Cook Quest" (steps, every NPC and creature line used here, the personal
-- 200 points and +10 per crystal, the 15 s between two crystals, 50 crystals, the machine's six items and five good
-- pulls each, the 540 points, the three cellars), creature pages (Adventurers Bane 1850 health, reflects 14-16
-- times; Adventurers Nemesis 1900, 3-5 times; Cellar Rat 1800, 1-3%; Morshabaal's copy 50%, Ominous Pillar three
-- times); TibiaWiki EN "20 Years a Cook Quest/Spoiler" (drunk with power, Dwarven Rings do not help, 10 minutes for
-- the machine, 540 s for the doctor, green sparkles and <Tick>, the Fryclops falling on the doctor).
--
--   * In Charge: the Edron trashcan -> our lever room with Cheaty; the lever for everyone on the five lane squares.
--     Cheaty's disguise (look ours: a rat). In the cave: a crate gives an immensely powerful crystal (one per 15 s
--     each, BR) and makes you drunk until you hand it in (EN); the crystal on the Crystal Collection Box near the way
--     out counts. Your own 200 points tick down every second, +10 per crystal you hand in; at 0 you are out (BR/EN).
--     25 crystals (BR 50). The static Orshabaal, Morshabaal, Ominous Pillars and Servant Imps do not attack;
--     Morshabaal and the pillars reflect damage (BR).
--   * Ooopsy: the Ghostlands trashcan room's north-west can -> our door-lever room -> the machine room: the lever in
--     front of the Draccoon starts it; every 7 s (BR: about 7) one of the ten levers shows green sparkles and
--     "<Tick>"; 3 good pulls (BR 5) make the next item appear in the middle, with the Draccoon's BR lines: worn
--     leather boots, fire sword, crown, Ferumbras' hat, the famous sword of fury, the broken sword of fury. 10 minutes.
--     A wrong lever does nothing (ours). Then a spike sword for the Draccoon (BR/EN).
--   * Lost in Translation: the Gray Beach trashcan -> the dock, the paddle as the lever. 540 points by your name, one
--     less every second (BR; EN 9 minutes). Come close to the doctor: his task; the door next to him leads to the
--     cellar of the moment; clear it (6 cellar rats, 3 adventurers banes, 3 adventurers nemesis: ours, BR "all"),
--     come back up (everyone goes up together, BR) and to him again. After the third the Fryclops falls on him (BR/EN).
local C = FamilyCook
local P = function(x, y, z)
	return Position(x, y, z)
end

C.TRASH.edron = P(33117, 31672, 7)
C.TRASH.grayBeach = P(33491, 31316, 7)
C.TRASH.grayBeachArrival = P(33491, 31317, 7)
C.EDRON_OUT = P(33119, 31670, 7) -- where the cave's own forcefields lead

C.ITEM.crystal = 44558
C.ITEM.spikeSword = 3271
C.ITEM.startLever = 8911
C.ITEM.lever = 2772
C.ITEM.paddle = 1767

C.P2 = {
	exitAid = 48828,
	objectAid = 48829,
	shabaal = { from = P(33426, 31503, 15), to = P(33434, 31509, 15) },
	shabaalArrival = P(33429, 31508, 15),
	shabaalLever = P(33426, 31506, 15),
	shabaalLanes = { P(33427, 31506, 15), P(33428, 31506, 15), P(33429, 31506, 15), P(33430, 31506, 15), P(33431, 31506, 15) },
	cave = { from = P(33251, 31447, 15), to = P(33340, 31508, 15) },
	caveArrival = P(33294, 31484, 15),
	collection = P(33295, 31483, 15),
	crates = { P(33282, 31466, 15), P(33283, 31466, 15), P(33284, 31466, 15), P(33282, 31467, 15), P(33283, 31467, 15), P(33284, 31467, 15) },
	orshabaal = P(33304, 31474, 15),
	morshabaal = P(33270, 31490, 15),
	pillars = { P(33288, 31475, 15), P(33276, 31469, 15), P(33305, 31486, 15) },
	impBox = { from = P(33265, 31470, 15), to = P(33320, 31500, 15) },
	oops = { from = P(33402, 31496, 15), to = P(33410, 31500, 15) },
	oopsArrival = P(33406, 31499, 15),
	doorLever = P(33402, 31498, 15),
	machine = { from = P(33402, 31503, 15), to = P(33420, 31515, 15) },
	machineArrival = P(33411, 31514, 15),
	draccoon = P(33411, 31504, 15),
	startLever = P(33411, 31505, 15),
	levers = {
		P(33407, 31507, 15), P(33409, 31507, 15), P(33411, 31507, 15), P(33413, 31507, 15), P(33415, 31507, 15),
		P(33407, 31512, 15), P(33409, 31512, 15), P(33411, 31512, 15), P(33413, 31512, 15), P(33415, 31512, 15),
	},
	itemSpot = P(33411, 31510, 15),
	dock = { from = P(33439, 31496, 15), to = P(33448, 31501, 15) },
	dockArrival = P(33444, 31500, 15),
	paddle = P(33440, 31498, 15),
	house = { from = P(33439, 31504, 15), to = P(33448, 31511, 15) },
	houseArrival = P(33443, 31509, 15),
	doctor = P(33443, 31505, 15),
	cellarDoor = P(33446, 31505, 15),
	cellars = {
		{ from = P(33402, 31519, 15), to = P(33412, 31528, 15), arrival = P(33411, 31527, 15), up = P(33412, 31528, 15), kind = "Cellar Rat", count = 6 },
		{ from = P(33417, 31519, 15), to = P(33427, 31528, 15), arrival = P(33426, 31527, 15), up = P(33427, 31528, 15), kind = "Adventurers Bane", count = 3 },
		{ from = P(33432, 31519, 15), to = P(33442, 31528, 15), arrival = P(33441, 31527, 15), up = P(33442, 31528, 15), kind = "Adventurers Nemesis", count = 3 },
	},
	exits = {
		{ P(33434, 31509, 15), P(33119, 31670, 7) },
		{ P(33410, 31496, 15), P(32299, 31698, 8) },
		{ P(33420, 31515, 15), P(32299, 31698, 8) },
		{ P(33448, 31501, 15), P(33491, 31317, 7) },
		{ P(33439, 31511, 15), P(33491, 31317, 7) },
	},
}
local Q = C.P2

-- family numbers (ours where not marked)
C.N.crystalTarget = 25 -- BR 50
C.N.crystalStart = 200 -- BR/EN
C.N.crystalBonus = 10 -- BR/EN
C.N.crateCooldown = 15 -- BR
C.N.machineGood = 3 -- BR 5
C.N.tickEvery = 7 -- BR "about 7"
C.N.doctorPoints = 540 -- BR (EN 540 s)
C.N.doctorRange = 3

C.REFLECT = {
	["Morshabaal"] = { 0.5, 0.5, cancel = true }, -- BR
	["Ominous Pillar"] = { 3, 3, cancel = true }, -- BR
	["Cellar Rat"] = { 0.01, 0.03 }, -- BR
	["Adventurers Bane"] = { 14, 16 }, -- BR
	["Adventurers Nemesis"] = { 3, 5 }, -- BR
}

local function inBox(pos, box)
	return pos.x >= box.from.x and pos.x <= box.to.x and pos.y >= box.from.y and pos.y <= box.to.y and pos.z == box.from.z
end

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end

local msg = C.msg
local teleport = C.teleport

-- ===== Trashcans of part 2 =====
function C.trashDest2(position, q)
	if position == C.TRASH.edron then
		return q >= 10 and Q.shabaalArrival or false
	elseif position == C.TRASH.roomNorthWest then
		return q >= 12 and Q.oopsArrival or false
	elseif position == C.TRASH.grayBeach then
		return q >= 14 and Q.dockArrival or false
	end
	return nil
end

-- Damage reflection (BR): returns the damage to keep.
function C.reflect(creature, attacker, primaryDamage, primaryType, secondaryDamage)
	local r = C.REFLECT[creature:getName()]
	if not r then
		return primaryDamage, secondaryDamage
	end
	if attacker and attacker:isPlayer() then
		local total = math.abs(primaryDamage or 0) + math.abs(secondaryDamage or 0)
		local factor = r[1] + (r[2] - r[1]) * math.random()
		local back = math.floor(total * factor + 0.5)
		if back > 0 then
			C.hurt(attacker, back, back, primaryType)
		end
	end
	if r.cancel then
		return 0, 0
	end
	return primaryDamage, secondaryDamage
end

-- C.hurt with an element (part 1's has physical only)
local hurtPhysical = C.hurt
function C.hurt(player, min, max, combatType)
	if combatType and type(player) == "userdata" then
		doTargetCombatHealth(0, player, combatType, -min, -max, CONST_ME_NONE)
		return
	end
	return hurtPhysical(player, min, max)
end

local function spawn(t, name, pos)
	local m = Game.createMonster(name, pos, false, true)
	if m then
		t.mons[#t.mons + 1] = m:getId()
	end
	return m
end

local function gather(player, need, key, box, squares)
	return C.gather(player, need, key, box, squares)
end

-- ===== In Charge =====
function C.useShabaalLever(player)
	local list = gather(player, 10, "crystals-next", nil, Q.shabaalLanes)
	if not list then
		return true
	end
	C.startCrystals(list)
	return true
end

function C.disguise(player, seconds)
	local c = Condition(CONDITION_OUTFIT)
	c:setTicks(seconds * 1000)
	c:setOutfit({ lookType = 21 })
	player:addCondition(c)
end

function C.startCrystals(list, options)
	local t = C.startTask("crystals", list, "crystals-next", options)
	t.mons = {}
	t.count = 0
	local box = spawn(t, "Crystal Collection Box", Q.collection)
	t.box = box and box:getId()
	C.setIcon(box, 0)
	spawn(t, "Orshabaal (Replica)", Q.orshabaal)
	spawn(t, "Morshabaal (Replica)", Q.morshabaal)
	for _, pos in ipairs(Q.pillars) do
		spawn(t, "Ominous Pillar", pos)
	end
	for _ = 1, 4 do
		local pos = C.freeSquare(Q.impBox)
		if pos then
			spawn(t, "Servant Imp", pos)
		end
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		e.entry.points = C.N.crystalStart
		e.entry.cool = 0
		C.setIcon(e.player, e.entry.points)
		C.disguise(e.player, e.entry.points)
		teleport(e.player, Q.caveArrival)
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		msg(e.player, "Cheaty casts her spell: you look like a harmless rat. Take crystals from the crates in the north-west and bring them to the Crystal Collection Box by the way out.") -- ours
	end
	return t
end

local function dropCrystals(player)
	if player.getItemCount and player:getItemCount(C.ITEM.crystal) > 0 and player.removeItem then
		player:removeItem(C.ITEM.crystal, player:getItemCount(C.ITEM.crystal))
	end
	if player.removeCondition then
		player:removeCondition(CONDITION_DRUNK)
	end
end
C.dropCrystals = dropCrystals

function C.crystalsTick(t)
	if t.done then
		return
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		e.entry.points = e.entry.points - 1
		C.setIcon(e.player, e.entry.points)
		if e.entry.points <= 0 then
			t.players[e.cid] = nil
			C.removeIcon(e.player)
			dropCrystals(e.player)
			teleport(e.player, C.EDRON_OUT)
			msg(e.player, "Cheaty's spell wears off and the demons notice you. You flee!") -- ours
		end
	end
end

function C.takeCrystal(player)
	local t = C.task
	local e = t and t.kind == "crystals" and t.players[player:getId()]
	if not e or t.done then
		return false
	end
	if e.cool > t.n then
		msg(player, "The crystals are still too hot to grab. Wait a moment.") -- ours
		return true
	end
	if player:getItemCount(C.ITEM.crystal) > 0 then
		msg(player, "You can carry only one of these crystals.") -- ours
		return true
	end
	e.cool = t.n + C.N.crateCooldown
	player:addItem(C.ITEM.crystal, 1)
	local drunk = Condition(CONDITION_DRUNK)
	drunk:setTicks(-1)
	player:addCondition(drunk)
	msg(player, "You take an immensely powerful crystal. You feel drunk with power!") -- ours (EN: drunk with power)
	return true
end

function C.handInCrystal(player, item, target)
	local t = C.task
	local e = t and t.kind == "crystals" and t.players[player:getId()]
	if not e or t.done or not target or not target.getId or target:getId() ~= t.box then
		return false
	end
	item:remove(1)
	if player.removeCondition then
		player:removeCondition(CONDITION_DRUNK)
	end
	t.count = t.count + 1
	C.setIcon(target, t.count)
	e.points = e.points + C.N.crystalBonus
	C.setIcon(player, e.points)
	C.disguise(player, e.points)
	target:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
	if t.count >= C.N.crystalTarget then
		t.done = true
		for _, x in ipairs(C.taskPlayers(t)) do
			if C.get(x.player) == 10 then
				C.set(x.player, 11)
			end
			C.removeIcon(x.player)
			dropCrystals(x.player)
			msg(x.player, "The Crystal Collection Box is full. Leave the cave and tell the Draccoon.") -- ours
		end
	end
	return true
end

-- ===== Ooopsy You Did It Again! =====
C.MACHINE_ITEMS = {
	{ id = 3123, line = "Next! Let's try harder!" },
	{ id = 3280, line = "More luck next time!" },
	{ id = 3011, line = "Boooring!" },
	{ id = 5903, line = "Meh. Crap!" },
	{ id = 3264, name = "the famous sword of fury", line = "Oh shhh...shouldn't have happened!! It's THE SWORD OF FURY!! Put it back! Fast! Or we are in some real trouble!!" },
	{ id = 3119, name = "the broken sword of fury", line = "WHAT HAVE YOU DONE!! YOU BROKE IT!!! Uhm, better we regoupin in my lair. Out of here!" },
} -- items and lines: TibiaWiki BR/EN; the two swords of fury have no client object we know: a sword and a broken sword with their names

function C.useDoorLever2(player)
	local list = gather(player, 12, "machine-next", Q.oops)
	if not list then
		return true
	end
	C.startMachine(list)
	return true
end

function C.startMachine(list, options)
	local t = C.startTask("machine", list, "machine-next", options)
	t.mons = {}
	t.round = 0
	t.good = 0
	t.started2 = false
	local d = spawn(t, "The Draccoon (Machine)", Q.draccoon)
	t.draccoon = d and d:getId()
	for _, e in ipairs(C.taskPlayers(t)) do
		teleport(e.player, Q.machineArrival)
	end
	if d then
		d:say("Hello, friend! Come here. You'll have the honour to pull the lever in front of me to start the machine!", TALKTYPE_MONSTER_SAY) -- BR
	end
	return t
end

local function draccoonSay(t, text, pos)
	local d = C.creature(t.draccoon)
	if d then
		if pos then
			d:say(text, TALKTYPE_MONSTER_SAY, false, nil, pos)
		else
			d:say(text, TALKTYPE_MONSTER_SAY)
		end
	end
end

function C.useStartLever(player, item)
	local t = C.task
	if not t or t.kind ~= "machine" or not t.players[player:getId()] then
		return false
	end
	if item and item.transform then
		item:transform(item:getId() == C.ITEM.startLever and C.ITEM.startLever + 1 or C.ITEM.startLever)
	end
	if t.started2 or t.done then
		return true
	end
	t.started2 = true
	t.nextTick = t.n + 2
	draccoonSay(t, "Pull the right levers in time to proceed the calibration!!") -- BR
	return true
end

function C.machineTick(t)
	if not t.started2 or t.done then
		return
	end
	if t.n >= t.nextTick then
		t.active = math.random(#Q.levers)
		t.nextTick = t.n + C.N.tickEvery
		local pos = Q.levers[t.active]
		pos:sendMagicEffect(CONST_ME_GREEN_RINGS)
		draccoonSay(t, "<Tick>", pos)
	end
end

function C.pullMachineLever(player, item, pos)
	local t = C.task
	if not t or t.kind ~= "machine" or not t.players[player:getId()] then
		return false
	end
	if item and item.transform then
		item:transform(item:getId() == C.ITEM.lever and C.ITEM.lever + 1 or C.ITEM.lever)
	end
	if not t.started2 or t.done or not t.active or Q.levers[t.active] ~= pos then
		return true
	end
	t.active = nil
	t.good = t.good + 1
	pos:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	if t.good >= C.N.machineGood then
		t.good = 0
		C.machineItem(t)
	end
	return true
end

function C.machineItem(t)
	t.round = t.round + 1
	local tile = Tile(Q.itemSpot)
	for _, it in ipairs(tile and tile:getItems() or {}) do
		if it:getActionId() == IMMOVABLE_ACTION_ID then
			it:remove()
		end
	end
	local def = C.MACHINE_ITEMS[t.round]
	local item = Game.createItem(def.id, 1, Q.itemSpot)
	if item then
		item:setActionId(IMMOVABLE_ACTION_ID)
		if def.name then
			item:setName(def.name)
		end
	end
	Q.itemSpot:sendMagicEffect(CONST_ME_TELEPORT)
	draccoonSay(t, def.line)
	if t.round >= #C.MACHINE_ITEMS then
		t.done = true
		for _, e in ipairs(C.taskPlayers(t)) do
			if C.get(e.player) == 12 then
				C.set(e.player, 13)
			end
		end
	end
end

-- ===== Lost in Translation =====
C.DOCTOR_LINES = {
	"There you are, peasants! Prove your worth! Clear my cellar of Rats and return here! The clock is ticking.",
	"The clock is ticking! If you want to learn about bonelord language, clean to my lower cellar too!",
	"MUHAHAHA! Now scurry and clean my deepest cellar, you lowly minions!",
} -- BR
C.DOCTOR_END = {
	"Oh well, you did it! I guess I owe the Draccoon it's answers after all. So listen and be enlightened!",
	"Actually to translate bonelord language is kind of easy! That is, if you know ONE secret <chuckles>!",
	"The one thing that you have to know, that even you are able to translate this language is ...",
	"<snickers> Well, the secre... Uh? ... What ... is this... ? In the sky???",
	"<snickers>Uhng!!! <CRACK> WHACK!",
} -- BR

function C.usePaddle(player)
	local list = gather(player, 14, "rudebert-next", Q.dock)
	if not list then
		return true
	end
	C.startRudebert(list)
	return true
end

function C.startRudebert(list, options)
	local t = C.startTask("rudebert", list, "rudebert-next", options)
	t.mons = {}
	t.stage = 0 -- 0 waiting for the doctor's first task; 1-3 a cellar open; cleared waits for the doctor again
	t.cellarMons = {}
	local d = spawn(t, "Doctor Rudebert Evul", Q.doctor)
	t.doctor = d and d:getId()
	for _, e in ipairs(C.taskPlayers(t)) do
		e.entry.points = C.N.doctorPoints
		C.setIcon(e.player, e.entry.points)
		teleport(e.player, Q.houseArrival)
	end
	return t
end

local function doctorSay(t, text)
	local d = C.creature(t.doctor)
	if d then
		d:say(text, TALKTYPE_MONSTER_YELL)
	end
end

function C.cellarCleared(t)
	if t.stage < 1 then
		return false
	end
	for _, cid in ipairs(t.cellarMons) do
		if C.creature(cid) then
			return false
		end
	end
	return true
end

function C.openCellar(t, s)
	t.stage = s
	t.waiting = false
	t.cellarMons = {}
	local cel = Q.cellars[s]
	for _ = 1, cel.count do
		local pos = C.freeSquare(cel)
		local m = pos and spawn(t, cel.kind, pos)
		if m then
			t.cellarMons[#t.cellarMons + 1] = m:getId()
		end
	end
	doctorSay(t, C.DOCTOR_LINES[s])
end

function C.rudebertTick(t)
	if t.done then
		return
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		e.entry.points = e.entry.points - 1
		C.setIcon(e.player, e.entry.points)
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		if e.entry.points <= 0 then
			C.fail("Time is up.", Q.exits[5][2]) -- ours
			return
		end
	end
	local d = C.creature(t.doctor)
	if not d or t.ending then
		return
	end
	local ready = t.stage == 0 or (C.cellarCleared(t) and t.waiting)
	if not ready then
		return
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		if near(e.player:getPosition(), d:getPosition(), C.N.doctorRange) then
			if t.stage >= #Q.cellars then
				C.doctorEnd(t)
			else
				C.openCellar(t, t.stage + 1)
			end
			return
		end
	end
end

-- The doctor's door: down to the cellar of the moment.
function C.cellarDoor(player, fromPosition)
	local t = C.task
	if not t or t.kind ~= "rudebert" or not t.players[player:getId()] or t.stage < 1 or t.waiting then
		player:teleportTo(fromPosition, true)
		msg(player, "The door is locked.") -- ours
		return false
	end
	teleport(player, Q.cellars[t.stage].arrival)
	return true
end

-- Back up from a cellar: once it is cleared, everyone goes up together (BR).
function C.cellarUp(player)
	local t = C.task
	if not t or t.kind ~= "rudebert" or not t.players[player:getId()] then
		teleport(player, Q.houseArrival)
		return true
	end
	if C.cellarCleared(t) and not t.waiting then
		t.waiting = true
		for _, e in ipairs(C.taskPlayers(t)) do
			teleport(e.player, Q.houseArrival)
		end
	else
		teleport(player, Q.houseArrival)
	end
	return true
end

function C.doctorEnd(t)
	t.ending = true
	for i, line in ipairs(C.DOCTOR_END) do
		addEvent(function()
			if C.task ~= t then
				return
			end
			doctorSay(t, line)
			if i == #C.DOCTOR_END then
				C.doctorCrushed(t)
			end
		end, (i - 1) * 3000)
	end
end

function C.doctorCrushed(t)
	local d = C.creature(t.doctor)
	local pos = d and d:getPosition() or Q.doctor
	Position(pos.x - 6, pos.y - 6, pos.z):sendDistanceEffect(pos, CONST_ANI_LARGEROCK)
	pos:sendMagicEffect(CONST_ME_GROUNDSHAKER)
	if d then
		d:remove()
	end
	t.doctor = nil
	t.done = true
	for _, e in ipairs(C.taskPlayers(t)) do
		if C.get(e.player) == 14 then
			C.set(e.player, 15)
		end
		C.removeIcon(e.player)
		msg(e.player, "The Fryclops fell out of the sky, right onto the doctor! Tell the Draccoon.") -- ours
	end
end

-- ===== Ways out (action id 48828) =====
function C.wayOut(player, position, fromPosition)
	if position == Q.cellarDoor then
		return C.cellarDoor(player, fromPosition)
	end
	for _, cel in ipairs(Q.cellars) do
		if position == cel.up then
			return C.cellarUp(player)
		end
	end
	for _, e in ipairs(Q.exits) do
		if position == e[1] then
			if C.task and C.task.players[player:getId()] then
				C.task.players[player:getId()] = nil
				C.removeIcon(player)
			end
			teleport(player, e[2])
			return true
		end
	end
	return false
end

-- ===== Task kinds =====
C.KINDS.crystals = {
	inside = function(pos)
		return inBox(pos, Q.cave)
	end,
	out = C.EDRON_OUT,
	limit = 30 * 60, -- the personal points decide; ours
	tick = function(t)
		C.crystalsTick(t)
	end,
}
C.KINDS.machine = {
	inside = function(pos)
		return inBox(pos, Q.machine)
	end,
	out = P(32299, 31698, 8),
	tick = function(t)
		C.machineTick(t)
	end,
}
C.KINDS.rudebert = {
	inside = function(pos)
		if inBox(pos, Q.house) then
			return true
		end
		for _, cel in ipairs(Q.cellars) do
			if inBox(pos, cel) then
				return true
			end
		end
		return false
	end,
	out = P(33491, 31317, 7),
	limit = C.N.doctorPoints + 30,
	tick = function(t)
		C.rudebertTick(t)
	end,
}

-- ===== The Draccoon, missions 4-6 (BR) =====
C.DRACCOON.machine = {
	"Now we will put the charged machine to good use! Meet me at the Fryclops' cellar. ...",
	"Take the entrance in the Ghostlands, the one you already know, but then use the trash can to the left! See you there!",
}
C.DRACCOON.noSword = { "We need an ordinary spike sword as a replacement for the sword of fury, that you broke. You have no spike sword with you!" }
C.DRACCOON.bonelord = {
	"Well that spike sword will do! I am pretty sure, no one will notice the difference at a distance. ...",
	"With that problem out of the way, we finally have some breathing space. Before I got caught I paid some mad scientist a hefty sum of money to crack for me the code of the bonelord language. ...",
	"With 20 years of time I figure, he should have some results ready. ...",
	"Though I actually already forgot why I needed that knowledge at all, I've paid for it and I am determined it should be mine! As far as I heard that genius is still obsessed with the hive and is experimenting on it. ...",
	"Travel to this forsaken island of Quirefang and get me the promised secret of the bonelord language! Be aware however, that the good doctor is a difficult person to deal with. ...",
	"Just do what he might ask of you to prove your 'worth'. As he is too eager to continue his studies, it shouldn't take long.",
}
C.DRACCOON.bullwreck = {
	"Oh, well he wasn't that nice anyway and preventing him from weaponizing the hive was probably a good thing. ...",
	"Meanwhile I was talking about the little unfortunate incident with friends on Rookgaard. I learned they fear an invasion on their island is planned. ...",
	"I double checked it through my network of acquaintances and things are even more dire than it seemed! An ancient race of bulltaurs is determined to show the 'lesser' minotaurs, how a proper invasion is done! ...",
	"They are preparing their invasion force and are creating a portal that would gate them into the temple of Rookgaard! They have to be stopped! ...",
	"Luckily enough they are using stolen, gnomish technology, which they don't fully understand. The machine was supposed to deliver supplies to Rookgaard was unfortunately pre-calibrated. ...",
	"Yet from contacts in the adventurers guild we acquired coordinates for a new calibration matrix that will target a necropolis of the bonelords! The bulltaurs are up for a nasty surprise! ...",
	"And you will have the honor of becoming the saviour of Rookgaard and reprogram the machine to sent their invasion force right into a bonelord city!",
}

function C.draccoonMission2(player, q)
	local D = C.DRACCOON
	if q == 10 then
		return { "Go to the abandoned tower in Edron, close to the stone circle, and steal those crystals! Cheaty is waiting there." } -- ours
	elseif q == 11 then
		C.set(player, 12)
		return D.machine
	elseif q == 12 then
		return { "Meet me at the Fryclops' cellar! Use the trash can to the left in the Ghostlands." } -- ours
	elseif q == 13 then
		if player:getItemCount(C.ITEM.spikeSword) < 1 then
			return D.noSword
		end
		player:removeItem(C.ITEM.spikeSword, 1)
		C.set(player, 14)
		return D.bonelord
	elseif q == 14 then
		return { "Get me the secret of the bonelord language! Look for the trash can on Gray Beach." } -- ours
	elseif q == 15 then
		C.set(player, 16)
		return D.bullwreck
	end
	return { "We are still preparing the next step. Come back later, my friend!" } -- ours (part 3 is not built yet)
end

-- ===== Quest log, missions 4-6 =====
local describe1 = C.describe
function C.describe(player)
	local q = C.get(player)
	local texts = {
		[10] = "Steal infernal power crystals for the machine: the trash can at the abandoned tower in Edron, close to the stone circle, leads to Cheaty and her lever.",
		[11] = "The Crystal Collection Box is full. Report to the Draccoon.",
		[12] = "Meet the Draccoon at the Fryclops' cellar: take the Ghostlands entrance and then the trash can to the left.",
		[13] = "Oops, you broke the sword of fury. Bring the Draccoon an ordinary spike sword as a replacement.",
		[14] = "Get the secret of the bonelord language from the mad doctor: the trash can on Gray Beach (Quirefang).",
		[15] = "The Fryclops fell on the doctor. Report to the Draccoon.",
		[16] = "Stop the bulltaurs' invasion of Rookgaard by reprogramming their machine.",
	}
	if q >= 10 then
		return texts[math.min(q, 16)]
	end
	return describe1(player)
end

-- ===== Startup =====
function C.startup2()
	local tile = Tile(C.TRASH.grayBeach)
	if tile and not tile:getItemById(C.ITEM.trashcan) then
		Game.createItem(C.ITEM.trashcan, 1, C.TRASH.grayBeach)
	end
	for _, pos in ipairs(Q.crates) do
		local t = Tile(pos)
		local crate = t and t:getItemById(C.ITEM.crate)
		if crate then
			crate:setName("unfathomable power crystals")
			crate:setAttribute(ITEM_ATTRIBUTE_ARTICLE, "")
		end
	end
end
