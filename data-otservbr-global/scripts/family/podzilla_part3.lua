-- Gaia Family server: The Rise of Podzilla Quest, part 3 (2026-12-03): For the Sprout, the cocoons of the Crimson
-- Death Blossom (Symbiosis) and Coin Toss. What follows which source is described in
-- data-otservbr-global/lib/others/family_podzilla.lua (FamilyPodzilla).
local P = FamilyPodzilla

local function enabled()
	return P and P.enabled()
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function playersIn(from, to)
	local list = {}
	for _, player in ipairs(Game.getPlayers()) do
		if P.inBox(player:getPosition(), from, to) then
			list[#list + 1] = player
		end
	end
	return list
end

local function freeSquare(pos)
	local tile = Tile(pos)
	return tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature()
end

local function removeAll(list)
	for k, id in pairs(list) do
		local c = Creature(id)
		if c then
			c:remove()
		end
		list[k] = nil
	end
end

-- ===== For the Sprout =====
local SP = P.SPROUT
P.sprout = P.sprout or { active = false, players = {}, sprouts = {}, masses = {}, bugs = {}, charged = {}, vortexes = {}, kills = 0 }
local SG = P.sprout

local function sproutPlayers()
	local list = {}
	for pid, _ in pairs(SG.players) do
		local player = Player(pid)
		if player and P.inBox(player:getPosition(), SP.from, SP.to) then
			list[#list + 1] = player
		else
			SG.players[pid] = nil
			SG.charged[pid] = nil
			if player then
				player:removeIcon("family-podzilla-sprout")
			end
		end
	end
	return list
end

local function sproutIcons()
	for _, player in ipairs(sproutPlayers()) do
		player:setIcon("family-podzilla-sprout", CreatureIconCategory_Quests, CreatureIconQuests_Earth, SG.kills)
	end
end

local function spawnMass(i)
	if not SG.active or (SG.masses[i] and Creature(SG.masses[i])) then
		return
	end
	local m = Game.createMonster("Writhing Mass", SP.masses[i], false, true)
	if m then
		SG.masses[i] = m:getId()
	end
end

local function aliveSprouts()
	local list = {}
	for k, id in pairs(SG.sprouts) do
		local c = Creature(id)
		if c then
			list[#list + 1] = c
		else
			SG.sprouts[k] = nil
		end
	end
	return list
end

local function endSprout(success)
	SG.active = false
	for _, player in ipairs(sproutPlayers()) do
		player:removeIcon("family-podzilla-sprout")
		if success then
			if P.get(player, "Questline") == 10 then
				P.set(player, "Questline", 11)
			end
			msg(player, "VICTORY! You defeated enough pest bugs to frighten them off!")
		else
			P.set(player, "SproutRest", os.time() + SP.rest)
			msg(player, "The pest bugs ate the fledgling sprouts. The herder needs you to rest for two hours before you try again.")
		end
		player:teleportTo(P.SENTINEL_BACK)
		P.SENTINEL_BACK:sendMagicEffect(CONST_ME_TELEPORT)
	end
	SG.players, SG.charged = {}, {}
	removeAll(SG.sprouts)
	removeAll(SG.masses)
	for k, b in pairs(SG.bugs) do
		local c = Creature(b.id)
		if c then
			c:remove()
		end
		SG.bugs[k] = nil
	end
	for k, v in pairs(SG.vortexes) do
		local tile = Tile(v.pos)
		local it = tile and tile:getItemById(SP.vortex)
		if it then
			it:remove()
		end
		SG.vortexes[k] = nil
	end
end

local sproutLever = Action()
function sproutLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if SG.active then
		msg(player, "Someone is already protecting the sprouts. Wait until they are done.")
		return true
	end
	local crew = {}
	for _, member in ipairs(playersIn(SP.leverFrom, SP.leverTo)) do
		if P.get(member, "Questline") >= 10 and P.get(member, "SproutRest") <= os.time() and #crew < #SP.start then
			crew[#crew + 1] = member
		end
	end
	if #crew == 0 then
		return true
	end
	SG.active, SG.kills, SG.started, SG.nextBug = true, 0, os.time(), 0
	for i, pos in ipairs(SP.sprouts) do
		local s = Game.createMonster("Fledgling Sprout", pos, false, true)
		if s then
			SG.sprouts[i] = s:getId()
		end
	end
	for i = 1, #SP.masses do
		spawnMass(i)
	end
	for i, member in ipairs(crew) do
		SG.players[member:getId()] = true
		member:teleportTo(SP.start[i])
		SP.start[i]:sendMagicEffect(CONST_ME_TELEPORT)
		msg(member, "Protect the fledgling sprouts! Kill the writhing masses at the edges and step on their green vortexes: the corrupted energy kills the pest bugs, but it hurts the sprouts too.")
	end
	sproutIcons()
	return true
end
sproutLever:position(SP.lever)
sproutLever:register()

-- The teleport next to the Sprout Sentinel (BR/EN) and the way back.
local sproutPortal = MoveEvent()
function sproutPortal.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == SP.exit then
		player:teleportTo(P.SENTINEL_BACK)
		P.SENTINEL_BACK:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if P.get(player, "Questline") < 10 then
		player:teleportTo(fromPosition, true)
		msg(player, "The herder's teleport does not answer you yet.")
		return true
	end
	if P.get(player, "SproutRest") > os.time() then
		player:teleportTo(fromPosition, true)
		msg(player, "You are still too exhausted from your last try. Rest a while before you face the pest bugs again.")
		return true
	end
	player:teleportTo(SP.leverArrival)
	SP.leverArrival:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
sproutPortal:type("stepin")
sproutPortal:position(P.SENTINEL_TELEPORT)
sproutPortal:position(SP.exit)
sproutPortal:register()

-- A dead writhing mass leaves a green vortex (EN/BR); it is back after 30 s (ours).
local writhing = CreatureEvent("FamilyPodzillaWrithing")
function writhing.onDeath(creature)
	local id = creature:getId()
	for i, mid in pairs(SG.masses) do
		if mid == id then
			SG.masses[i] = nil
			local pos = SP.masses[i]
			if SG.active then
				Game.createItem(SP.vortex, 1, pos)
				SG.vortexes[i] = { pos = pos, gone = os.time() + SP.vortexLife }
				addEvent(spawnMass, SP.massReturn * 1000, i)
			end
		end
	end
	return true
end
writhing:register()

local PATTERNS = { "wave", "beam", "ring", "cross", "growing" }

-- Stepping on a green vortex charges you with corrupted energy: a spell every 5 s, 9 times (BR).
local vortex = MoveEvent()
function vortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() or not SG.active or not SG.players[player:getId()] then
		return true
	end
	local tile = Tile(position)
	if not tile or not tile:getItemById(SP.vortex) then
		return true
	end
	if SG.charged[player:getId()] then
		return true
	end
	SG.charged[player:getId()] = { casts = SP.casts, nextCast = os.time() + SP.castEvery, pattern = PATTERNS[math.random(#PATTERNS)] }
	position:sendMagicEffect(CONST_ME_GREEN_RINGS)
	msg(player, "You are charged with corrupted energy!")
	return true
end
vortex:type("stepin")
for _, pos in ipairs(SP.masses) do
	vortex:position(pos)
end
vortex:register()

-- The squares a corrupted energy spell reaches (BR: some fixed, some turning or growing; the shapes are ours).
local DIRS = { [DIRECTION_NORTH] = { 0, -1 }, [DIRECTION_EAST] = { 1, 0 }, [DIRECTION_SOUTH] = { 0, 1 }, [DIRECTION_WEST] = { -1, 0 } }
function P.sproutArea(player, state)
	local c = player:getPosition()
	local area = {}
	local d = DIRS[player:getDirection()] or { 0, 1 }
	local function add(dx, dy)
		area[#area + 1] = Position(c.x + dx, c.y + dy, c.z)
	end
	if state.pattern == "beam" then
		for i = 1, 7 do
			add(d[1] * i, d[2] * i)
		end
	elseif state.pattern == "wave" then
		for i = 1, 5 do
			local w = math.floor((i + 1) / 2)
			for s = -w, w do
				add(d[1] * i + (d[2] ~= 0 and s or 0), d[2] * i + (d[1] ~= 0 and s or 0))
			end
		end
	elseif state.pattern == "ring" then
		for dx = -2, 2 do
			for dy = -2, 2 do
				if dx ~= 0 or dy ~= 0 then
					add(dx, dy)
				end
			end
		end
	elseif state.pattern == "cross" then
		for i = 1, 4 do
			add(i, 0)
			add(-i, 0)
			add(0, i)
			add(0, -i)
		end
	else -- growing
		local r = 1 + math.floor((SP.casts - state.casts) / 3)
		for dx = -r, r do
			for dy = -r, r do
				if dx ~= 0 or dy ~= 0 then
					add(dx, dy)
				end
			end
		end
	end
	return area
end

local function castEnergy(player, state)
	for _, pos in ipairs(P.sproutArea(player, state)) do
		pos:sendMagicEffect(CONST_ME_PLANTATTACK)
		local tile = Tile(pos)
		local c = tile and tile:getTopCreature()
		if c and c:isMonster() then
			if c:getName() == "Pest Bug" then
				c:getPosition():sendMagicEffect(CONST_ME_GREEN_RINGS)
				c:remove()
				SG.kills = SG.kills + 1
			elseif c:getName() == "Fledgling Sprout" then
				local hp = c:getHealth() - SP.sproutHurt
				if hp <= 0 then
					c:remove()
				else
					c:setHealth(hp)
				end
			end
		end
	end
	sproutIcons()
end

local function stepTowards(from, to)
	local dx = to.x > from.x and 1 or (to.x < from.x and -1 or 0)
	local dy = to.y > from.y and 1 or (to.y < from.y and -1 or 0)
	for _, s in ipairs({ { dx, dy }, { dx, 0 }, { 0, dy } }) do
		if s[1] ~= 0 or s[2] ~= 0 then
			local p = Position(from.x + s[1], from.y + s[2], from.z)
			if freeSquare(p) then
				return p
			end
		end
	end
end

function P.sproutTick()
	local now = os.time()
	if #sproutPlayers() == 0 then
		endSprout(false)
		return
	end
	if SG.kills >= SP.goal then
		endSprout(true)
		return
	end
	local sprouts = aliveSprouts()
	if #sprouts == 0 or now - SG.started > SP.limit then
		endSprout(false)
		return
	end
	-- pest bugs walk to the nearest sprout and eat it
	for k, b in pairs(SG.bugs) do
		local bug = Creature(b.id)
		if not bug then
			SG.bugs[k] = nil
		else
			local bp = bug:getPosition()
			local best, bestD
			for _, s in ipairs(sprouts) do
				local sp = s:getPosition()
				local d = math.max(math.abs(sp.x - bp.x), math.abs(sp.y - bp.y))
				if not bestD or d < bestD then
					best, bestD = s, d
				end
			end
			if best and bestD <= 1 then
				local hp = best:getHealth() - SP.bugBite
				best:getPosition():sendMagicEffect(CONST_ME_DRAWBLOOD)
				if hp <= 0 then
					best:remove()
				else
					best:setHealth(hp)
				end
			elseif best then
				local step = stepTowards(bp, best:getPosition())
				if step then
					bug:teleportTo(step, true)
				end
			end
		end
	end
	if now >= (SG.nextBug or 0) then
		local corner = SP.corners[math.random(#SP.corners)]
		if freeSquare(corner) then
			local bug = Game.createMonster("Pest Bug", corner, false, true)
			if bug then
				SG.bugs[#SG.bugs + 1] = { id = bug:getId() }
			end
		end
		SG.nextBug = now + SP.bugEvery
	end
end

function P.sproutCasts()
	local now = os.time()
	for pid, state in pairs(SG.charged) do
		local player = Player(pid)
		if not player then
			SG.charged[pid] = nil
		elseif now >= state.nextCast then
			castEnergy(player, state)
			state.casts = state.casts - 1
			state.nextCast = now + SP.castEvery
			if state.casts <= 0 then
				SG.charged[pid] = nil
				msg(player, "Your corrupted energy is spent.")
			end
		end
	end
	for k, v in pairs(SG.vortexes) do
		if now >= v.gone then
			local tile = Tile(v.pos)
			local it = tile and tile:getItemById(SP.vortex)
			if it then
				it:remove()
			end
			SG.vortexes[k] = nil
		end
	end
end

local sproutBugs = GlobalEvent("FamilyPodzillaSproutBugs")
function sproutBugs.onThink(interval)
	if enabled() and SG.active then
		P.sproutTick()
	end
	return true
end
sproutBugs:interval(SP.bugStep)
sproutBugs:register()

local sproutCast = GlobalEvent("FamilyPodzillaSproutCasts")
function sproutCast.onThink(interval)
	if enabled() and SG.active then
		P.sproutCasts()
	end
	return true
end
sproutCast:interval(1000)
sproutCast:register()

-- ===== The cocoons (Crimson Death Blossom II / Symbiosis) =====
P.cocoons = P.cocoons or { ids = {}, back = {} }
local CC = P.cocoons

function P.cocoonsActive()
	return (kv.scoped("family-podzilla"):get("cocoons-until") or 0) > os.time()
end

function P.cocoonTick()
	local now = os.time()
	if not P.cocoonsActive() then
		removeAll(CC.ids)
		CC.back = {}
		return
	end
	for i, pos in ipairs(P.COCOONS) do
		if not (CC.ids[i] and Creature(CC.ids[i])) and (CC.back[i] or 0) <= now then
			local c = Game.createMonster("Rootthing Cocoon", pos, false, true)
			if c then
				CC.ids[i] = c:getId()
			end
		end
	end
end

local cocoonEvent = GlobalEvent("FamilyPodzillaCocoons")
function cocoonEvent.onThink(interval)
	if enabled() then
		P.cocoonTick()
	end
	return true
end
cocoonEvent:interval(10000)
cocoonEvent:register()

local cocoon = CreatureEvent("FamilyPodzillaCocoon")
function cocoon.onDeath(creature)
	local id, pos = creature:getId(), creature:getPosition()
	for i, cid in pairs(CC.ids) do
		if cid == id then
			CC.ids[i] = nil
			CC.back[i] = os.time() + P.COCOON_RETURN
		end
	end
	local roll, sum = math.random(100), 0
	for _, h in ipairs(P.HATCH) do
		sum = sum + h[2]
		if roll <= sum then
			addEvent(function()
				Game.createMonster(h[1], pos, true, true)
			end, 100)
			break
		end
	end
	return true
end
cocoon:register()

-- A pupated rootthing counts for everyone who hurt it (EN: shared kills in a party; here everyone who hit it).
local pupated = CreatureEvent("FamilyPodzillaPupated")
function pupated.onDeath(creature)
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player and P.get(player, "Questline") == 12 then
			local n = P.get(player, "PupatedKilled")
			if n < P.PUPATED_NEEDED then
				n = n + 1
				P.set(player, "PupatedKilled", n)
				if n >= P.PUPATED_NEEDED then
					P.set(player, "Questline", 13)
					msg(player, "You killed enough pupated rootthings. Report to the Sprout Sentinel.")
				else
					msg(player, string.format("Pupated rootthings killed: %d/%d.", n, P.PUPATED_NEEDED))
				end
			end
		end
	end
	return true
end
pupated:register()

-- ===== Coin Toss =====
local CO = P.COIN
P.coin = P.coin or { active = false, players = {}, barriers = {}, growth = {}, hits = 0 }
local CG = P.coin

local function coinPlayers()
	local list = {}
	for pid, _ in pairs(CG.players) do
		local player = Player(pid)
		if player and P.inBox(player:getPosition(), CO.from, CO.to) then
			list[#list + 1] = player
		else
			CG.players[pid] = nil
		end
	end
	return list
end

local function coinCreature(key)
	return CG[key] and Creature(CG[key])
end

local function spawnCoil(charged)
	local old = coinCreature("coil")
	if old then
		old:remove()
	end
	local c = Game.createMonster(charged and "Charged Energy Coil" or "Energy Coil", CO.coil, false, true)
	CG.coil = c and c:getId()
	CG.charged = charged
end

-- All four ways closed; the way to the generator's chamber weakened (EN/BR).
local function closeWays()
	for w, list in pairs(CG.barriers) do
		removeAll(list)
		CG.barriers[w] = nil
	end
	for w, way in ipairs(CO.ways) do
		CG.barriers[w] = {}
		for _, pos in ipairs(way.barriers) do
			local b = Game.createMonster(w == CG.way and "Weakened Energy Barrier" or "Powered Energy Barrier", pos, false, true)
			if b then
				CG.barriers[w][#CG.barriers[w] + 1] = b:getId()
			end
		end
	end
	local gen = coinCreature("generator")
	if gen then
		gen:say(string.format("The way %s is weakened!", CO.ways[CG.way].name), TALKTYPE_MONSTER_SAY)
	end
end

local function placeGenerator(way)
	local old = coinCreature("generator")
	if old then
		old:remove()
	end
	CG.way = way
	local g = Game.createMonster("Powergenerator", CO.ways[way].generator, false, true)
	CG.generator = g and g:getId()
end

local function spawnGrowth(w)
	if not CG.active then
		return
	end
	local spots = {}
	for _, pos in ipairs(CO.ways[w].growth) do
		if freeSquare(pos) then
			spots[#spots + 1] = pos
		end
	end
	if #spots == 0 then
		addEvent(spawnGrowth, CO.growthReturn * 1000, w)
		return
	end
	local u = Game.createMonster("Undergrowth", spots[math.random(#spots)], false, true)
	if u then
		CG.growth[w] = u:getId()
	end
end

local function endCoin(success)
	CG.active = false
	for _, player in ipairs(coinPlayers()) do
		if success then
			if P.get(player, "Questline") == 14 then
				P.set(player, "Questline", 15)
			end
			msg(player, "The powergenerator is destroyed! The shimmer-wall around Doctor Marrow's lair is gone.")
		else
			msg(player, "Time is up. The powergenerator still stands.")
		end
		player:teleportTo(CO.outside)
		CO.outside:sendMagicEffect(CONST_ME_TELEPORT)
	end
	CG.players = {}
	for w, list in pairs(CG.barriers) do
		removeAll(list)
		CG.barriers[w] = nil
	end
	removeAll(CG.growth)
	for _, key in ipairs({ "coil", "generator", "overload" }) do
		local c = coinCreature(key)
		if c then
			c:remove()
		end
		CG[key] = nil
	end
end

local coinLever = Action()
function coinLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if CG.active then
		msg(player, "Someone is already in the maze. Wait until they are done.")
		return true
	end
	local crew = {}
	for _, member in ipairs(playersIn(CO.leverFrom, CO.leverTo)) do
		if P.get(member, "Questline") >= 14 and #crew < #CO.start then
			crew[#crew + 1] = member
		end
	end
	if #crew == 0 then
		return true
	end
	CG.active, CG.hits, CG.started, CG.players = true, 0, os.time(), {}
	spawnCoil(true)
	placeGenerator(math.random(#CO.ways))
	closeWays()
	for w = 1, #CO.ways do
		spawnGrowth(w)
	end
	for i, member in ipairs(crew) do
		CG.players[member:getId()] = true
		member:teleportTo(CO.start[i])
		CO.start[i]:sendMagicEffect(CONST_ME_TELEPORT)
		msg(member, "Hit the charged energy coil, lead the overload to the weakened barrier and kill it there. Then toss a gold coin on the powergenerator.")
	end
	return true
end
coinLever:position(CO.lever)
coinLever:register()

-- The Coin Toss teleport (BR/EN), the lever room's way out and the maze's way out (BR: among the quaras).
local coinPortal = MoveEvent()
function coinPortal.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == CO.leverExit or position == CO.exit then
		player:teleportTo(CO.outside)
		CO.outside:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if P.get(player, "Questline") < 14 then
		player:teleportTo(fromPosition, true)
		msg(player, "A strange energy keeps you out.")
		return true
	end
	player:teleportTo(CO.leverArrival)
	CO.leverArrival:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
coinPortal:type("stepin")
coinPortal:position(CO.teleport)
coinPortal:position(CO.leverExit)
coinPortal:position(CO.exit)
coinPortal:register()

-- Hitting the charged coil makes an Overload; the coil is spent for 60 s (BR).
local coil = CreatureEvent("FamilyPodzillaCoil")
function coil.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not CG.active or not CG.charged or creature:getId() ~= CG.coil then
		return 0, primaryType, 0, secondaryType
	end
	local pos = creature:getPosition()
	addEvent(function()
		spawnCoil(false)
		for _, d in ipairs({ { 0, -1 }, { 1, 0 }, { -1, 0 }, { 0, 1 }, { 1, 1 }, { -1, -1 } }) do
			local p = Position(pos.x + d[1], pos.y + d[2], pos.z)
			if freeSquare(p) then
				local o = Game.createMonster("Overload", p, false, true)
				CG.overload = o and o:getId()
				break
			end
		end
		addEvent(function()
			if CG.active then
				spawnCoil(true)
			end
		end, CO.coilRecharge * 1000)
	end, 0)
	return 0, primaryType, 0, secondaryType
end
coil:register()

-- An Overload that dies next to the weakened barrier blows it up (EN/BR).
function P.coinOverloadDied(pos)
	local list = CG.barriers[CG.way]
	if not list then
		return false
	end
	for _, id in ipairs(list) do
		local b = Creature(id)
		if b and b:getName() == "Weakened Energy Barrier" then
			local bp = b:getPosition()
			if math.max(math.abs(bp.x - pos.x), math.abs(bp.y - pos.y)) <= CO.blast then
				for _, bid in ipairs(list) do
					local c = Creature(bid)
					if c then
						c:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
						c:remove()
					end
				end
				CG.barriers[CG.way] = {}
				return true
			end
		end
	end
	return false
end

local overload = CreatureEvent("FamilyPodzillaOverload")
function overload.onDeath(creature)
	if CG.active then
		creature:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
		P.coinOverloadDied(creature:getPosition())
	end
	CG.overload = nil
	return true
end
overload:register()

-- An undergrowth grows back after 20 s on a free spot of its way (BR: stand on its spot and it grows elsewhere).
local growth = CreatureEvent("FamilyPodzillaUndergrowth")
function growth.onDeath(creature)
	local id = creature:getId()
	for w, gid in pairs(CG.growth) do
		if gid == id then
			CG.growth[w] = nil
			addEvent(spawnGrowth, CO.growthReturn * 1000, w)
		end
	end
	return true
end
growth:register()

-- A gold coin tossed on the powergenerator (BR/EN): it is hurt and moves to another chamber (EN).
function P.coinToss(item, position)
	if not CG.active or CG.way == nil or CO.ways[CG.way].generator ~= position then
		return false
	end
	item:remove(1)
	CG.hits = CG.hits + 1
	position:sendMagicEffect(CONST_ME_ENERGYHIT)
	if CG.hits >= CO.hits then
		endCoin(true)
		return true
	end
	local ways = {}
	for w = 1, #CO.ways do
		if w ~= CG.way then
			ways[#ways + 1] = w
		end
	end
	placeGenerator(ways[math.random(#ways)])
	closeWays()
	return true
end

local coin = MoveEvent()
function coin.onAddItem(moveitem, tileitem, position)
	if enabled() and moveitem:getId() == 3031 then
		P.coinToss(moveitem, position)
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
local COIN_AID = 48834
local generators = {}
for _, way in ipairs(CO.ways) do
	generators[#generators + 1] = way.generator
end
coin:type("additem")
coin:aid(COIN_AID)
coin:register()
groundAid("FamilyPodzillaCoinAid", generators, COIN_AID)

local coinTime = GlobalEvent("FamilyPodzillaCoinTime")
function coinTime.onThink(interval)
	if enabled() and CG.active then
		if #coinPlayers() == 0 or os.time() - CG.started > CO.limit then
			endCoin(false)
		end
	end
	return true
end
coinTime:interval(1000)
coinTime:register()
