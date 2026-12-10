-- Gaia Family server: The Rise of Podzilla Quest, part 4 (2026-12-03): the shortcuts after Coin Toss, Death to Marrow
-- (The Rootkraken and Doctor Marrow), the Rootwalker outfit's addons, Petaloid's tea leaves and the drowning areas.
-- What follows which source is described in data-otservbr-global/lib/others/family_podzilla.lua (FamilyPodzilla).
local P = FamilyPodzilla
local R = P.ROOT

local function enabled()
	return P and P.enabled()
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function freeSquare(pos)
	local tile = Tile(pos)
	return tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature()
end

-- ===== Shortcuts (BR/EN) =====
local orb = Action()
function orb.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	for _, o in ipairs(P.ORBS) do
		if o.pos == toPosition then
			if P.get(player, "Questline") < 15 then
				msg(player, "The orb does not answer you yet.")
				return true
			end
			local here = player:getPosition()
			local da = math.abs(here.x - o.a.x) + math.abs(here.y - o.a.y)
			local db = math.abs(here.x - o.b.x) + math.abs(here.y - o.b.y)
			local to = da <= db and o.b or o.a
			player:teleportTo(to)
			to:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	return false
end
for _, o in ipairs(P.ORBS) do
	orb:position(o.pos)
end
orb:register()

local vine = Action()
function vine.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if P.get(player, "Questline") < 15 then
		msg(player, "The roots are too dense to climb down.")
		return true
	end
	player:teleportTo(P.VINE.to)
	P.VINE.to:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
vine:position(P.VINE.pos)
vine:register()

-- ===== Death to Marrow =====
P.root = P.root or { active = false }
local RG = P.root

