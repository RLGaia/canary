-- Gaia Family server: 25 Years of Tibia part 3 (ours, 2026-12-05): MUD, Lord Retro and the Formal Dress outfit.
-- Extends FamilyTwentyFive (family_twenty_five_years.lua). Upstream v3.6.1 has no MUD, no fight creatures and no rooms
-- for the fight; our map has the lever room (33512-33522,31052-31058,15) and its way out. Rodrigo (2026-12-05): four
-- rooms of our own that allude to the wiki stages, the wiki mechanics with family numbers (fewer creatures, slower
-- counter, fewer repeats).
--
-- Sources: TibiaWiki BR backup "25 Years of Tibia Quest" (MUD's transcript, the four stages, the counter, the cakes,
-- the hammer, the Easter eggs), "Formal Dress Outfits Quest", creature pages (Lord Retro 2500, Retros Treasure 37500,
-- Allusion 7000, Bot 1000 health); TibiaWiki EN creature pages (sounds, no damage from players), item pages (ids),
-- "Formal Dress Outfits Quest/Spoiler" (addon messages, items not used up), Retros Treasure loot statistics.
--
--   * The blue fire of old Thais leads to MUD's black room. Players have a minute there (ours; BR: a time limit),
--     then they are back in old Thais. MUD: hi, MUD, yes, yes, yes (BR lines); with the full picture album he sends
--     you to the lever room, without it back to old Thais (BR).
--   * The lever (33515,31055,15; players on 33516-33520,31055, as other servers) starts the fight for everyone on
--     those squares; one group at a time; the wait follows the family boss cooldown (20 h, at most until midnight).
--   * The counter X (BR): bug exori +6 (minor) / +12 (major), Lord Retro's blow +12, the Community Manager's hearts
--     -10 every 2 seconds next to him; at 100 you are thrown out (BR). If the Community Manager dies, the fight fails
--     (BR). 30 minutes at most (ours). Every number here is ours.
--   * Stage 1, Rookgaard: Hard Times (6, BR "a line") near the Time Distortion become Blissful Times, which explode
--     2 seconds later, turning nearby Hard Times and hitting the Parcel Castles for 500 (BR). One castle broken: on
--     to stage 2 (BR).
--   * Stage 2, Thais castle: two minor bugs and a major bug; a Festival Cake appears; only the bugs' exori breaks it
--     into a festival cake, used on Lord Retro: 3 times (BR 4).
--   * Stage 3, the Demon Oak: a Bot ends on an open trap, a Spoiler on an Ignore Button, a Toxic Tibia Troll and a
--     Major Bug under The Ban Hammer (the unremarkable hammer from the chest, used on the Community Manager). 6 of
--     them (BR: "as you do the mechanics").
--   * Stage 4, Ferumbras' Citadel: 2 seconds next to the Community Manager (two heart pulses) turn you into
--     Ferumbras for 20 s; your wave hits Allusions (800 of their 3000) and, once he is free, Lord Retro (250 of his
--     2500) every 2 seconds. A dead Allusion leaves an Easter egg; 2 eggs (BR 3) on the magic walls free Lord Retro.
--   * Lord Retro defeated: Retros Treasure in the middle (BR), the Formal Dress outfit for everyone in the fight
--     (BR/EN), the shortcuts open (part 2). The brass button and the decorative plume (from the treasure) give the
--     addons, are not used up, and both give Sharp Dressed (BR/EN).
FamilyTwentyFive = FamilyTwentyFive or {}
local Y = FamilyTwentyFive
local R = {}
Y.R = R

local P = function(x, y, z)
	return Position(x, y, z)
end

R.MUD_ROOM = { from = P(33601, 31037, 15), to = P(33615, 31047, 15) }
R.MUD_ARRIVAL = P(33608, 31045, 15)
R.MUD_TIME = 60 -- ours
R.OLD_THAIS = P(33449, 31016, 14) -- south of the blue fire
R.LEVER = P(33515, 31055, 15)
R.LANES = { P(33516, 31055, 15), P(33517, 31055, 15), P(33518, 31055, 15), P(33519, 31055, 15), P(33520, 31055, 15) }
R.LEVER_ARRIVAL = P(33518, 31053, 15)
R.EXIT = P(33446, 31016, 14) -- where the lever room's own forcefield leads
R.EXIT_AID = 48826
R.OBJECT_AID = 48827
R.COOLDOWN = 20 * 60 * 60

R.ITEM = {
	egg = 37167,
	cake = 37168,
	button = 37169,
	hammer = 37170,
	banHammer = 37171,
	trap = 31924,
	closedTrap = 31925,
	magicWall = 2129,
	albumFull = 37311,
	brassButton = 37604,
	plume = 37605,
	treasureCorpse = 2478,
}
R.OUTFIT = { female = 1460, male = 1461 }
R.FERUMBRAS_LOOK = 229

