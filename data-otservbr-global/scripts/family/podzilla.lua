-- Gaia Family server: The Rise of Podzilla Quest, the world part (2026-12-02). What each step does and which
-- source it follows is described in data-otservbr-global/lib/others/family_podzilla.lua (FamilyPodzilla).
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

-- The demon root (EN message; drunk for a minute; Holzkopf after 100).
local root = Action()
function root.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	item:remove(1)
	local drunk = Condition(CONDITION_DRUNK)
	drunk:setParameter(CONDITION_PARAM_TICKS, 60 * 1000)
	player:addCondition(drunk)
	P.set(player, "RootEaten", 1)
	local eaten = P.get(player, "RootsEaten") + 1
	P.set(player, "RootsEaten", eaten)
	if eaten >= 100 then
		player:addAchievement("Holzkopf")
	end
	player:say("Yum.", TALKTYPE_MONSTER_SAY)
	msg(player, "You feel countless tiny roots burrowing into your brain!")
	return true
end
root:id(P.ITEM.demonRoot)
root:register()

-- The green vortexes north-west of Atui: into the pocket with the ramp up to Two Lips, and back.
local green = MoveEvent()
function green.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	local to = position == P.GREEN_VORTEX_IN and P.GREEN_VORTEX_IN_TO or P.GREEN_VORTEX_OUT_TO
	player:teleportTo(to)
	to:sendMagicEffect(CONST_ME_GREEN_RINGS)
	return true
end
green:type("stepin")
green:position(P.GREEN_VORTEX_IN)
green:position(P.GREEN_VORTEX_OUT)
green:register()

-- The small boats of the expedition ship (inside the plant and at sea) take you back to Edron (ours).
local boatsBack = Action()
function boatsBack.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if P.sea and P.sea.players[player:getId()] then
		return true
	end
	player:teleportTo(P.EDRON_DOCK)
	P.EDRON_DOCK:sendMagicEffect(CONST_ME_WATERSPLASH)
	msg(player, "You row back to Edron.")
	return true
end
for _, pos in ipairs(P.PLANT_BOATS) do
	boatsBack:position(pos)
end
for _, pos in ipairs(P.SEA.boatsBack) do
	boatsBack:position(pos)
end
boatsBack:register()

-- ===== The Crimson Death Blossom's lair =====
P.lair = P.lair or { bucklers = {}, shields = {}, defenseless = false, cut = {}, cutters = {} }
local L = P.lair

local function lairSay(text)
	for _, player in ipairs(playersIn(P.LAIR_FROM, P.LAIR_TO)) do
		msg(player, text)
	end
end

local function spawnBuckler(i)
	if L.bucklers[i] and Creature(L.bucklers[i]) then
		return
	end
	local m = Game.createMonster("Rootthing Buckler", P.ROOTS[i].buckler, false, true)
	if m then
		m:registerEvent("FamilyPodzillaBuckler")
		L.bucklers[i] = m:getId()
	end
end

local function spawnShield(i)
	if L.shields[i] and Creature(L.shields[i]) then
		return
	end
	local m = Game.createMonster("Magical Shield", P.ROOTS[i].shield, false, true)
	if m then
		m:registerEvent("FamilyPodzillaShield")
		L.shields[i] = m:getId()
	end
end

local function aliveBucklers()
	local n = 0
	for i = 1, #P.ROOTS do
		if L.bucklers[i] and Creature(L.bucklers[i]) then
			n = n + 1
		end
	end
	return n
end

-- A round ends when the first buckler comes back: the roots grow again, the shields return; all 13 roots cut in
-- that round start the cocoons for two hours (EN; used in part 3).
local function endRound()
	if not L.defenseless then
		return
	end
	L.defenseless = false
	local cut = 0
	for i = 1, #P.ROOTS do
		if L.cut[i] then
			cut = cut + 1
		end
	end
	if cut == #P.ROOTS then
		local now = os.time()
		kv.scoped("family-podzilla"):set("cocoons-until", now + P.COCOON_TIME)
		for pid, _ in pairs(L.cutters) do
			local player = Player(pid)
			if player then
				P.kv(player):set("rootthing-ward-until", now + P.COCOON_TIME)
			end
		end
	end
	L.cut, L.cutters = {}, {}
	for i = 1, #P.ROOTS do
		spawnShield(i)
	end
