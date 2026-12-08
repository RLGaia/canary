-- Gaia Family server: 20 Years a Cook Quest, part 4 (2026-12-08): Trash of the Titans (Rascalio, the pirate docks, the
-- Pirate Ship and the Titano Dragon), the Draccoon Herald outfit and addons, and Nimmersatt's Brood (the breeding
-- ground's trash cans and the Dragon Pack). Extends FamilyCook (family_twenty_years_cook.lua, _part2.lua, _part3.lua).
-- Rodrigo (2026-12-08): own rooms where the map lacks them, family numbers.
--
-- Our map has the Zao trash cans (33187,31190,7 and 33216,31126,14; upstream's dragolisk_teleport.lua moved everyone
-- through them, now it asks FamilyCook.trashcan first), the whole breeding ground with its Wardragons,
-- Dragolisks and Mega Dragons, and the Dragon Pack lever room (lever 33259,31061,13, five carpet squares east of it).
-- Missing and ours (twenty_years_cook_rooms.py, floor 15): the pirate docks, the ship, the sea (33478-33524,
-- 31482-31514) and the Dragon Pack arena (33478-33504,31516-31541).
--
-- Sources: TibiaWiki BR backup "20 Years a Cook Quest" and "Draccoon Herald Outfits Quest" (Rascalio's and the
-- Draccoon's lines, the dock and the teleport to the ship, the helm as the lever, up to five players, 100 points lost
-- 2 at a time to storms, the Pirate Ship and the Titano Dragon, the bolt from the dock in the south, the Pirate Ship in
-- the south-west, the dragon in the north centre, the enchanted bolt from the wreck; the seven levers, each dragon's
-- feature and what heals it, the grate in the south, the addon items); TibiaWiki EN "20 Years a Cook Quest/Spoiler"
-- (10 minutes at sea, 15 minutes for the dragons, features passed on to every later dragon, the treasure chest in the
-- south), creature and item pages (Pirate Ship 300 health, the Titano Dragon heals 10-250, Dragon Hoard 600,000
-- experience and loot, item ids 44351/44352).
local C = FamilyCook
local P = function(x, y, z)
	return Position(x, y, z)
end

C.TRASH.zao = P(33187, 31190, 7)
C.TRASH.zaoArrival = P(33186, 31190, 7) -- upstream's dragolisk_teleport.lua squares
C.TRASH.breeding = P(33216, 31126, 14)
C.TRASH.breedingArrival = P(33217, 31123, 14)

C.ITEM.bolt = 44351
C.ITEM.enchantedBolt = 44352
C.ITEM.wreck = 5450 -- wrecked figurehead: the Pirate Ship's wreck (look ours)
C.ITEM.bars = 2184
C.ITEM.wings = 44754
C.ITEM.insignia = 44753
C.ITEM.lever = 8911

C.OUTFIT = { female = 1723, male = 1722 } -- Draccoon Herald (outfits.xml)
C.ACHIEVEMENT = "The Rule of Raccool" -- BR: both addons

C.P4 = {
	meriana = P(32302, 32538, 7), -- next to Rascalio (BR 32301,32538,7)
	docks = { from = P(33479, 31506, 15), to = P(33484, 31512, 15) },
	dockArrival = P(33481, 31511, 15),
	dockToShip = P(33481, 31506, 15),
	dockBoat = P(33479, 31512, 15),
	ship = { from = P(33479, 31484, 15), to = P(33485, 31490, 15) },
	shipArrival = P(33482, 31489, 15),
	helm = P(33482, 31485, 15),
	shipBoat = P(33479, 31490, 15),
	sea = { from = P(33489, 31484, 15), to = P(33522, 31512, 15) },
	start = { P(33520, 31494, 15), P(33520, 31496, 15), P(33520, 31498, 15), P(33520, 31500, 15), P(33520, 31502, 15) },
	ballista = P(33505, 31512, 15),
	pirateShip = P(33492, 31509, 15), -- BR: the south-west corner
	titano = P(33506, 31486, 15), -- BR: the north centre
	storms = 4,
	-- Nimmersatt's Brood
	broodLever = P(33259, 31061, 13),
	broodLanes = { P(33260, 31061, 13), P(33261, 31061, 13), P(33262, 31061, 13), P(33263, 31061, 13), P(33264, 31061, 13) },
	leverRoom = P(33262, 31063, 13),
	arena = { from = P(33478, 31516, 15), to = P(33504, 31541, 15) },
	arenaArrival = P(33491, 31532, 15),
	dragonSpot = P(33491, 31525, 15),
	grate = P(33491, 31535, 15),
	chest = P(33491, 31538, 15),
	exits = {
		{ P(33480, 31534, 15), P(33262, 31063, 13) },
		{ P(33493, 31538, 15), P(33262, 31063, 13) },
	},
}
local R4 = C.P4
R4.arenaLevers = {}
C.DRAGONS = { "Maliz", "Vengar", "Bruton", "Greedok", "Vilear", "Crultor", "Despor" } -- the levers from left to right (EN/BR)
for i, name in ipairs(C.DRAGONS) do
	R4.arenaLevers[i] = { pos = P(33482 + 3 * (i - 1), 31518, 15), name = name }