-- family numbers (all ours)
R.N = {
	tick = 1000,
	counterMax = 100,
	hearts = 10,
	minorBug = 6,
	majorBug = 12,
	retroBlow = 12,
	timeLimit = 30 * 60,
	stageDelay = 4,
	cmRegen = 40,
	cmMinor = 150,
	cmMajor = 300,
	hardTimes = 6,
	hardTimesRespawn = 5,
	pulseEvery = 3,
	pulseRange = 3,
	fuse = 2,
	blastRange = 3,
	parcelDamage = 500, -- BR
	cakes = 3,
	cakeDelay = 6,
	stage3Needed = 6,
	stage3Respawn = 5,
	trapReopen = 20,
	allusions = 2,
	allusionRespawn = 5,
	eggs = 2,
	feruPulses = 2,
	feruTime = 20,
	waveRange = 2,
	allusionWave = 800,
	retroWave = 250,
}

R.STAGES = {
	{
		name = "Rookgaard",
		from = P(33621, 31037, 15),
		to = P(33643, 31053, 15),
		entry = P(33633, 31039, 15),
		retro = P(33623, 31045, 15),
		parcels = { P(33627, 31040, 15), P(33627, 31043, 15), P(33627, 31047, 15), P(33627, 31050, 15) },
		distortion = P(33640, 31045, 15),
		spawn = { from = P(33630, 31038, 15), to = P(33637, 31052, 15) },
		text = "You are in a strange version of Rookgaard. Lord Retro hides behind his parcel castles. Lead the Hard Times to the Time Distortion in the east: what it touches turns blissful and explodes.",
	},
	{
		name = "Thais castle",
		from = P(33649, 31037, 15),
		to = P(33667, 31053, 15),
		entry = P(33658, 31051, 15),
		retro = P(33658, 31039, 15),
		cm = P(33658, 31045, 15),
		bugs = { { "Minor Bug", P(33651, 31040, 15) }, { "Minor Bug", P(33665, 31040, 15) }, { "Major Bug", P(33651, 31051, 15) } },
		text = "The throne room of a castle. Keep the bugs away from the Community Manager. Their blows break the festival cakes; serve those to Lord Retro.",
	},
	{
		name = "Demon Oak",
		from = P(33673, 31037, 15),
		to = P(33693, 31053, 15),
		entry = P(33683, 31051, 15),
		retro = P(33683, 31038, 15),
		cm = P(33683, 31045, 15),
		chest = P(33674, 31045, 15),
		spots = { P(33675, 31039, 15), P(33691, 31039, 15), P(33675, 31052, 15), P(33691, 31052, 15) },
		kinds = { "Bot", "Spoiler", "Toxic Tibia Troll", "Major Bug" },
		text = "A gloomy old oak. Bots fall into open traps, spoilers into Ignore Buttons, and trolls and bugs only fear The Ban Hammer: the chest in the west holds a hammer for the Community Manager to charge.",
	},
	{
		name = "Ferumbras' Citadel",
		from = P(33699, 31037, 15),
		to = P(33717, 31055, 15),
		entry = P(33708, 31053, 15),
		retro = P(33708, 31039, 15),
		cm = P(33708, 31047, 15),
		spots = { P(33701, 31042, 15), P(33715, 31042, 15), P(33701, 31052, 15), P(33715, 31052, 15) },
		text = "Ferumbras' Citadel! Stay next to the Community Manager to become Ferumbras himself. Allusions leave Easter eggs that crack the magic walls around Lord Retro.",
	},
}
R.TRAPS = { P(33677, 31040, 15), P(33689, 31040, 15), P(33677, 31050, 15), P(33689, 31050, 15) }

R.fight = nil
R.mudTimers = {}

-- Overridable in self-tests.
function R.player(cid)
	return Player(cid)
end

function R.creature(cid)
	return Creature(cid)
end

function R.hurt(player, min, max)
	if type(player) == "userdata" then
		doTargetCombatHealth(0, player, COMBAT_PHYSICALDAMAGE, -min, -max, CONST_ME_NONE)
	end
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function inBox(pos, from, to)
	return pos.x >= from.x and pos.x <= to.x and pos.y >= from.y and pos.y <= to.y and pos.z >= from.z and pos.z <= to.z
end

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end

local function effectArea(center, range, effect)
	for dx = -range, range do
		for dy = -range, range do
			Position(center.x + dx, center.y + dy, center.z):sendMagicEffect(effect)
		end
	end
end

-- ===== MUD =====
function R.inMudRoom(pos)
	return inBox(pos, R.MUD_ROOM.from, R.MUD_ROOM.to)
end