end

P.lairEndRound = endRound -- for the self-test

function P.lairReset()
	for i = 1, #P.ROOTS do
		spawnBuckler(i)
		spawnShield(i)
	end
	L.defenseless, L.cut, L.cutters = false, {}, {}
end

local buckler = CreatureEvent("FamilyPodzillaBuckler")
function buckler.onDeath(creature)
	local id = creature:getId()
	for i = 1, #P.ROOTS do
		if L.bucklers[i] == id then
			L.bucklers[i] = nil
			addEvent(function()
				spawnBuckler(i)
				endRound()
			end, P.BUCKLER_RETURN * 1000)
		end
	end
	addEvent(function()
		if aliveBucklers() == 0 and not L.defenseless then
			L.defenseless = true
			lairSay("The crimson death is defenseless, the time to strike is now!")
		end
	end, 100)
	return true
end
buckler:register()

local shield = CreatureEvent("FamilyPodzillaShield")
function shield.onDeath(creature)
	local id = creature:getId()
	for i = 1, #P.ROOTS do
		if L.shields[i] == id then
			L.shields[i] = nil
		end
	end
	return true
end
shield:register()

-- The amber sickle on a corrupted root (BR messages; the refusals are ours).
local sickle = Action()
function sickle.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or type(target) ~= "userdata" or not target.isItem or not target:isItem() or target:getId() ~= P.ITEM.root then
		return false
	end
	local index
	for i, r in ipairs(P.ROOTS) do
		if r.root == toPosition then
			index = i
		end
	end
	if not index then
		return false
	end
	if not L.defenseless then
		msg(player, "The rootthing bucklers protect the corrupted roots.")
		return true
	end
	if L.shields[index] and Creature(L.shields[index]) then
		msg(player, "A magical shield protects this root.")
		return true
	end
	if L.cut[index] then
		msg(player, "This root is already cut down.")
		return true
	end
	L.cut[index] = true
	L.cutters[player:getId()] = true
	toPosition:sendMagicEffect(CONST_ME_DRAWBLOOD)
	if P.get(player, "Questline") == 4 then
		P.set(player, "RootsCut", math.min(P.get(player, "RootsCut") + 1, P.ROOTS_NEEDED))
	end
	if math.random(100) <= P.SICKLE_BREAK then
		item:remove(1)
		msg(player, "You cut the corrupted roots down but your brittle amber sickle breaks.")
	else
		msg(player, "You cut the corrupted roots down, thick resin seeps from their stump.")
	end
	return true
end
sickle:id(P.ITEM.sickle)
sickle:register()