end

C.N4 = {
	points = 100, -- BR
	loss = 2, -- BR: points are lost 2 at a time
	seaLimit = 10 * 60, -- EN
	pirateRange = 6, pirateEvery = 2, -- ours
	waveRange = 6, waveEvery = 3, -- ours
	titanoHeal = { 10, 250 }, titanoHealEvery = 5, -- EN range, interval ours
	boltDamage = 100, -- ours (the Pirate Ship has 300, EN)
	enchantedDamage = 200, -- ours (the Titano Dragon has 2000, ours)
	enchantedCooldown = 2, -- ours
	boltRange = 7, -- ours
	broodLimit = 15 * 60, -- EN
	hoardExperience = 600000, -- EN (Dragon Hoard)
	afterVictory = 5 * 60, -- ours: time to open the chest
	boatLook = 1763, -- a small boat (ours, as the Podzilla boats; BR: you become a ship)
}
local N4 = C.N4

-- The features (BR/EN names); numbers and intervals ours.
C.FEATURES = {
	Maliz = { kind = "chain", every = 6 },
	Vengar = { kind = "fear", every = 12 },
	Bruton = { kind = "heal", every = 10 },
	Greedok = { kind = "hex", every = 10 },
	Vilear = { kind = "drain", every = 6 },
	Crultor = { kind = "root", every = 12 },
	Despor = { kind = "debuff", every = 15 },
}
-- What heals each dragon (BR/EN; EN gives -1000%, -100% or -50%: ours, the hit heals as much as it would have hurt).
C.HEALED_BY = {
	Maliz = COMBAT_EARTHDAMAGE,
	Vengar = COMBAT_FIREDAMAGE,
	Greedok = COMBAT_DEATHDAMAGE,
	Vilear = COMBAT_ENERGYDAMAGE,
	Crultor = COMBAT_ICEDAMAGE,
}

local inBox = C.inBox
local msg = C.msg
local teleport = C.teleport

-- A creature brought to 0 health dies a moment later: count it as dead at once.
local function alive(cid)
	local c = C.creature(cid)
	if c and c:getHealth() > 0 then
		return c
	end
	return nil
end
C.alive = alive

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end

-- ===== Trashcans =====
local trash3 = C.trashDest2
function C.trashDest2(position, q)
	if position == C.TRASH.zao then
		return q >= 23 and C.TRASH.breedingArrival or false
	elseif position == C.TRASH.breeding then
		return C.TRASH.zaoArrival
	end
	return trash3(position, q)
end

-- ===== Rascalio (BR) =====
function C.rascalioSay(player, message, topic)
	local q = C.get(player)
	if topic == 1 then
		if MsgContains(message, "yes") then
			teleport(player, R4.dockArrival)
			return { "Here we go!" }, nil -- BR
		end
		return { "As you wish." }, nil -- ours
	end
	if MsgContains(message, "mission") then
		if q >= 21 then
			return { "I have spoken to our contacts and asked in old favours to arrange your transportation. Just ask for a passage." }, nil -- BR
		end
		return { "I have no mission for you." }, nil -- ours
	end
	if MsgContains(message, "passage") then
		if q >= 21 then
			return { "Do you want to travel to the pirate docks, yes or no?" }, 1 -- BR
		end
		return { "I only take friends of the Draccoon on a passage." }, nil -- ours
	end
	return nil, topic
end

-- ===== Trash of the Titans =====
local function setBoat(player, on)
	if on then
		local outfit = Condition(CONDITION_OUTFIT)
		outfit:setTicks(N4.seaLimit * 1000 + 5000)
		outfit:setOutfit({ lookTypeEx = N4.boatLook })
		player:addCondition(outfit)
	else
		player:removeCondition(CONDITION_OUTFIT)
	end