function Y.blueFire(player, fromPosition)
	player:teleportTo(R.MUD_ARRIVAL)
	R.MUD_ARRIVAL:sendMagicEffect(CONST_ME_TELEPORT)
	local cid = player:getId()
	local token = (R.mudTimers[cid] or 0) + 1
	R.mudTimers[cid] = token
	addEvent(function()
		local p = R.player(cid)
		if p and R.mudTimers[cid] == token and R.inMudRoom(p:getPosition()) then
			p:teleportTo(R.OLD_THAIS)
			R.OLD_THAIS:sendMagicEffect(CONST_ME_TELEPORT)
			msg(p, "The darkness fades and you find yourself back in old Thais.") -- ours
		end
	end, R.MUD_TIME * 1000)
	return true
end

-- MUD's talk after the greeting (BR transcript).
function Y.mudSay(npc, player, message, handler)
	local cid = player:getId()
	local topic = handler:getTopic(cid) or 0
	if topic == 0 and MsgContains(message, "mud") then
		handler:say("Hello adventurer. You've come a long way, haven't you?", npc, player)
		handler:setTopic(cid, 1)
	elseif topic == 1 and MsgContains(message, "yes") then
		handler:say("Well, haven't we all? Well, I think you've gone a bit too ... far. Don't you think?", npc, player)
		handler:setTopic(cid, 2)
	elseif topic == 2 and MsgContains(message, "yes") then
		handler:say("Isn't this a bit further than anyone in this world ever went, indeed? How about fighting Lord Retro now?", npc, player)
		handler:setTopic(cid, 3)
	elseif topic == 3 and MsgContains(message, "yes") then
		handler:say("Great. Good luck, brave adventurer!", npc, player)
		handler:setTopic(cid, 0)
		Y.mudSend(player)
	elseif topic > 0 and MsgContains(message, "no") then
		handler:say("...", npc, player) -- ours
		handler:setTopic(cid, 0)
	else
		return false
	end
	return true
end

function Y.mudSend(player)
	R.mudTimers[player:getId()] = nil
	if player:getItemCount(R.ITEM.albumFull) > 0 then
		Y.raise(player, 11)
		player:teleportTo(R.LEVER_ARRIVAL)
		R.LEVER_ARRIVAL:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	player:teleportTo(R.OLD_THAIS)
	R.OLD_THAIS:sendMagicEffect(CONST_ME_TELEPORT)
	msg(player, "MUD sends you back to old Thais. Your picture album is not complete yet.") -- ours (BR: sent back without the full album)
	return false
end

-- ===== The lever =====
function R.retroWaitLeft(player)
	local until_ = tonumber(Y.kv(player):get("retro-next")) or 0
	return math.max(0, until_ - os.time())
end

function R.setWait(player)
	local value = os.time() + R.COOLDOWN
	if Family and Family.bossWaitEnd then
		value = Family.bossWaitEnd(value)
	end
	Y.kv(player):set("retro-next", value)
end