-- The vortex under the waterfall into the lair (after Two Lips' task, ours), and the one out.
local lairVortex = MoveEvent()
function lairVortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == P.LAIR_VORTEX_OUT then
		player:teleportTo(P.LAIR_EXIT)
		P.LAIR_EXIT:sendMagicEffect(CONST_ME_WATERSPLASH)
		return true
	end
	if P.get(player, "Questline") < 4 then
		player:teleportTo(fromPosition, true)
		msg(player, "The water swirls, but it does not take you anywhere.")
		return true
	end
	player:teleportTo(P.LAIR_ARRIVAL)
	P.LAIR_ARRIVAL:sendMagicEffect(CONST_ME_WATERSPLASH)
	return true
end
lairVortex:type("stepin")
lairVortex:position(P.LAIR_VORTEX_IN)
lairVortex:position(P.LAIR_VORTEX_OUT)
lairVortex:register()

-- ===== The sea journey =====
P.sea = P.sea or { players = {}, hazards = {} }
local S = P.sea

local function seaFree(pos)
	local tile = Tile(pos)
	return tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature()
end

local function updateIcon(player, points)
	player:setIcon("family-podzilla-boat", CreatureIconCategory_Quests, CreatureIconQuests_Water, math.max(0, points))
end

local function clearHazards()
	for _, id in ipairs(S.hazards) do
		local c = Creature(id)
		if c then
			c:remove()
		end
	end
	S.hazards = {}
end

local function spawnHazards()
	clearHazards()
	local function place(name)
		for _ = 1, 30 do
			local pos = Position(math.random(P.SEA.from.x + 6, P.SEA.to.x - 10), math.random(P.SEA.from.y + 1, P.SEA.to.y - 1), P.SEA.from.z)
			if seaFree(pos) then
				local m = Game.createMonster(name, pos, false, true)
				if m then
					S.hazards[#S.hazards + 1] = m:getId()
				end
				return
			end
		end
	end
	for _ = 1, P.SEA.storms do
		place("Storm")
	end
	for _ = 1, P.SEA.ghostShips do
		place("Ghost Ship")
	end
end

local function endJourney(player, success)
	local pid = player:getId()
	S.players[pid] = nil
	player:removeCondition(CONDITION_OUTFIT)
	player:removeIcon("family-podzilla-boat")
	if success then
		if P.get(player, "Questline") < 2 then
			P.set(player, "Questline", 2)
		end
		player:teleportTo(P.PLANT_SHIP)
		P.PLANT_SHIP:sendMagicEffect(CONST_ME_WATERSPLASH)
		msg(player, "You sail into the giant plant's mouth. Inside, the expedition ship lies safely at anchor.")
	else
		P.set(player, "JourneyRest", os.time() + P.SEA.rest)
		player:teleportTo(P.MERIANA)
		P.MERIANA:sendMagicEffect(CONST_ME_WATERSPLASH)
		msg(player, "Your boat is wrecked! The waves wash you ashore on Meriana.")
	end
	if next(S.players) == nil then
		clearHazards()
	end
end

local function startJourney(player)
	if not enabled() then
		return false
	end
	if next(S.players) ~= nil then
		msg(player, "The other boats are still out at sea. Wait until they are back.")
		return true
	end
	local crew = playersIn(P.SEA.shipFrom, P.SEA.shipTo)
	local slot = 0
	for _, member in ipairs(crew) do
		if P.get(member, "Questline") >= 1 and slot < #P.SEA.start then
			slot = slot + 1
			local outfit = Condition(CONDITION_OUTFIT)
			outfit:setTicks(P.SEA.limit * 1000 + 5000)
			outfit:setOutfit({ lookTypeEx = P.SEA.boatLook })
			member:addCondition(outfit)
			member:teleportTo(P.SEA.start[slot])
			P.SEA.start[slot]:sendMagicEffect(CONST_ME_WATERSPLASH)
			S.players[member:getId()] = { points = P.SEA.points, started = os.time() }
			updateIcon(member, P.SEA.points)
			msg(member, "You are a boat now! Sail west into the giant plant's mouth and keep away from storms, vortexes and ghost ships.")
		end
	end
	if slot > 0 then
		spawnHazards()
	end
	return true
end

local starter = Action()
function starter.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if P.get(player, "Questline") < 1 then
		return true
	end
	return startJourney(player)
end
starter:position(P.SEA.lever)
starter:position(P.SEA.helm)
starter:register()

local function lose(player, state, amount, effect)
	state.points = state.points - amount
	updateIcon(player, state.points)
	player:getPosition():sendMagicEffect(effect)
end

local vortex = MoveEvent()
function vortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	local state = S.players[player:getId()]
	if not state then
		return true
	end
	lose(player, state, P.SEA.vortexLoss, CONST_ME_WATERSPLASH)
	local back = Position(position.x + 3, position.y, position.z)
	if seaFree(back) then
		player:teleportTo(back)
	end
	return true
end
vortex:type("stepin")
for _, pos in ipairs(P.SEA.vortexes) do
	vortex:position(pos)
end
vortex:register()

local tick = GlobalEvent("FamilyPodzillaSea")
function tick.onThink(interval)
	if not enabled() then
		return true
	end
	for pid, state in pairs(S.players) do
		local player = Player(pid)
		if not player then
			S.players[pid] = nil
		else
			local pos = player:getPosition()
			if not P.inBox(pos, P.SEA.from, P.SEA.to) then
				endJourney(player, false)
			elseif pos.x <= P.SEA.mouthX then
				endJourney(player, true)
			else
				for _, id in ipairs(S.hazards) do
					local h = Creature(id)
					if h then
						local hp = h:getPosition()
						local d = math.max(math.abs(hp.x - pos.x), math.abs(hp.y - pos.y))
						if h:getName() == "Storm" and d <= 1 then
							lose(player, state, P.SEA.stormLoss, CONST_ME_BIGCLOUDS)
						elseif h:getName() == "Ghost Ship" and d <= 2 then
							lose(player, state, P.SEA.shipLoss, CONST_ME_MORTAREA)
						end
					end
				end
				if state.points <= 0 or os.time() - state.started > P.SEA.limit then
					endJourney(player, false)
				end
			end
		end
	end
	if next(S.players) == nil and #S.hazards > 0 then
		clearHazards()
	end
	-- someone left at sea after a logout or a restart goes back to Edron
	for _, player in ipairs(Game.getPlayers()) do
		if not S.players[player:getId()] and P.inBox(player:getPosition(), P.SEA.from, P.SEA.to) then
			player:removeCondition(CONDITION_OUTFIT)
			player:removeIcon("family-podzilla-boat")
			player:teleportTo(P.EDRON_DOCK)
		end
	end
	return true
end
tick:interval(1000)
tick:register()

-- ===== Part 2: Protect the Bloom =====
local B = P.BLOOM
P.bloom = P.bloom or { players = {}, active = false, bugs = {}, towers = {}, plants = {}, kills = 0 }
local G = P.bloom

local function bloomIcon(player)
	player:setIcon("family-podzilla-bloom", CreatureIconCategory_Quests, CreatureIconQuests_Earth, G.kills)
end

local function bloomPlayers()
	local list = {}
	for pid, _ in pairs(G.players) do
		local player = Player(pid)
		if player and P.inBox(player:getPosition(), B.from, B.to) then
			list[#list + 1] = player
		else
			G.players[pid] = nil
			if player then
				player:removeIcon("family-podzilla-bloom")
			end
		end
	end
	return list
end

local function spawnPlant(i)
	if not G.active then
		return
	end
	local old = G.plants[i] and Creature(G.plants[i])
	if old then
		return
	end
	local m = Game.createMonster("Wildly Growing Plant", B.plants[i], false, true)
	if m then
		m:registerEvent("FamilyPodzillaPlant")
		G.plants[i] = m:getId()
	end
end

local function removeIds(list)
	for k, id in pairs(list) do
		local c = Creature(type(id) == "table" and id.id or id)
		if c then
			c:remove()
		end
		list[k] = nil
	end
end

local function endBloom(success)
	G.active = false
	for _, player in ipairs(bloomPlayers()) do
		player:removeIcon("family-podzilla-bloom")
		if success and P.get(player, "Questline") == 5 then
			P.set(player, "Questline", 6)
		end
		player:teleportTo(B.back)
		B.back:sendMagicEffect(CONST_ME_TELEPORT)
		msg(player, success and "The invaders are gone and The Bloom is safe! Report to Two Lips." or "The Bloom has withered. The invaders won this time.")
	end
	G.players = {}
	removeIds(G.bugs)
	removeIds(G.towers)
	removeIds(G.plants)
	if G.bloomId and Creature(G.bloomId) then
		Creature(G.bloomId):remove()
	end
	G.bloomId = nil
end

local bloomLever = Action()
function bloomLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if G.active then
		msg(player, "Someone is already protecting The Bloom. Wait until they are done.")
		return true
	end
	local crew = {}
	for _, member in ipairs(playersIn(B.leverFrom, B.leverTo)) do
		if P.get(member, "Questline") >= 5 and #crew < #B.start then
			crew[#crew + 1] = member
		end
	end
	if #crew == 0 then
		return true
	end
	G.active, G.kills, G.started, G.players, G.nextBug = true, 0, os.time(), {}, 0
	local bloom = Game.createMonster("The Bloom", B.bloom, false, true)
	G.bloomId = bloom and bloom:getId()
	for i, member in ipairs(crew) do
		G.players[member:getId()] = true
		member:teleportTo(B.start[i])
		B.start[i]:sendMagicEffect(CONST_ME_TELEPORT)
		bloomIcon(member)
		msg(member, "Kill the wildly growing plants, throw their seeds on the fertile earth and let the blooming towers stop the invader bugs before they reach The Bloom!")
	end
	for i = 1, #B.plants do
		spawnPlant(i)
	end
	return true
end
bloomLever:position(B.lever)
bloomLever:register()

-- The portal east of Two Lips (BR/EN) to the lever room, and the way back.
local bloomPortal = MoveEvent()
function bloomPortal.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == B.exit then
		player:teleportTo(B.back)
		B.back:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if P.get(player, "Questline") < 5 then
		player:teleportTo(fromPosition, true)
		msg(player, "The plant priests do not let you into their sacred garden yet.")
		return true
	end
	player:teleportTo(B.leverArrival)
	B.leverArrival:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
bloomPortal:type("stepin")
bloomPortal:position(B.teleport)
bloomPortal:position(B.exit)
bloomPortal:register()

-- A wildly growing plant drops a random powerful seed (BR/EN); seed and plant are back after 60 s and 15 s (BR).
local plant = CreatureEvent("FamilyPodzillaPlant")
function plant.onDeath(creature)
	local pos = creature:getPosition()
	local id = creature:getId()
	for i, pid in pairs(G.plants) do
		if pid == id then
			G.plants[i] = nil
			addEvent(spawnPlant, B.plantReturn * 1000, i)
		end
	end
	local seedId = P.ITEM.seeds[math.random(#P.ITEM.seeds)]
	local seed = Game.createItem(seedId, 1, pos)
	if seed then
		addEvent(function()
			local tile = Tile(pos)
			local it = tile and tile:getItemById(seedId)
			if it then
				it:remove()
			end
		end, B.seedLife * 1000)
	end
	return true
end
plant:register()

-- A seed thrown on fertile earth grows a blooming tower for a minute (BR/EN).
local fertile = MoveEvent()
function fertile.onAddItem(moveitem, tileitem, position)
	if not enabled() or not G.active or not P.TOWERS[moveitem:getId()] then
		return true
	end
	local kind = moveitem:getId()
	for _, t in pairs(G.towers) do
		if Creature(t.id) and t.pos == position then
			return true
		end
	end
	moveitem:remove()
	local tower = Game.createMonster("Blooming Tower", position, false, true)
	if tower then
		position:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		local entry = { id = tower:getId(), kind = kind, pos = Position(position.x, position.y, position.z), born = os.time(), step = 0 }
		G.towers[#G.towers + 1] = entry
		addEvent(function()
			local c = Creature(entry.id)
			if c then
				c:remove()
			end
		end, B.towerLife * 1000)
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
local FERTILE_AID = 48833
fertile:type("additem")
fertile:aid(FERTILE_AID)
fertile:register()
groundAid("FamilyPodzillaFertileAid", B.fertile, FERTILE_AID)

-- The squares a tower's spell reaches (EN: each colour its own pattern; the patterns are ours). Part 4 uses it for
-- the towers in The Rootkraken's arena (def from P.ROOT_TOWERS).
function P.towerArea(t, def)
	def = def or P.TOWERS[t.kind]
	local area, c, n = {}, t.pos, def.size
	t.step = t.step + 1
	for dx = -n, n do
		for dy = -n, n do
			local hit = false
			if def.shape == "diamond" then
				hit = math.abs(dx) + math.abs(dy) <= n
			elseif def.shape == "square" then
				hit = true
			elseif def.shape == "plus" then
				hit = dx == 0 or dy == 0
			elseif def.shape == "rings" then
				hit = math.max(math.abs(dx), math.abs(dy)) == (t.step - 1) % n + 1
			elseif def.shape == "beam" then
				local dir = (t.step - 1) % 4 -- north, east, south, west: clockwise
				hit = (dir == 0 and dx == 0 and dy < 0) or (dir == 1 and dy == 0 and dx > 0) or (dir == 2 and dx == 0 and dy > 0) or (dir == 3 and dy == 0 and dx < 0)
			end
			if hit and not (dx == 0 and dy == 0) then
				area[#area + 1] = Position(c.x + dx, c.y + dy, c.z)
			end
		end
	end
	return area
end

local function killBug(bug)
	local pos = bug:getPosition()
	bug:remove()
	Game.createItem(P.ITEM.tarsus, 1, pos)
	pos:sendMagicEffect(CONST_ME_GREEN_RINGS)
	G.kills = G.kills + 1
	for _, player in ipairs(bloomPlayers()) do
		bloomIcon(player)
	end
end

function P.bloomTowersCast()
	for k, t in pairs(G.towers) do
		if not Creature(t.id) then
			G.towers[k] = nil
		else
			for _, pos in ipairs(P.towerArea(t)) do
				pos:sendMagicEffect(CONST_ME_PLANTATTACK)
				local tile = Tile(pos)
				local c = tile and tile:getTopCreature()
				if c and c:isMonster() and c:getName() == "Invader Bug" then
					killBug(c)
				end
			end
		end
	end
end

local towers = GlobalEvent("FamilyPodzillaTowers")
function towers.onThink(interval)
	if enabled() and G.active then
		P.bloomTowersCast()
	end
	return true
end
towers:interval(B.towerEvery)
towers:register()

-- The invader bugs walk the track towards The Bloom (BR: north, left, south, right).
function P.bloomStep()
	local now = os.time()
	if #bloomPlayers() == 0 then
		endBloom(false)
		return
	end
	if G.kills >= B.goal then
		endBloom(true)
		return
	end
	local bloom = G.bloomId and Creature(G.bloomId)
	if not bloom or bloom:getHealth() <= 0 or now - G.started > B.limit then
		endBloom(false)
		return
	end
	for k, b in pairs(G.bugs) do
		local bug = Creature(b.id)
		if not bug then
			G.bugs[k] = nil
		else
			local nextIndex = b.index + 1
			if nextIndex > #B.path then
				bug:remove()
				G.bugs[k] = nil
				local hp = bloom:getHealth() - 1
				B.bloom:sendMagicEffect(CONST_ME_DRAWBLOOD)
				if hp <= 0 then
					endBloom(false)
					return
				end
				bloom:setHealth(hp)
			else
				local tile = Tile(B.path[nextIndex])
				if tile and not tile:getTopCreature() then
					bug:teleportTo(B.path[nextIndex], true)
					b.index = nextIndex
				end
			end
		end
	end
	if now >= (G.nextBug or 0) then
		local tile = Tile(B.bugStart)
		if tile and not tile:getTopCreature() then
			local bug = Game.createMonster("Invader Bug", B.bugStart, false, true)
			if bug then
				G.bugs[#G.bugs + 1] = { id = bug:getId(), index = 1 }
				G.nextBug = now + B.bugEvery
			end
		end
	end
end

local bugs = GlobalEvent("FamilyPodzillaBugs")
function bugs.onThink(interval)
	if enabled() and G.active then
		P.bloomStep()
	end
	return true
end
bugs:interval(B.bugStep)
bugs:register()

-- ===== Part 2: Quara Quarrel =====
local H = P.HEART
P.heart = P.heart or { fire = H.start, nextRise = 0, nextDew = 0, dews = {}, lit = false }
local HS = P.heart

local function heartPlayers()
	return playersIn(H.from, H.to)
end

local function heartIcons()
	for _, player in ipairs(heartPlayers()) do
		player:setIcon("family-podzilla-heart", CreatureIconCategory_Quests, CreatureIconQuests_Fire, HS.fire)
	end
end

local function heartFree(pos)
	local tile = Tile(pos)
	if not tile or not tile:getGround() or tile:hasFlag(TILESTATE_BLOCKSOLID) or tile:getTopCreature() then
		return false
	end
	for _, h in ipairs(H.squares) do
		if h == pos then
			return false
		end
	end
	return true
end

function P.heartTick()
	local now = os.time()
	local present = heartPlayers()
	-- players who left lose the counter by their name
	for _, player in ipairs(Game.getPlayers()) do
		if not P.inBox(player:getPosition(), H.from, H.to) then
			player:removeIcon("family-podzilla-heart")
		end
	end
	if #present == 0 then
		HS.fire = H.start
		return
	end
	if now >= HS.nextRise then
		HS.fire = math.min(H.start, HS.fire + 1)
		HS.nextRise = now + H.rise
	end
	if HS.fire > 1 then
		H.center:sendMagicEffect(CONST_ME_FIREAREA)
	end
	-- dews appear on the floor and evaporate (EN: "It will evaporate soon.")
	for k, d in pairs(HS.dews) do
		if now >= d.gone then
			local tile = Tile(d.pos)
			local it = tile and tile:getItemById(P.ITEM.dew)
			if it then
				it:remove()
			end
			HS.dews[k] = nil
		end
	end
	local count = 0
	for _ in pairs(HS.dews) do
		count = count + 1
	end
	if now >= HS.nextDew and count < H.dewMax then
		for _ = 1, 20 do
			local pos = Position(math.random(H.from.x, H.to.x), math.random(H.from.y, H.to.y), H.from.z)
			if heartFree(pos) then
				if Game.createItem(P.ITEM.dew, 1, pos) then
					HS.dews[#HS.dews + 1] = { pos = pos, gone = now + H.dewLife }
				end
				break
			end
		end
		HS.nextDew = now + H.dewEvery
	end
	heartIcons()
end

local heartEvent = GlobalEvent("FamilyPodzillaHeart")
function heartEvent.onThink(interval)
	if enabled() then
		P.heartTick()
	end
	return true
end
heartEvent:interval(1000)
heartEvent:register()

-- A potent dew on the Plant Heart (BR server message): the fire goes down by one; at 1 every player in the room on
-- this mission is done (EN).
local dew = Action()
function dew.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not toPosition then
		return false
	end
	local onHeart = false
	for _, h in ipairs(H.squares) do
		if h == toPosition then
			onHeart = true
		end
	end
	if not onHeart then
		return false
	end
	item:remove(1)
	HS.fire = math.max(1, HS.fire - 1)
	toPosition:sendMagicEffect(CONST_ME_LOSEENERGY)
	player:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "The dew soothed the burning heart")
	if HS.fire <= 1 then
		for _, member in ipairs(heartPlayers()) do
			if P.get(member, "Questline") == 7 then
				P.set(member, "Questline", 8)
				msg(member, "The fire on the Plant Heart is out! Report to Two Lips.")
			end
		end
		HS.fire = H.start
		HS.nextRise = os.time() + 60
	end
	heartIcons()
	return true
end
dew:id(P.ITEM.dew)
dew:register()

-- Startup: the lair's bucklers and shields.
local startup = GlobalEvent("FamilyPodzillaStartup")
function startup.onStartup()
	if enabled() then
		P.lairReset()
	end
	return true
end
startup:register()