end
C.setBoat = setBoat

function C.useHelm(player)
	local list = C.gather(player, 21, "titano-next", R4.ship)
	if not list then
		return true
	end
	C.startTitano(list)
	return true
end

function C.startTitano(list, options)
	local t = C.startTask("titano", list, "titano-next", options)
	t.mons = {}
	local function spawn(name, pos)
		local m = Game.createMonster(name, pos, false, true)
		if m then
			t.mons[#t.mons + 1] = m:getId()
			return m:getId()
		end
	end
	t.pirate = spawn("Pirate Ship", R4.pirateShip)
	t.titano = spawn("Titano Dragon", R4.titano)
	for _ = 1, R4.storms do
		local pos = C.freeSquare(R4.sea)
		if pos then
			spawn("Storm", pos)
		end
	end
	local slot = 0
	for _, e in ipairs(C.taskPlayers(t)) do
		slot = slot + 1
		e.entry.points = N4.points
		C.setIcon(e.player, e.entry.points)
		setBoat(e.player, true)
		teleport(e.player, R4.start[math.min(slot, #R4.start)])
		msg(e.player, "You are a ship now! Take a ballista bolt from the dock in the south, sink the Pirate Ship in the south-west and bring down the Titano Dragon in the north with its enchanted bolts. Keep away from the storms!") -- ours
	end
	return t
end

function C.losePoints(t, cid, amount, effect)
	local e = t.players[cid]
	local p = C.player(cid)
	if not e or not p or not e.points then
		return
	end
	e.points = math.max(0, e.points - amount)
	C.setIcon(p, e.points)
	if effect then
		p:getPosition():sendMagicEffect(effect)
	end
	if e.points <= 0 then
		t.players[cid] = nil
		C.removeIcon(p)
		setBoat(p, false)
		teleport(p, R4.dockArrival)
		msg(p, "Your ship is sinking! You barely make it back to the docks.") -- ours
	end
end

function C.titanoTick(t)
	local pirate = alive(t.pirate)
	local titano = alive(t.titano)
	if t.pirate and not pirate and not t.wreck then
		t.wreck = R4.pirateShip
		local wreck = Game.createItem(C.ITEM.wreck, 1, R4.pirateShip)
		if wreck then
			wreck:setActionId(C.P2.objectAid)
		end
		R4.pirateShip:sendMagicEffect(CONST_ME_WATERSPLASH)
		for _, e in ipairs(C.taskPlayers(t)) do
			msg(e.player, "The Pirate Ship is sinking! Search its wreck for something useful.") -- ours
		end
	end
	if not titano then
		if t.titano then
			C.titanoVictory(t)
		end
		return
	end
	if t.n % N4.titanoHealEvery == 0 and titano:getHealth() < titano:getMaxHealth() then
		titano:addHealth(math.random(N4.titanoHeal[1], N4.titanoHeal[2]))
		titano:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	end
	local tpos = titano:getPosition()
	local ppos = pirate and pirate:getPosition()
	local inRange = {}
	for _, e in ipairs(C.taskPlayers(t)) do
		local pos = e.player:getPosition()
		-- storms close by (BR)
		for _, spec in ipairs(Game.getSpectators(pos, false, false, 1, 1, 1, 1)) do
			if spec:getName() == "Storm" then
				C.losePoints(t, e.cid, N4.loss, CONST_ME_BIGCLOUDS)
				break
			end
		end
		if ppos and near(pos, ppos, N4.pirateRange) then
			inRange[#inRange + 1] = e
		end
		if t.n % N4.waveEvery == 0 and near(pos, tpos, N4.waveRange) and t.players[e.cid] then
			tpos:sendDistanceEffect(pos, CONST_ANI_FIRE)
			C.losePoints(t, e.cid, N4.loss, CONST_ME_FIREAREA)
		end
	end
	if ppos and #inRange > 0 and t.n % N4.pirateEvery == 0 then
		local e = inRange[math.random(#inRange)]
		if t.players[e.cid] then
			ppos:sendDistanceEffect(e.player:getPosition(), CONST_ANI_LARGEROCK)
			C.losePoints(t, e.cid, N4.loss, CONST_ME_EXPLOSIONAREA)
		end
	end
end

function C.titanoVictory(t)
	t.done = true
	for _, e in ipairs(C.taskPlayers(t)) do
		C.raise(e.player, 22)
		C.removeIcon(e.player)
		setBoat(e.player, false)
		e.player:removeItem(C.ITEM.bolt, e.player:getItemCount(C.ITEM.bolt))
		e.player:removeItem(C.ITEM.enchantedBolt, e.player:getItemCount(C.ITEM.enchantedBolt))
		msg(e.player, "The Titano Dragon is slain! Report to the Draccoon.") -- ours
		teleport(e.player, R4.dockArrival)
	end
	C.endTask(t)
end

function C.takeBolt(player)
	local t = C.task
	if not (t and t.kind == "titano" and t.players[player:getId()]) then
		msg(player, "A ballista with a pile of bolts on the dock.") -- ours
		return true
	end
	if player:getItemCount(C.ITEM.bolt) > 0 then
		msg(player, "You already have a ballista bolt.") -- ours
		return true
	end
	player:addItem(C.ITEM.bolt, 1)
	msg(player, "You take a ballista bolt.") -- ours
	return true
end

function C.searchWreck(player)
	local t = C.task
	if not (t and t.kind == "titano" and t.players[player:getId()]) then
		return true
	end
	if player:getItemCount(C.ITEM.enchantedBolt) > 0 then
		msg(player, "You already have an enchanted ballista bolt.") -- ours
		return true
	end
	player:addItem(C.ITEM.enchantedBolt, 1)
	msg(player, "You find an enchanted ballista bolt in the wreck.") -- ours
	return true
end

-- A bolt used on a creature, as one uses a rune (EN).
function C.useBolt(player, item, target)
	local t = C.task
	if not (t and t.kind == "titano" and t.players[player:getId()]) then
		msg(player, "You need a ship and a target for this.") -- ours
		return true
	end
	local creature = target and type(target) == "userdata" and target.isCreature and target:isCreature() and target or nil
	if not creature or not near(player:getPosition(), creature:getPosition(), N4.boltRange) then
		msg(player, "Use the bolt on your target, close enough to hit it.") -- ours
		return true
	end
	local enchanted = item:getId() == C.ITEM.enchantedBolt
	local name = creature:getName()
	if enchanted then
		if name ~= "Titano Dragon" then
			msg(player, "Save the enchanted bolt for the Titano Dragon.") -- ours
			return true
		end
		local e = t.players[player:getId()]
		if (e.boltReady or 0) > os.time() then
			msg(player, "The ballista is still being reloaded.") -- ours
			return true
		end
		e.boltReady = os.time() + N4.enchantedCooldown
		player:getPosition():sendDistanceEffect(creature:getPosition(), CONST_ANI_POWERBOLT)
		creature:addHealth(-N4.enchantedDamage, COMBAT_UNDEFINEDDAMAGE)
		return true
	end
	if name == "Titano Dragon" then
		msg(player, "A normal bolt cannot pierce the Titano Dragon's scales.") -- ours
		return true
	elseif name ~= "Pirate Ship" then
		msg(player, "That would be a waste of a bolt.") -- ours
		return true
	end
	player:getPosition():sendDistanceEffect(creature:getPosition(), CONST_ANI_BOLT)
	item:remove(1)
	creature:addHealth(-N4.boltDamage, COMBAT_UNDEFINEDDAMAGE)
	return true
end

C.KINDS.titano = {
	inside = function(pos)
		return inBox(pos, R4.sea)
	end,
	out = R4.dockArrival,
	limit = N4.seaLimit,
	tick = function(t)
		C.titanoTick(t)
	end,
}

-- Boats, bolts and the wreck go when the task ends.
local endTask3 = C.endTask
function C.endTask(t)
	t = t or C.task
	if t and t.kind == "titano" then
		for cid in pairs(t.players) do
			local p = C.player(cid)
			if p then
				setBoat(p, false)
			end
		end
		if t.wreck then
			local tile = Tile(t.wreck)
			local wreck = tile and tile:getItemById(C.ITEM.wreck)
			if wreck then
				wreck:remove()
			end
		end
	elseif t and t.kind == "brood" then
		local d = C.creature(t.active)
		if d then
			d:remove()
		end
		C.closeGrate()
	end
	return endTask3(t)
end

local fail3 = C.fail
function C.fail(text, out)
	local t = C.task
	if t and t.kind == "titano" then
		for cid in pairs(t.players) do
			local p = C.player(cid)
			if p then
				setBoat(p, false)
				p:removeItem(C.ITEM.bolt, p:getItemCount(C.ITEM.bolt))
				p:removeItem(C.ITEM.enchantedBolt, p:getItemCount(C.ITEM.enchantedBolt))
			end
		end
	end
	return fail3(text, out)
end

-- ===== Nimmersatt's Brood: the Dragon Pack =====
function C.useBroodLever(player, item)
	if item and item.transform then
		item:transform(item:getId() == C.ITEM.lever and C.ITEM.lever + 1 or C.ITEM.lever)
	end
	local list = C.gather(player, 23, "brood-next", nil, R4.broodLanes)
	if not list then
		return true
	end
	C.startBrood(list)
	return true
end

function C.closeGrate()
	local tile = Tile(R4.grate)
	if tile and not tile:getItemById(C.ITEM.bars) then
		local bars = Game.createItem(C.ITEM.bars, 1, R4.grate)
		if bars then
			bars:setActionId(C.P2.objectAid)
		end
	end
end

function C.openGrate()
	local tile = Tile(R4.grate)
	local bars = tile and tile:getItemById(C.ITEM.bars)
	if bars then
		bars:remove()
	end
	R4.grate:sendMagicEffect(CONST_ME_POFF)
end

function C.startBrood(list, options)
	local t = C.startTask("brood", list, "brood-next", options)
	t.killed = {}
	t.order = {}
	t.looted = {}
	C.closeGrate()
	for _, e in ipairs(C.taskPlayers(t)) do
		teleport(e.player, R4.arenaArrival)
		msg(e.player, "Nimmersatt's brood awaits you. Pull the levers to call his champions one by one; each one you defeat passes its power on to the next. You have 15 minutes.") -- ours
	end
	return t
end

function C.pullArenaLever(player, item, index)
	if item and item.transform then
		item:transform(item:getId() == C.ITEM.lever and C.ITEM.lever + 1 or C.ITEM.lever)
	end
	local t = C.task
	if not (t and t.kind == "brood" and t.players[player:getId()]) or t.done then
		msg(player, "The lever does not move.") -- ours
		return true
	end
	local name = R4.arenaLevers[index].name
	if t.killed[name] then
		msg(player, name .. " has already been defeated.") -- ours
		return true
	end
	if alive(t.active) then
		msg(player, "Defeat the dragon in the arena first!") -- ours
		return true
	end
	local d = Game.createMonster(name, R4.dragonSpot, false, true)
	if not d then
		return true
	end
	R4.dragonSpot:sendMagicEffect(CONST_ME_TELEPORT)
	t.active = d:getId()
	t.activeName = name
	local inherited = {}
	for _, k in ipairs(t.order) do
		inherited[#inherited + 1] = k
	end
	for _, e in ipairs(C.taskPlayers(t)) do
		msg(e.player, name .. " enters the arena!" .. (#inherited > 0 and (" It carries the power of " .. table.concat(inherited, ", ") .. ".") or "")) -- ours
	end
	return true
end

-- Combats for the features (ours: numbers and looks; Canary's conditions).
local function makeCombat(effect, condition)
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_EFFECT, effect)
	if condition then
		combat:addCondition(condition)
	end
	return combat
end

local fear = Condition(CONDITION_FEARED)
fear:setParameter(CONDITION_PARAM_TICKS, 2000)
local root = Condition(CONDITION_ROOTED)
root:setParameter(CONDITION_PARAM_TICKS, 2000)
local hex = Condition(CONDITION_INTENSEHEX)
hex:setParameter(CONDITION_PARAM_BUFF_DAMAGEDEALT, 75)
hex:setParameter(CONDITION_PARAM_BUFF_HEALINGRECEIVED, 75)
hex:setParameter(CONDITION_PARAM_TICKS, 6000)
local debuff = Condition(CONDITION_ATTRIBUTES)
debuff:setParameter(CONDITION_PARAM_TICKS, 10000)
debuff:setParameter(CONDITION_PARAM_SKILL_MELEEPERCENT, 80)
debuff:setParameter(CONDITION_PARAM_SKILL_DISTANCEPERCENT, 80)
debuff:setParameter(CONDITION_PARAM_SKILL_FISTPERCENT, 80)
debuff:setParameter(CONDITION_PARAM_SKILL_SHIELDPERCENT, 80)
debuff:setParameter(CONDITION_PARAM_STAT_MAGICPOINTSPERCENT, 80)
C.FEATURE_COMBAT = {
	fear = makeCombat(CONST_ME_BLUE_GHOST, fear),
	root = makeCombat(CONST_ME_ROOTS, root),
	hex = makeCombat(CONST_ME_STUN, hex),
	debuff = makeCombat(CONST_ME_GROUNDSHAKER, debuff),
}

local function fightTarget(t, d)
	local target = d:getTarget()
	if target and target:isPlayer() and t.players[target:getId()] then
		return target
	end
	local best, bestDist
	local dpos = d:getPosition()
	for _, e in ipairs(C.taskPlayers(t)) do
		local dist = dpos:getDistance(e.player:getPosition())
		if not bestDist or dist < bestDist then
			best, bestDist = e.player, dist
		end
	end
	return best
end

function C.castFeature(t, d, kind)
	local target = fightTarget(t, d)
	if kind == "heal" then
		d:addHealth(math.random(1500, 3500)) -- BR: up to 7000 (ours: half, with the family half health)
		d:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		return
	end
	if not target then
		return
	end
	if kind == "chain" then
		local hit = { target }
		for _, e in ipairs(C.taskPlayers(t)) do
			if #hit < 3 and e.player:getId() ~= target:getId() and near(e.player:getPosition(), target:getPosition(), 4) then
				hit[#hit + 1] = e.player
			end
		end
		local from = d:getPosition()
		for _, p in ipairs(hit) do
			from:sendDistanceEffect(p:getPosition(), CONST_ANI_ENERGY)
			if Player(p:getId()) then
				doTargetCombatHealth(d, p, COMBAT_ENERGYDAMAGE, -200, -350, CONST_ME_ENERGYHIT)
			end
			from = p:getPosition()
		end
	elseif kind == "drain" then
		if Player(target:getId()) then
			doTargetCombatHealth(d, target, COMBAT_MANADRAIN, -200, -400, CONST_ME_MAGIC_RED)
		end
	elseif kind == "debuff" then
		for _, e in ipairs(C.taskPlayers(t)) do
			if near(e.player:getPosition(), d:getPosition(), 3) then
				C.FEATURE_COMBAT.debuff:execute(d, Variant(e.player:getId()))
			end
		end
	else
		C.FEATURE_COMBAT[kind]:execute(d, Variant(target:getId()))
	end
end

function C.broodTick(t)
	if t.active then
		local d = alive(t.active)
		if not d then
			t.killed[t.activeName] = true
			t.order[#t.order + 1] = t.activeName
			local name = t.activeName
			t.active, t.activeName = nil, nil
			if #t.order >= #C.DRAGONS then
				C.broodVictory(t)
				return
			end
			for _, e in ipairs(C.taskPlayers(t)) do
				msg(e.player, name .. " is defeated! Its power passes on to the next of Nimmersatt's champions. " .. (#C.DRAGONS - #t.order) .. " to go.") -- ours
			end
			return
		end
		local kinds = { C.FEATURES[t.activeName].kind }
		for _, k in ipairs(t.order) do
			kinds[#kinds + 1] = C.FEATURES[k].kind
		end
		for i, kind in ipairs(kinds) do
			local every = 6
			for _, f in pairs(C.FEATURES) do
				if f.kind == kind then
					every = f.every
				end
			end
			if (t.n + i) % every == 0 then
				C.castFeature(t, d, kind)
			end
		end
	end
end

function C.broodVictory(t)
	t.done = true
	t.doneAt = os.time()
	C.openGrate()
	for _, e in ipairs(C.taskPlayers(t)) do
		e.player:addExperience(N4.hoardExperience, true)
		msg(e.player, "All of Nimmersatt's champions are defeated! The grate in the south is open: the Dragon Hoard awaits you.") -- ours
	end
end

function C.openHoard(player)
	local t = C.task
	if not (t and t.kind == "brood" and t.done and t.players[player:getId()]) then
		msg(player, "The chest is locked.") -- ours
		return true
	end
	if t.looted[player:getId()] then
		msg(player, "You already took your share of the Dragon Hoard.") -- ours
		return true
	end
	t.looted[player:getId()] = true
	local mType = MonsterType("Dragon Hoard")
	local loot = mType and mType:generateLootRoll({ factor = 1.0, gut = false }, {}, player) or {}
	local names = {}
	for itemId, e in pairs(loot) do
		e.count = math.max(1, math.floor(e.count))
		names[#names + 1] = e.count .. "x " .. ItemType(itemId):getName()
	end
	local bag = Game.createItem(2854, 1) -- a backpack (ours)
	bag:addLoot(loot)
	if player:addItemEx(bag) ~= RETURNVALUE_NOERROR then
		bag:moveTo(player:getPosition())
	end
	msg(player, "Loot of the Dragon Hoard: " .. (#names > 0 and table.concat(names, ", ") or "nothing") .. ".") -- as the server's loot message
	return true
end

C.KINDS.brood = {
	inside = function(pos, t)
		if not inBox(pos, R4.arena) then
			return false
		end
		return not (t and t.done and os.time() - t.doneAt > N4.afterVictory)
	end,
	out = R4.leverRoom,
	limit = N4.broodLimit,
	tick = function(t)
		C.broodTick(t)
	end,
}

-- After the victory the players have some minutes to open the chest; then the task is over.
local tick3 = C.tick
function C.tick()
	local t = C.task
	if t and t.kind == "brood" and t.done and os.time() - t.doneAt > N4.afterVictory then
		for cid in pairs(t.players) do
			local p = C.player(cid)
			if p and inBox(p:getPosition(), R4.arena) then
				teleport(p, R4.leverRoom)
			end
		end
	end
	return tick3()
end

-- Healing elements (BR/EN): the hit heals instead.
function C.broodHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
	local healer = C.HEALED_BY[creature:getName()]
	if not healer then
		return primaryDamage, secondaryDamage
	end
	local heal = 0
	if primaryType == healer then
		heal = heal + math.abs(primaryDamage or 0)
		primaryDamage = 0
	end
	if secondaryType == healer then
		heal = heal + math.abs(secondaryDamage or 0)
		secondaryDamage = 0
	end
	if heal > 0 then
		creature:addHealth(heal)
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	end
	return primaryDamage, secondaryDamage
end

-- ===== Objects with action id 48829 in the part 4 rooms (called from the part 2 script via part 3) =====
local object3 = C.useObject3
function C.useObject3(player, item, pos)
	if pos == R4.helm then
		return C.useHelm(player)
	elseif pos == R4.ballista then
		return C.takeBolt(player)
	elseif item:getId() == C.ITEM.wreck then
		return C.searchWreck(player)
	elseif pos == R4.chest then
		return C.openHoard(player)
	elseif pos == R4.grate then
		msg(player, "The grate is closed. Defeat all of Nimmersatt's champions first.") -- ours
		return true
	end
	for i, l in ipairs(R4.arenaLevers) do
		if pos == l.pos then
			return C.pullArenaLever(player, item, i)
		end
	end
	return object3(player, item, pos)
end

-- ===== Ways out (action id 48828) =====
local wayOut3 = C.wayOut
function C.wayOut(player, position, fromPosition)
	local dest
	if position == R4.dockToShip then
		dest = R4.shipArrival
	elseif position == R4.dockBoat then
		dest = R4.meriana
	elseif position == R4.shipBoat then
		dest = R4.dockArrival
	else
		for _, e in ipairs(R4.exits) do
			if position == e[1] then
				dest = e[2]
			end
		end
	end
	if not dest then
		return wayOut3(player, position, fromPosition)
	end
	if C.task and C.task.players[player:getId()] then
		C.task.players[player:getId()] = nil
		C.removeIcon(player)
	end
	teleport(player, dest)
	return true
end

-- ===== The Draccoon: the end of the quest (BR) =====
C.DRACCOON.slain = {
	"The Titano Dragon is slain and the world safe, thanks to you! ...",
	"Well a bit more safe at least. In Nimmersatt's breeding grounds there is still this dangerous breed awaiting his call for war. ...",
	"If you are interested, you can from now on access the secret entrance to these lairs by using one of our secret entrances. Just look for one of our trusted trash cans in one of Zao's little palaces. ...",
	"I guess his breeds will put up some challenge and you might even want to face his champions, but that's for you to decide.",
}
C.DRACCOON.decide = { "Well, you have done a lot for me and will want to mind your own business again. Still let me express my gratitude!" }
C.DRACCOON.gratitude = {
	"My friend your help has been invaluable! There are still loose ends and things to do, but that's for me and my other buddies to handle. ...",
	"For you though, I have another, very special appointment! I hereby name you my herald! Go and tell the world: the Draccoon is back! ...",
	"Wear the herald's outfit with pride. And who knows, I might have some other tasks for you eventually, be it even in, say, 5 or even 10 years! Who knows? ...",
	"Oh and I managed to find a way for you to extract Ratha from your mind again. Just use the vial in that shelf over there. This time absolutely nothing bad can happen. <winks>",
}

local mission3 = C.draccoonMission2
function C.draccoonMission2(player, q)
	local D = C.DRACCOON
	if q == 21 then
		return { "Travel to Meriana and look for Rascalio! He will get you a ship to face the Titano Dragon." } -- ours
	elseif q == 22 then
		C.set(player, 23)
		return D.slain
	elseif q == 23 then
		return { D.slain[4] } -- BR (his last line again)
	elseif q == 24 then
		return D.decide
	elseif q >= 25 then
		return { "Go and tell the world: the Draccoon is back!" } -- BR (part of his line)
	end
	return mission3(player, q)
end

-- "decide" and "gratitude" (BR), called from the Draccoon's NPC file before his lore words.
function C.draccoonWord(player, message)
	local q = C.get(player)
	if MsgContains(message, "decide") and q == 23 then
		C.set(player, 24)
		return C.DRACCOON.decide
	elseif MsgContains(message, "gratitude") and (q == 23 or q == 24) then
		C.set(player, 25)
		player:addOutfit(C.OUTFIT.female)
		player:addOutfit(C.OUTFIT.male)
		player:getPosition():sendMagicEffect(CONST_ME_FIREWORK_YELLOW)
		msg(player, "You may wear the Draccoon Herald outfit now.") -- ours
		return C.DRACCOON.gratitude
	end
	return nil
end

-- The potion rack after the quest: Ratha out of your head, and back in (BR).
local rack3 = C.useRack
function C.useRack(player)
	if C.get(player) >= 25 then
		local kv = C.kv(player)
		local out = kv:get("ratha-out") and true or false
		if out then
			kv:remove("ratha-out")
			msg(player, "You drink from the vial. Ratha is back in your head, mumbling as usual.") -- ours
		else
			kv:set("ratha-out", 1)
			msg(player, "You drink from the vial. Ratha's voice in your head falls silent.") -- ours
		end
		player:getPosition():sendMagicEffect(CONST_ME_GHOST_SMOKE)
		return true
	end
	return rack3(player)
end

-- ===== Addons (BR: use the item) =====
function C.useAddonItem(player, item)
	if not (player:hasOutfit(C.OUTFIT.female) or player:hasOutfit(C.OUTFIT.male)) then
		msg(player, "Only the Draccoon's herald knows what to do with this.") -- ours
		return true
	end
	local addon = item:getId() == C.ITEM.wings and 1 or 2
	if player:hasOutfit(C.OUTFIT.female, addon) or player:hasOutfit(C.OUTFIT.male, addon) then
		msg(player, "You already have this part of the herald's outfit.") -- ours
		return true
	end
	item:remove(1)
	player:addOutfitAddon(C.OUTFIT.female, addon)
	player:addOutfitAddon(C.OUTFIT.male, addon)
	player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
	msg(player, addon == 1 and "You put on the herald's wings!" or "You pin on the herald's insignia!") -- ours
	if (player:hasOutfit(C.OUTFIT.female, 3) or player:hasOutfit(C.OUTFIT.male, 3)) and player.addAchievement then
		player:addAchievement(C.ACHIEVEMENT)
	end
	return true
end

-- ===== Quest log =====
local describe3 = C.describe
function C.describe(player)
	local q = C.get(player)
	local texts = {
		[21] = "Travel to Meriana and look for Rascalio in the north-west of the island. He will get you a ship to face the Titano Dragon.",
		[22] = "The Titano Dragon is slain. Report to the Draccoon.",
		[23] = "Nimmersatt's breeding ground is open to you: the trash can in the Temple of Equilibrium in Zao. The Draccoon still has something to tell you.",
		[24] = "The Draccoon wants to show you his gratitude.",
		[25] = "You are the Draccoon's herald! Nimmersatt's breeding ground is open to you through the trash can in Zao's Temple of Equilibrium, where his champions await.",
	}
	if q >= 21 then
		return texts[math.min(q, 25)]
	end
	return describe3(player)
end