function R.useLever(player)
	local onLane = false
	for _, pos in ipairs(R.LANES) do
		if player:getPosition() == pos then
			onLane = true
		end
	end
	if not onLane then
		msg(player, "Stand in one of the lanes to start the fight.") -- ours
		return true
	end
	if R.fight then
		msg(player, "There's already someone fighting with Lord Retro.") -- BossLever's line
		return true
	end
	local group = {}
	for _, pos in ipairs(R.LANES) do
		local tile = Tile(pos)
		local p = tile and tile:getTopCreature()
		p = p and p:getPlayer()
		if p then
			if Y.get(p) < 11 then
				msg(player, "Only those MUD sent here can face Lord Retro.") -- ours
				return true
			end
			local left = R.retroWaitLeft(p)
			if left > 0 and p:getGroup():getId() < GROUP_TYPE_GOD then
				local text = "You have to wait " .. Game.getTimeInWords(left) .. " to face Lord Retro again!" -- BossLever's line
				msg(p, text)
				if p ~= player then
					msg(player, "A member in your team has to wait " .. Game.getTimeInWords(left) .. " to face Lord Retro again!")
				end
				return true
			end
			group[#group + 1] = p
		end
	end
	for _, p in ipairs(group) do
		R.setWait(p)
	end
	R.start(group)
	return true
end

-- ===== The fight =====
local function fightPlayers(f)
	local out = {}
	for cid, entry in pairs(f.players) do
		local p = R.player(cid)
		if p then
			out[#out + 1] = { player = p, entry = entry, cid = cid }
		end
	end
	return out
end
R.fightPlayers = fightPlayers

local function tell(f, text)
	for _, e in ipairs(fightPlayers(f)) do
		msg(e.player, text)
	end
end

function R.setIcon(player, value)
	if player.setIcon then
		player:setIcon("family-retro", CreatureIconCategory_Quests, CreatureIconQuests_WhiteCross, value)
	end
end

function R.removeIcon(player)
	if player.removeIcon then
		player:removeIcon("family-retro")
	end
end

function R.spawn(name, pos, data)
	local f = R.fight
	local m = Game.createMonster(name, pos, false, true)
	if not m then
		return nil
	end
	data = data or {}
	data.kind = name
	f.mons[m:getId()] = data
	return m
end

function R.mons(kind)
	local f = R.fight
	local out = {}
	if not f then
		return out
	end
	for cid, data in pairs(f.mons) do
		local m = R.creature(cid)
		if not m then
			f.mons[cid] = nil
		elseif not kind or data.kind == kind then
			out[#out + 1] = { m = m, cid = cid, data = data }
		end
	end
	return out
end

function R.removeMon(cid, effect)
	local f = R.fight
	local m = R.creature(cid)
	if m then
		if effect then
			m:getPosition():sendMagicEffect(effect)
		end
		m:remove()
	end
	if f then
		f.mons[cid] = nil
	end
end

-- Damage from the fight script; true when it is gone.
function R.damage(m, amount)
	if m:getHealth() <= amount then
		return true
	end
	m:addHealth(-amount, COMBAT_UNDEFINEDDAMAGE) -- not one of the elements they are immune to
	return false
end

function R.freeSquare(from, to, avoid, avoidRange)
	for _ = 1, 40 do
		local pos = Position(math.random(from.x, to.x), math.random(from.y, to.y), from.z)
		local tile = Tile(pos)
		if tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature() and #(tile:getItems() or {}) == 0 and (not avoid or not near(pos, avoid, avoidRange or 0)) then
			return pos
		end
	end
	return nil
end

local function idOf(m)
	return m and m:getId() or 0
end

function R.start(group, options)
	R.reset()
	local f = {
		players = {},
		mons = {},
		n = 0,
		stage = 0,
		started = os.time(),
		token = math.random(1, 2 ^ 30),
	}
	R.fight = f
	for _, p in ipairs(group) do
		f.players[p:getId()] = { counter = 0, feru = 0, feruUntil = 0 }
		R.setIcon(p, 0)
	end
	R.enterStage(1)
	if not (options and options.noLoop) then
		R.loop(f.token)
	end
	return f
end

function R.loop(token)
	local f = R.fight
	if not f or f.token ~= token then
		return
	end
	R.tick()
	if R.fight and R.fight.token == token then
		addEvent(R.loop, R.N.tick, token)
	end
end

function R.enterStage(s)
	local f = R.fight
	for _, e in ipairs(R.mons()) do
		R.removeMon(e.cid)
	end
	f.stage = s
	f.progress = 0
	f.nextStageAt = nil
	f.freed = false
	f.stageStart = f.n
	local st = R.STAGES[s]
	f.retro = idOf(R.spawn("Lord Retro", st.retro))
	if st.cm then
		f.cm = idOf(R.spawn("Community Manager", st.cm))
	else
		f.cm = nil
	end
	if s == 1 then
		for _, pos in ipairs(st.parcels) do
			R.spawn("Parcel Castle", pos)
		end
		R.spawn("Time Distortion", st.distortion)
		for _ = 1, R.N.hardTimes do
			local pos = R.freeSquare(st.spawn.from, st.spawn.to)
			if pos then
				R.spawn("Hard Times", pos)
			end
		end
		f.htAt = 0
	elseif s == 2 then
		for _, b in ipairs(st.bugs) do
			R.spawn(b[1], b[2])
		end
		f.cakeAt = f.n + 2
	elseif s == 3 then
		f.slots = {}
		for i, kind in ipairs(st.kinds) do
			f.slots[kind] = { id = idOf(R.spawn(kind, st.spots[i])), at = 0, spot = i }
		end
	elseif s == 4 then
		f.allusionAt = 0
		for i = 1, R.N.allusions do
			R.spawn("Allusion", st.spots[i])
		end
	end
	for _, e in ipairs(fightPlayers(f)) do
		e.player:teleportTo(st.entry)
		e.entry.feru = 0
	end
	st.entry:sendMagicEffect(CONST_ME_TELEPORT)
	tell(f, st.text)
end

function R.stageBox(f)
	local st = R.STAGES[math.max(1, f.stage)]
	return st.from, st.to
end

function R.inFightRooms(pos)
	for _, st in ipairs(R.STAGES) do
		if inBox(pos, st.from, st.to) then
			return true
		end
	end
	return false
end

-- Players who left the room (exit, death, logout) are no longer in the fight.
function R.refresh(f)
	local from, to = R.stageBox(f)
	for cid, entry in pairs(f.players) do
		local p = R.player(cid)
		if not p or not inBox(p:getPosition(), from, to) then
			if p then
				R.removeIcon(p)
			end
			f.players[cid] = nil
		end
	end
	if next(f.players) == nil then
		R.reset()
	end
end

function R.kick(cid, text)
	local f = R.fight
	local p = R.player(cid)
	if f then
		f.players[cid] = nil
	end
	if p then
		R.removeIcon(p)
		p:teleportTo(R.EXIT)
		R.EXIT:sendMagicEffect(CONST_ME_TELEPORT)
		if text then
			msg(p, text)
		end
	end
end

function R.fail(text)
	local f = R.fight
	if not f then
		return
	end
	for cid in pairs(f.players) do
		R.kick(cid, text)
	end
	R.reset()
end

function R.addCounter(cid, amount)
	local f = R.fight
	local entry = f and f.players[cid]
	if not entry or f.done then
		return
	end
	entry.counter = math.max(0, math.min(R.N.counterMax, entry.counter + amount))
	local p = R.player(cid)
	if p then
		R.setIcon(p, entry.counter)
	end
	if entry.counter >= R.N.counterMax then
		R.kick(cid, "Your counter reached 100. Lord Retro's bugs throw you out of the game.") -- ours
	end
end

function R.tick()
	local f = R.fight
	if not f then
		return
	end
	f.n = f.n + 1
	R.refresh(f)
	if R.fight ~= f then
		return
	end
	if f.done then
		return
	end
	if os.time() - f.started > R.N.timeLimit then
		R.fail("Time is up. Lord Retro's game is over for now.") -- ours
		return
	end
	if f.nextStageAt and f.n >= f.nextStageAt then
		R.enterStage(f.stage + 1)
		return
	end
	R["stage" .. f.stage](f)
	if R.fight ~= f or f.done then
		return
	end
	if f.cm then
		R.hearts(f)
		if R.fight ~= f then
			return
		end
		R.bugs(f)
	end
end

-- The Community Manager's hearts lower the counter of everyone next to him (BR); in the citadel they also turn
-- you into Ferumbras (BR: stay next to him until you look like Ferumbras).
function R.hearts(f)
	local cm = R.creature(f.cm)
	if not cm then
		R.fail("The Community Manager has fallen. Lord Retro wins this time.") -- ours
		return
	end
	if cm:getHealth() < cm:getMaxHealth() then
		cm:addHealth(R.N.cmRegen)
	end
	if f.n % 2 ~= 0 then
		return
	end
	local cpos = cm:getPosition()
	effectArea(cpos, 1, CONST_ME_HEARTS)
	for _, e in ipairs(fightPlayers(f)) do
		if near(e.player:getPosition(), cpos, 1) then
			R.addCounter(e.cid, -R.N.hearts)
			if f.stage == 4 and os.time() >= e.entry.feruUntil then
				e.entry.feru = e.entry.feru + 1
				if e.entry.feru >= R.N.feruPulses then
					R.becomeFerumbras(e.player, e.entry)
				end
			end
		else
			e.entry.feru = 0
		end
	end
end

function R.becomeFerumbras(player, entry)
	entry.feru = 0
	entry.feruUntil = os.time() + R.N.feruTime
	local c = Condition(CONDITION_OUTFIT)
	c:setTicks(R.N.feruTime * 1000)
	c:setOutfit({ lookType = R.FERUMBRAS_LOOK })
	player:addCondition(c)
	player:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
	msg(player, "You feel the power of Ferumbras flowing through you!") -- ours
end

-- The bugs' exori (BR): raises the counter, hurts the Community Manager, breaks festival cakes.
function R.bugs(f)
	if f.n % R.N.pulseEvery ~= 0 then
		return
	end
	local cm = R.creature(f.cm)
	for _, b in ipairs(R.mons()) do
		if (b.data.kind == "Minor Bug" or b.data.kind == "Major Bug") and math.random(100) <= 60 then
			R.exori(f, b.m, b.data.kind == "Major Bug", cm)
			if R.fight ~= f then
				return
			end
		end
	end
end

function R.exori(f, bug, major, cm)
	local bpos = bug:getPosition()
	effectArea(bpos, 1, CONST_ME_HITAREA)
	for _, e in ipairs(fightPlayers(f)) do
		if near(e.player:getPosition(), bpos, 1) then
			if major then
				R.hurt(e.player, 80, 160)
			else
				R.hurt(e.player, 40, 90)
			end
			R.addCounter(e.cid, major and R.N.majorBug or R.N.minorBug)
		end
	end
	if cm and near(cm:getPosition(), bpos, 1) then
		if R.damage(cm, major and R.N.cmMajor or R.N.cmMinor) then
			R.removeMon(f.cm)
			R.fail("The Community Manager has fallen. Lord Retro wins this time.") -- ours
			return
		end
	end
	for _, c in ipairs(R.mons("Festival Cake")) do
		if near(c.m:getPosition(), bpos, 1) then
			local pos = c.m:getPosition()
			R.removeMon(c.cid, CONST_ME_GIFT_WRAPS)
			Game.createItem(R.ITEM.cake, 1, pos)
			f.cakeAt = f.n + R.N.cakeDelay
		end
	end
end

-- ===== Stage 1 =====
function R.stage1(f)
	local st = R.STAGES[1]
	for _, b in ipairs(R.mons("Blissful Times")) do
		if f.n >= b.data.born + R.N.fuse then
			R.blast(f, b)
			if f.nextStageAt or R.fight ~= f then
				break
			end
		end
	end
	if (f.n - f.stageStart) % R.N.pulseEvery == 0 then
		effectArea(st.distortion, R.N.pulseRange, CONST_ME_PURPLEENERGY)
		for _, h in ipairs(R.mons("Hard Times")) do
			if near(h.m:getPosition(), st.distortion, R.N.pulseRange) then
				R.toBliss(f, h)
			end
		end
	end
	if #R.mons("Hard Times") < R.N.hardTimes and f.n >= f.htAt then
		local pos = R.freeSquare(st.spawn.from, st.spawn.to)
		if pos then
			R.spawn("Hard Times", pos)
			pos:sendMagicEffect(CONST_ME_TELEPORT)
		end
		f.htAt = f.n + R.N.hardTimesRespawn
	end
end

function R.toBliss(f, h)
	local pos = h.m:getPosition()
	R.removeMon(h.cid)
	R.spawn("Blissful Times", pos, { born = f.n })
	pos:sendMagicEffect(CONST_ME_YELLOW_RINGS)
end

function R.blast(f, b)
	local pos = b.m:getPosition()
	R.removeMon(b.cid)
	effectArea(pos, R.N.blastRange, CONST_ME_FIREWORK_YELLOW)
	for _, h in ipairs(R.mons("Hard Times")) do
		if near(h.m:getPosition(), pos, R.N.blastRange) then
			R.toBliss(f, h)
		end
	end
	for _, c in ipairs(R.mons("Parcel Castle")) do
		if near(c.m:getPosition(), pos, R.N.blastRange) and not f.nextStageAt then
			if R.damage(c.m, R.N.parcelDamage) then
				R.removeMon(c.cid, CONST_ME_BLOCKHIT)
				local retro = R.creature(f.retro)
				if retro then
					retro:say("My castle! You will pay for this!", TALKTYPE_MONSTER_YELL) -- ours
				end
				tell(f, "A parcel castle falls apart and Lord Retro flees!") -- ours
				f.nextStageAt = f.n + R.N.stageDelay
			end
		end
	end
end

-- ===== Stage 2 =====
function R.stage2(f)
	local st = R.STAGES[2]
	if f.cakeAt and f.n >= f.cakeAt and #R.mons("Festival Cake") == 0 then
		local pos = R.freeSquare(Position(st.from.x + 1, st.from.y + 1, st.from.z), Position(st.to.x - 1, st.to.y - 1, st.to.z), st.cm, 2)
		if pos then
			R.spawn("Festival Cake", pos)
			pos:sendMagicEffect(CONST_ME_GIFT_WRAPS)
			f.cakeAt = nil
		end
	end
end

local RETRO_LINES = {
	"THE PRINCESS IS MINE ALONE!",
	"I'll make you all outdated!",
	"My daughter Nostalgia will avenge me!",
	"One retro version to rule them all!",
	"One day Lord Retro will rule!",
} -- EN sounds

function R.retroSays(f)
	local retro = R.creature(f.retro)
	if retro then
		retro:say(RETRO_LINES[math.random(#RETRO_LINES)], TALKTYPE_MONSTER_YELL)
	end
end

function R.inFight(player)
	local f = R.fight
	return f and f.players[player:getId()] and f
end

function R.useCake(player, item, target)
	local f = R.inFight(player)
	if not f or f.stage ~= 2 or f.nextStageAt or not target or not target.getId or target:getId() ~= f.retro then
		return false
	end
	item:remove(1)
	target:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
	f.progress = f.progress + 1
	R.retroSays(f)
	if f.progress >= R.N.cakes then
		tell(f, "Lord Retro has had enough cake and vanishes!") -- ours
		f.nextStageAt = f.n + R.N.stageDelay
	else
		f.cakeAt = f.cakeAt or (f.n + R.N.cakeDelay)
	end
	return true
end

-- ===== Stage 3 =====
function R.stage3(f)
	local st = R.STAGES[3]
	for i, kind in ipairs(st.kinds) do
		local slot = f.slots[kind]
		if not R.creature(slot.id) and slot.at > 0 and f.n >= slot.at then
			slot.spot = slot.spot % #st.spots + 1
			slot.id = idOf(R.spawn(kind, st.spots[slot.spot]))
			slot.at = 0
		end
	end
end

function R.stage3Done(f, cid, effect)
	local data = f.mons[cid]
	if not data then
		return false
	end
	local slot = f.slots[data.kind]
	R.removeMon(cid, effect)
	if slot then
		slot.at = f.n + R.N.stage3Respawn
	end
	f.progress = f.progress + 1
	R.retroSays(f)
	if f.progress >= R.N.stage3Needed and not f.nextStageAt then
		tell(f, "Lord Retro gets frustrated and vanishes!") -- ours (BR: he gets frustrated)
		f.nextStageAt = f.n + R.N.stageDelay
	end
	return true
end

function R.onTrap(creature, item)
	local f = R.fight
	if not f or f.stage ~= 3 then
		return false
	end
	local data = f.mons[creature:getId()]
	if not data or data.kind ~= "Bot" then
		return false
	end
	local pos = item:getPosition()
	item:transform(R.ITEM.closedTrap)
	addEvent(function()
		local tile = Tile(pos)
		local closed = tile and tile:getItemById(R.ITEM.closedTrap)
		if closed then
			closed:transform(R.ITEM.trap)
		end
	end, R.N.trapReopen * 1000)
	return R.stage3Done(f, creature:getId(), CONST_ME_BLOCKHIT)
end

function R.onButton(creature)
	local f = R.fight
	if not f or f.stage ~= 3 then
		return false
	end
	local data = f.mons[creature:getId()]
	if not data or data.kind ~= "Spoiler" then
		return false
	end
	return R.stage3Done(f, creature:getId(), CONST_ME_POFF)
end

function R.takeHammer(player)
	if player:getItemCount(R.ITEM.hammer) > 0 or player:getItemCount(R.ITEM.banHammer) > 0 then
		msg(player, "You already carry a hammer.") -- ours
		return true
	end
	player:addItem(R.ITEM.hammer, 1)
	msg(player, "You found an unremarkable hammer.") -- ours
	return true
end

function R.chargeHammer(player, item, target)
	local f = R.fight
	if not f or not target or not target.getId or target:getId() ~= f.cm then
		return false
	end
	item:transform(R.ITEM.banHammer)
	target:getPosition():sendMagicEffect(CONST_ME_YELLOW_RINGS)
	msg(player, "The Community Manager charges your hammer. It is The Ban Hammer now!") -- ours
	return true
end

function R.useBanHammer(player, item, target)
	local f = R.inFight(player)
	if not f or f.stage ~= 3 or not target or not target.getId then
		return false
	end
	local data = f.mons[target:getId()]
	if not data or (data.kind ~= "Toxic Tibia Troll" and data.kind ~= "Major Bug") then
		return false
	end
	item:transform(R.ITEM.hammer) -- ours: charge it again for the next one
	return R.stage3Done(f, target:getId(), CONST_ME_STUN)
end

-- ===== Stage 4 =====
function R.stage4(f)
	local st = R.STAGES[4]
	if #R.mons("Allusion") < R.N.allusions and f.n >= f.allusionAt then
		local spot = st.spots[math.random(#st.spots)]
		R.spawn("Allusion", spot)
		spot:sendMagicEffect(CONST_ME_TELEPORT)
		f.allusionAt = f.n + R.N.allusionRespawn
	end
	if f.n % 2 ~= 0 then
		return
	end
	local retro = R.creature(f.retro)
	for _, e in ipairs(fightPlayers(f)) do
		if os.time() < e.entry.feruUntil then
			R.wave(f, e.player)
			if f.done or R.fight ~= f then
				return
			end
		end
	end
	if f.freed and retro then
		local rpos = retro:getPosition()
		for _, e in ipairs(fightPlayers(f)) do
			if near(e.player:getPosition(), rpos, 1) then
				rpos:sendMagicEffect(CONST_ME_HITAREA_RED)
				R.hurt(e.player, 100, 200)
				R.addCounter(e.cid, R.N.retroBlow)
				break
			end
		end
	end
end

function R.wave(f, player)
	local ppos = player:getPosition()
	effectArea(ppos, R.N.waveRange, CONST_ME_MORTAREA)
	for _, a in ipairs(R.mons("Allusion")) do
		if near(a.m:getPosition(), ppos, R.N.waveRange) then
			if R.damage(a.m, R.N.allusionWave) then
				local pos = a.m:getPosition()
				R.removeMon(a.cid, CONST_ME_MORTAREA)
				Game.createItem(R.ITEM.egg, 1, pos)
				f.allusionAt = f.n + R.N.allusionRespawn
			end
		end
	end
	local retro = R.creature(f.retro)
	if f.freed and retro and near(retro:getPosition(), ppos, R.N.waveRange) then
		if R.damage(retro, R.N.retroWave) then
			R.victory(f)
		end
	end
end

function R.cellWalls()
	local c = R.STAGES[4].retro
	local out = {}
	for dx = -1, 1 do
		for dy = -1, 1 do
			if dx ~= 0 or dy ~= 0 then
				out[#out + 1] = Position(c.x + dx, c.y + dy, c.z)
			end
		end
	end
	return out
end

function R.useEgg(player, item, target)
	local f = R.inFight(player)
	if not f or f.stage ~= 4 or f.freed or not target or not target.isItem or target:getId() ~= R.ITEM.magicWall then
		return false
	end
	item:remove(1)
	target:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
	f.progress = f.progress + 1
	if f.progress >= R.N.eggs then
		for _, pos in ipairs(R.cellWalls()) do
			local tile = Tile(pos)
			local wall = tile and tile:getItemById(R.ITEM.magicWall)
			if wall then
				wall:remove()
				pos:sendMagicEffect(CONST_ME_POFF)
			end
		end
		f.freed = true
		local retro = R.creature(f.retro)
		if retro then
			retro:say("FREE AT LAST! NOW YOU WILL BE OUTDATED!", TALKTYPE_MONSTER_YELL) -- ours
		end
		tell(f, "The magic walls crumble. Lord Retro is free!") -- ours
	else
		msg(player, "The magic walls crack.") -- ours
	end
	return true
end

function R.victory(f)
	f.done = true
	local st = R.STAGES[4]
	R.removeMon(f.retro, CONST_ME_MORTAREA)
	for _, e in ipairs(R.mons()) do
		R.removeMon(e.cid)
	end
	f.cm = nil
	local m = R.spawn("Retros Treasure", st.cm)
	if m then
		st.cm:sendMagicEffect(CONST_ME_GIFT_WRAPS)
	end
	for _, e in ipairs(fightPlayers(f)) do
		R.reward(e.player)
		R.removeIcon(e.player)
	end
end

function R.reward(player)
	Y.raise(player, 20)
	if not player:hasOutfit(R.OUTFIT.female) and not player:hasOutfit(R.OUTFIT.male) then
		player:addOutfit(R.OUTFIT.female)
		player:addOutfit(R.OUTFIT.male)
		msg(player, "You defeated Lord Retro! You may wear the Formal Dress outfit now.") -- ours
	else
		msg(player, "You defeated Lord Retro!") -- ours
	end
	player:getPosition():sendMagicEffect(CONST_ME_FIREWORK_YELLOW)
end

-- Everything the fight left behind goes (creatures, cakes, eggs, hammers, the treasure's chest); traps open again,
-- the magic walls come back.
function R.reset()
	R.fight = nil
	local loose = {
		[R.ITEM.egg] = true,
		[R.ITEM.cake] = true,
		[R.ITEM.hammer] = true,
		[R.ITEM.banHammer] = true,
		[R.ITEM.treasureCorpse] = true,
	}
	for _, st in ipairs(R.STAGES) do
		for x = st.from.x, st.to.x do
			for y = st.from.y, st.to.y do
				local tile = Tile(Position(x, y, st.from.z))
				if tile then
					for _, c in ipairs(tile:getCreatures() or {}) do
						if c:isMonster() then
							c:remove()
						end
					end
					for _, it in ipairs(tile:getItems() or {}) do
						if loose[it:getId()] then
							it:remove()
						elseif it:getId() == R.ITEM.closedTrap then
							it:transform(R.ITEM.trap)
						end
					end
				end
			end
		end
	end
	for _, pos in ipairs(R.cellWalls()) do
		local tile = Tile(pos)
		if tile and not tile:getItemById(R.ITEM.magicWall) then
			Game.createItem(R.ITEM.magicWall, 1, pos)
		end
	end
end

-- ===== The Formal Dress addons (BR/EN; the items stay) =====
function R.useAddonItem(player, item)
	local addon = item:getId() == R.ITEM.brassButton and 1 or 2
	local look = player:getSex() == PLAYERSEX_FEMALE and R.OUTFIT.female or R.OUTFIT.male
	if not player:hasOutfit(look) then
		player:sendCancelMessage("You need the outfit for this part.") -- upstream's outfit-item line
		return true
	end
	if player:hasOutfit(look, addon) then
		player:sendCancelMessage("You already own this outfit part.") -- upstream's outfit-item line
		return true
	end
	player:addOutfitAddon(R.OUTFIT.female, addon)
	player:addOutfitAddon(R.OUTFIT.male, addon)
	player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
	player:say(addon == 1 and "You may wear the tailcoat now." or "You may wear the hat now.", TALKTYPE_MONSTER_SAY) -- EN
	if player:hasOutfit(look, 3) then
		player:addAchievement("Sharp Dressed") -- BR/EN
	end
	return true
end