local function arenaPlayers()
	local list = {}
	for _, player in ipairs(Game.getPlayers()) do
		if P.inRoot(player:getPosition()) then
			list[#list + 1] = player
		end
	end
	return list
end

local function creatureOf(id)
	return id and Creature(id) or nil
end

local function removeAll(list)
	for k, v in pairs(list or {}) do
		local c = Creature(type(v) == "table" and v.id or v)
		if c then
			c:remove()
		end
		list[k] = nil
	end
end

local function clearVortexes()
	for _, pos in ipairs(R.masses) do
		local tile = Tile(pos)
		local it = tile and tile:getItemById(R.vortex)
		if it then
			it:remove()
		end
	end
end

local function icon(player)
	local c = RG.counter[player:getId()] or R.counterStart
	player:setIcon("family-podzilla-root", CreatureIconCategory_Quests, CreatureIconQuests_Hazard, c)
end

-- Ends the fight's own creatures and state; the players stay until the lever's time (or the 60 s after a kill) is up.
function P.rootEnd()
	RG.active = false
	removeAll(RG.plants)
	removeAll(RG.masses)
	removeAll(RG.barriers)
	removeAll(RG.towers)
	for _, key in ipairs({ "generator", "marrow" }) do
		local c = creatureOf(RG[key])
		if c then
			c:remove()
		end
		RG[key] = nil
	end
	clearVortexes()
	for pid in pairs(RG.counter or {}) do
		local player = Player(pid)
		if player then
			player:removeIcon("family-podzilla-root")
		end
	end
	RG.counter, RG.charged = {}, {}
end

local function spawnMass(i)
	if not RG.active or creatureOf(RG.masses[i]) then
		return
	end
	local m = Game.createMonster("Writhing Mass", R.masses[i], false, true)
	if m then
		m:registerEvent("FamilyPodzillaRootMass")
		RG.masses[i] = m:getId()
	end
end

-- The lever's boss: The Rootkraken, Doctor Marrow, the writhing masses, the barriers and the powergenerator.
function P.rootStart()
	P.rootEnd()
	clearVortexes()
	RG.active, RG.mortal, RG.started = true, false, os.time()
	RG.plants, RG.masses, RG.barriers, RG.towers, RG.counter, RG.charged = {}, {}, {}, {}, {}, {}
	RG.nextWave, RG.nextFall, RG.nextTower = os.time() + 10, os.time() + R.counterEvery, 0
	local boss = Game.createMonster("The Rootkraken", R.boss, false, true)
	if not boss then
		RG.active = false
		return false
	end
	boss:registerEvent("BossLeverOnDeath")
	boss:registerEvent("FamilyPodzillaRootHealth")
	boss:registerEvent("FamilyPodzillaRootDeath")
	RG.boss = boss:getId()
	local marrow = Game.createMonster("Doctor Marrow", R.marrow, false, true)
	if marrow then
		marrow:registerEvent("FamilyPodzillaRootHealth")
		RG.marrow = marrow:getId()
	end
	for i = 1, #R.masses do
		spawnMass(i)
	end
	for _, line in ipairs(R.barriers) do
		for _, pos in ipairs(line) do
			local b = Game.createMonster("Rampant Barrier", pos, false, true)
			if b then
				RG.barriers[#RG.barriers + 1] = { id = b:getId(), hits = R.barrierHits }
			end
		end
	end
	local g = Game.createMonster("Powergenerator", R.generator, false, true)
	RG.generator = g and g:getId()
	return true
end

local lever = BossLever({
	boss = { name = "The Rootkraken", position = R.boss },
	timeToDefeat = R.limit, -- 15 minutes (BR)
	playerPositions = (function()
		local list = {}
		for i, pos in ipairs(R.lane) do
			list[i] = { pos = pos, teleport = R.start[i], effect = CONST_ME_TELEPORT }
		end
		return list
	end)(),
	specPos = { from = R.areas[1].from, to = R.areas[1].to },
	exit = R.back,
	onUseExtra = function(player)
		if not enabled() or P.get(player, "Questline") < 15 then
			msg(player, "The shimmer-wall of Doctor Marrow's lair still stands.")
			return false
		end
		return true
	end,
})
lever.createBoss = P.rootStart
lever:position(R.lever)
lever:register()
lever:getZone():addArea(R.areas[2].from, R.areas[2].to)
P.rootLever = lever

-- The magic forcefield at the bottom (BR/EN) and the ways out of the lever room and the arena.
local gates = MoveEvent()
function gates.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == R.entry then
		if P.get(player, "Questline") < 15 then
			player:teleportTo(fromPosition, true)
			msg(player, "A shimmering wall still guards Doctor Marrow's lair.")
			return true
		end
		player:teleportTo(R.leverArrival)
		R.leverArrival:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	player:teleportTo(R.back)
	R.back:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
gates:type("stepin")
gates:position(R.entry)
gates:position(R.leverExit)
gates:position(R.arenaExit)
gates:register()

-- The Rootkraken and Doctor Marrow take no damage while the powergenerator stands (BR/EN); Doctor Marrow flees at
-- half health (EN/BR, his EN line).
local bossHealth = CreatureEvent("FamilyPodzillaRootHealth")
function bossHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if primaryType == COMBAT_HEALING then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end
	if not RG.mortal then
		creature:getPosition():sendMagicEffect(CONST_ME_BLOCKHIT)
		return 0, primaryType, 0, secondaryType
	end
	if creature:getId() == RG.marrow then
		if RG.marrowGone then
			return 0, primaryType, 0, secondaryType
		end
		if creature:getHealth() - math.abs(primaryDamage) - math.abs(secondaryDamage) <= creature:getMaxHealth() / 2 then
			RG.marrowGone = true
			creature:say("I AM OUT OF HERE! BUT WE WILL MEET AGAIN!", TALKTYPE_MONSTER_YELL)
			local id = creature:getId()
			addEvent(function()
				local c = Creature(id)
				if c then
					c:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
					c:remove()
				end
			end, 100)
			return 0, primaryType, 0, secondaryType
		end
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end
bossHealth:register()

-- The Rootkraken's death: the leader of the invaders is defeated (Two Lips), and the first kill gives an amber
-- crusher (EN).
function P.rootKilled()
	for _, player in ipairs(arenaPlayers()) do
		if P.get(player, "Questline") == 15 then
			P.set(player, "Questline", 16)
			msg(player, "The Rootkraken is defeated! Tell Two Lips that the leader of the invaders is no more.")
		end
		local kv = P.kv(player)
		if not kv:get("rootkraken-crusher") then
			kv:set("rootkraken-crusher", true)
			local item = player:addItem(P.ITEM.crusher, 1)
			if not item then
				local inbox = player:getStoreInbox()
				item = inbox and inbox:addItem(P.ITEM.crusher, 1)
			end
			msg(player, "You found an amber crusher in The Rootkraken's remains.")
		end
	end
	P.rootEnd()
end

local bossDeath = CreatureEvent("FamilyPodzillaRootDeath")
function bossDeath.onDeath(creature)
	if enabled() then
		P.rootKilled()
	end
	return true
end
bossDeath:register()

-- A writhing mass up the ramps leaves a green vortex (BR/EN, as in For the Sprout); it is back after 30 s (ours).
local mass = CreatureEvent("FamilyPodzillaRootMass")
function mass.onDeath(creature)
	local id = creature:getId()
	for i, mid in pairs(RG.masses or {}) do
		if mid == id then
			RG.masses[i] = nil
			if RG.active then
				local pos = R.masses[i]
				Game.createItem(R.vortex, 1, pos)
				addEvent(function()
					local tile = Tile(pos)
					local it = tile and tile:getItemById(R.vortex)
					if it then
						it:remove()
					end
				end, R.vortexLife * 1000)
				addEvent(spawnMass, R.massReturn * 1000, i)
			end
		end
	end
	return true
end
mass:register()

local PATTERNS = { "wave", "beam", "ring", "cross", "growing" }

local vortex = MoveEvent()
function vortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() or not RG.active then
		return true
	end
	local tile = Tile(position)
	if not tile or not tile:getItemById(R.vortex) or RG.charged[player:getId()] then
		return true
	end
	RG.charged[player:getId()] = { casts = R.charge, nextCast = os.time() + R.castEvery, pattern = PATTERNS[math.random(#PATTERNS)] }
	position:sendMagicEffect(CONST_ME_GREEN_RINGS)
	msg(player, "You are charged with corrupted energy!")
	return true
end
vortex:type("stepin")
for _, pos in ipairs(R.masses) do
	vortex:position(pos)
end
vortex:register()

local PLANTS = { ["Rotten Plant Thing"] = true, ["Angry Plant Thing"] = true, ["Frenzied Plant Thing"] = true }

local function barrierEntry(c)
	for k, b in pairs(RG.barriers) do
		if b.id == c:getId() then
			return k, b
		end
	end
end

-- One corrupted energy spell (BR: every 5 s, 9 times; the shapes of For the Sprout): it hurts plant things and wears
-- down rampant barriers (3 hits, ours).
function P.rootCast(player, state)
	for _, pos in ipairs(P.sproutArea(player, state)) do
		pos:sendMagicEffect(CONST_ME_PLANTATTACK)
		local tile = Tile(pos)
		for _, c in ipairs(tile and tile:getCreatures() or {}) do
			if c:isMonster() then
				if PLANTS[c:getName()] then
					doTargetCombatHealth(player:getId(), c, COMBAT_ENERGYDAMAGE, -R.energyPlant, -R.energyPlant, CONST_ME_ENERGYHIT)
				elseif c:getName() == "Rampant Barrier" then
					local k, b = barrierEntry(c)
					if b then
						b.hits = b.hits - 1
						c:getPosition():sendMagicEffect(CONST_ME_GREEN_RINGS)
						if b.hits <= 0 then
							c:getPosition():sendMagicEffect(CONST_ME_POFF)
							c:remove()
							RG.barriers[k] = nil
						end
					end
				end
			end
		end
	end
end

-- A gold coin tossed on the powergenerator destroys it (BR/EN): both bosses can be hurt from now on.
function P.rootCoin(item, position)
	if not RG.active or RG.mortal or position ~= R.generator or not creatureOf(RG.generator) then
		return false
	end
	item:remove(1)
	local g = creatureOf(RG.generator)
	g:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	g:remove()
	RG.generator, RG.mortal = nil, true
	for _, player in ipairs(arenaPlayers()) do
		msg(player, "The powergenerator is destroyed! The Rootkraken and Doctor Marrow are no longer protected.")
	end
	return true
end

local coin = MoveEvent()
function coin.onAddItem(moveitem, tileitem, position)
	if enabled() and moveitem:getId() == P.ITEM.coin then
		P.rootCoin(moveitem, position)
	end
	return true
end
-- FAMILY engine note (2026-12-09): an "additem" MoveEvent registered by position never fires in Canary v3.6.1 (the
-- type always becomes the item-on-tile kind), so the squares' grounds carry an action id from startup instead.
local function groundAid(name, positions, aid)
	local ev = GlobalEvent(name)
	function ev.onStartup()
		for _, pos in ipairs(positions) do
			local tile = Tile(pos)
			local ground = tile and tile:getGround()
			if ground then
				ground:setActionId(aid)
			end
		end
		return true
	end
	ev:register()
end
coin:type("additem")
coin:aid(48835)
coin:register()
groundAid("FamilyPodzillaRootCoinAid", { R.generator }, 48835)

-- Preserved seeds on the soil grow blooming towers for a minute (EN, optional).
local soil = MoveEvent()
function soil.onAddItem(moveitem, tileitem, position)
	if not enabled() or not RG.active or not P.ROOT_TOWERS[moveitem:getId()] then
		return true
	end
	for _, t in pairs(RG.towers) do
		if creatureOf(t.id) and t.pos == position then
			return true
		end
	end
	local kind = moveitem:getId()
	moveitem:remove(1)
	local tower = Game.createMonster("Blooming Tower", position, false, true)
	if tower then
		position:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		local entry = { id = tower:getId(), kind = kind, pos = Position(position.x, position.y, position.z), step = 0 }
		RG.towers[#RG.towers + 1] = entry
		addEvent(function()
			local c = Creature(entry.id)
			if c then
				c:remove()
			end
		end, R.towerLife * 1000)
	end
	return true
end
soil:type("additem")
soil:aid(48836)
soil:register()
groundAid("FamilyPodzillaSoilAid", R.soil, 48836)

function P.rootTowersCast()
	for k, t in pairs(RG.towers) do
		if not creatureOf(t.id) then
			RG.towers[k] = nil
		else
			local def = P.ROOT_TOWERS[t.kind]
			for _, pos in ipairs(P.towerArea(t, def)) do
				pos:sendMagicEffect(CONST_ME_PLANTATTACK)
				local tile = Tile(pos)
				for _, c in ipairs(tile and tile:getCreatures() or {}) do
					if c:isMonster() then
						if PLANTS[c:getName()] then
							doTargetCombatHealth(0, c, COMBAT_ENERGYDAMAGE, -def.plant, -def.plant, CONST_ME_NONE)
						elseif c:getId() == RG.boss then
							doTargetCombatHealth(0, c, COMBAT_EARTHDAMAGE, -def.boss, -def.boss, CONST_ME_NONE)
						end
					end
				end
			end
		end
	end
end

-- Plant things come in waves (up to 9, BR) and grow: rotten, angry, frenzied (BR/EN; timings ours).
local NEXT = { ["Rotten Plant Thing"] = "Angry Plant Thing", ["Angry Plant Thing"] = "Frenzied Plant Thing" }

local function randomSquare()
	local a = R.areas[1]
	for _ = 1, 30 do
		local pos = Position(math.random(a.from.x, a.to.x), math.random(a.from.y, a.to.y), a.from.z)
		if freeSquare(pos) and pos ~= R.arenaExit then
			return pos
		end
	end
end

function P.rootPlants(now)
	local alive = 0
	for k, p in pairs(RG.plants) do
		local c = creatureOf(p.id)
		if not c then
			RG.plants[k] = nil
		else
			alive = alive + 1
			local nextName = NEXT[c:getName()]
			if nextName and now >= p.grow then
				local pos, share = c:getPosition(), c:getHealth() / c:getMaxHealth()
				c:remove()
				local n = Game.createMonster(nextName, pos, false, true)
				if n then
					n:setHealth(math.max(1, math.floor(n:getMaxHealth() * share)))
					pos:sendMagicEffect(CONST_ME_MAGIC_RED)
					RG.plants[k] = { id = n:getId(), grow = now + R.grow }
				else
					RG.plants[k] = nil
				end
			end
		end
	end
	if now >= RG.nextWave then
		RG.nextWave = now + R.waveEvery
		for _ = 1, math.min(R.perWave, R.maxPlants - alive) do
			local pos = randomSquare()
			local c = pos and Game.createMonster("Rotten Plant Thing", pos, false, true)
			if c then
				pos:sendMagicEffect(CONST_ME_GREEN_RINGS)
				RG.plants[#RG.plants + 1] = { id = c:getId(), grow = now + R.grow }
			end
		end
	end
end

-- The counter (EN): it starts at 100, every hit in the fight is that much stronger in percent, a frenzied plant
-- thing's hit raises it (+25, ours) and it falls by 10 every 4 s, never below 100.
local function counterChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
	if not RG.active or primaryType == COMBAT_HEALING or not P.inRoot(creature:getPosition()) then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end
	local pid = creature:getId()
	local c = RG.counter[pid] or R.counterStart
	if attacker and attacker:isMonster() and attacker:getName() == "Frenzied Plant Thing" then
		c = c + R.counterFrenzied
		RG.counter[pid] = c
		icon(creature)
	end
	if attacker and attacker:isMonster() then
		primaryDamage = math.floor(primaryDamage * c / 100)
		secondaryDamage = math.floor(secondaryDamage * c / 100)
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end

local counterHealth = CreatureEvent("FamilyPodzillaRootCounter")
function counterHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	return counterChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
end
counterHealth:register()

local counterMana = CreatureEvent("FamilyPodzillaRootCounterMana")
function counterMana.onManaChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	return counterChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
end
counterMana:register()

function P.rootTick()
	local now = os.time()
	local players = arenaPlayers()
	if #players == 0 then
		P.rootEnd()
		return
	end
	for _, player in ipairs(players) do
		local pid = player:getId()
		if not RG.counter[pid] then
			RG.counter[pid] = R.counterStart
			player:registerEvent("FamilyPodzillaRootCounter")
			player:registerEvent("FamilyPodzillaRootCounterMana")
			msg(player, "Kill the writhing masses up the west, north and east ramps and take their energy to the barriers up the south ramp. A gold coin on the powergenerator behind them breaks the protection of The Rootkraken and Doctor Marrow.")
			icon(player)
		end
	end
	if now >= RG.nextFall then
		RG.nextFall = now + R.counterEvery
		for pid, c in pairs(RG.counter) do
			local player = Player(pid)
			if not player or not P.inRoot(player:getPosition()) then
				RG.counter[pid] = nil
				RG.charged[pid] = nil
				if player then
					player:removeIcon("family-podzilla-root")
				end
			elseif c > R.counterMin then
				RG.counter[pid] = math.max(R.counterMin, c - R.counterFall)
				icon(player)
			end
		end
	end
	for pid, state in pairs(RG.charged) do
		local player = Player(pid)
		if not player then
			RG.charged[pid] = nil
		elseif now >= state.nextCast then
			P.rootCast(player, state)
			state.casts = state.casts - 1
			state.nextCast = now + R.castEvery
			if state.casts <= 0 then
				RG.charged[pid] = nil
				msg(player, "The corrupted energy is spent.")
			end
		end
	end
	P.rootPlants(now)
end

local rootThink = GlobalEvent("FamilyPodzillaRootTick")
function rootThink.onThink(interval)
	if enabled() and RG.active then
		P.rootTick()
	end
	return true
end
rootThink:interval(1000)
rootThink:register()

local rootTowers = GlobalEvent("FamilyPodzillaRootTowers")
function rootTowers.onThink(interval)
	if enabled() and RG.active then
		P.rootTowersCast()
	end
	return true
end
rootTowers:interval(R.towerEvery)
rootTowers:register()

-- ===== Rootwalker addons (BR/EN): use the item; only with the outfit (BR) =====
local function addonItem(player, item, n, name)
	if not (player:hasOutfit(P.OUTFIT[1]) or player:hasOutfit(P.OUTFIT[2])) then
		msg(player, "Only a Rootwalker knows what to do with this.")
		return true
	end
	if P.hasAddon(player, n) then
		msg(player, "Your Rootwalker outfit already has this.")
		return true
	end
	item:remove(1)
	player:addOutfitAddon(P.OUTFIT[1], n)
	player:addOutfitAddon(P.OUTFIT[2], n)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	msg(player, string.format("The %s becomes part of your Rootwalker outfit.", name))
	if P.hasAddon(player, 1) and P.hasAddon(player, 2) then
		player:addAchievement("The Rootwalker")
	end
	return true
end

local addons = Action()
function addons.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if item:getId() == P.ITEM.fruit then
		return addonItem(player, item, 1, "strange inedible fruit")
	end
	return addonItem(player, item, 2, "petrified leaf")
end
addons:id(P.ITEM.fruit, P.ITEM.petrified)
addons:register()

-- ===== Tea leaves and the drowning areas (BR) =====
local tea = CreatureEvent("FamilyPodzillaTea")
function tea.onDeath(creature)
	if enabled() then
		local pos = creature:getPosition()
		if P.inDrowning(pos) and math.random(100) <= P.TEA_CHANCE then
			Game.createItem(P.ITEM.teaLeaves, 1, pos)
		end
	end
	return true
end
tea:register()

local drowning = GlobalEvent("FamilyPodzillaDrowning")
function drowning.onThink(interval)
	if not enabled() then
		return true
	end
	for _, player in ipairs(Game.getPlayers()) do
		local pos = player:getPosition()
		if pos.z == 11 and P.inDrowning(pos) then
			doTargetCombatHealth(0, player, COMBAT_DROWNDAMAGE, -100, -200, CONST_ME_BUBBLES)
		end
	end
	return true
end
drowning:interval(3000)
drowning:register()

local startup = GlobalEvent("FamilyPodzillaPart4Startup")
function startup.onStartup()
	if not enabled() then
		return true
	end
	for _, name in ipairs({ "Quara Raider", "Quara Plunderer", "Quara Looter" }) do
		local mt = MonsterType(name)
		if mt then
			mt:registerEvent("FamilyPodzillaTea")
		else
			logger.warn("[Family] Podzilla: monster type {} not found", name)
		end
	end
	return true
end
startup:register()
