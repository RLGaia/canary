-- Gaia Family server: Opticording Sphere Quest (Quest Roadmap #35), part 2 (2026-12-09): the Otherworld below Dwarf
-- Bridge (the strange stone, the wrecked forge, the complete sphere), Krailos (the opticompass, the pick, the colour
-- puzzle, the Opticorder Analyser) and the Cosmic Chamber (Mysterious Device, the platform rooms for two, An Observer
-- Eye). Sources: TibiaWiki BR backup "Opticording Sphere Quest" (stages 2-3), TibiaWiki EN "Opticording Sphere
-- Quest/Spoiler", EN item pages. Rooms that our map lacks: tools/family/otbm/opticording_rooms.py. Lines and numbers
-- marked "ours" are not in the wikis. Part 1 and the switch: family_opticording.lua.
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

function O.playersIn(a, b)
	local list = {}
	for _, p in ipairs(Game.getPlayers()) do
		if inBox(p:getPosition(), a, b) then
			list[#list + 1] = p
		end
	end
	return list
end

O.ITEM.broken = 23573
O.ITEM.wreckOld = 21296 -- broken opticorder forge on our map
O.ITEM.wreck = 23571 -- wrecked opticorder forge (EN)
O.ITEM.riftHole = 23364
O.ITEM.riftJag = 23570
O.ITEM.riftFloor = 23111 -- the walkable rift ground around the hole on our map
O.STONE_AID = 48832 -- the strange stone (an additem event needs an item on the square: position additem events never fire in v3.6.1)
O.ITEM.strangeStone = 7493 -- a walkable "strange stone" (the Hot Spot stone 15822 blocks thrown items in our engine)
O.ITEM.field = 1949
O.ITEM.analyserK = 22678
O.ITEM.analyserKOn = 22679
O.ITEM.analyserC = 24924
O.ITEM.analyserCOn = 24925
O.ITEM.lightsphere = 24929
O.ITEM.litLightsphere = 24930
O.ITEM.wallH = 1546
O.ITEM.draftWall = 22738
O.ITEM.white = 409
O.COLOUR = { B = 37297, R = 37285, Y = 37294 } -- blue, red and yellow Tibia carpet floors (ours look)
O.ITEM.under = 24891 -- platform under water
O.ITEM.rising = 24888 -- platform rising from water
O.ITEM.sinking = 24889 -- platform rising into water ("sinking", EN)

O.P2 = {
	-- The Void (Kazordoon) and the Otherworld (Dwarf Bridge)
	voidFrom = P(32505, 32010, 8),
	voidTo = P(32550, 32040, 8),
	owFrom = P(32400, 32360, 10),
	owTo = P(32500, 32445, 11),
	voidOut = P(32522, 32020, 8), -- upstream's way back from the Otherworld
	stone = P(32450, 32429, 10), -- the rift hole on our map (EN: the stone at 32455,32426,10, the hole below at 32450,32429,11)
	wreck = P(32451, 32432, 11),
	chamberExit = P(32454, 32431, 11), -- ours
	chamberOut = P(32452, 32428, 10),
	-- Krailos
	krailosFrom = P(33560, 31590, 7),
	krailosTo = P(33790, 31750, 7),
	pick = P(33709, 31687, 7), -- BR/EN
	caveArrival = P(33709, 31688, 8),
	grid = P(33684, 31663, 8), -- top-left square of the 5x5 puzzle
	puzzleFrom = P(33683, 31662, 8),
	puzzleTo = P(33689, 31670, 8),
	draft = P(33690, 31665, 8),
	tunnel = P(33691, 31665, 8),
	beforeWall = P(33689, 31665, 8),
	analyserK = P(33700, 31670, 8),
	books = P(33699, 31673, 8), -- BR: Woe of the Planegazers
	-- Cosmic Chamber rooms (ours, floor 15)
	ante = P(33563, 31542, 15),
	anteFrom = P(33560, 31540, 15),
	anteTo = P(33566, 31544, 15),
	anteExit = P(33563, 31544, 15),
	hub = P(32815, 32897, 13), -- the Cosmic Chamber, north of the Mysterious Device's room
	device = P(32814, 32901, 13),
	waterFrom = P(33544, 31533, 15),
	waterTo = P(33559, 31542, 15),
	platFrom = P(33544, 31535, 15),
	platTo = P(33548, 31541, 15),
	emerald = P(33546, 31542, 15),
	lever = P(33546, 31533, 15),
	controlFrom = P(33574, 31534, 15),
	controlTo = P(33578, 31542, 15),
	controlAreaFrom = P(33567, 31534, 15),
	topaz = P(33576, 31542, 15),
	eyeFrom = P(33591, 31529, 15),
	eyeTo = P(33599, 31540, 15),
	eyeRoomFrom = P(33591, 31531, 15),
	eyeRoomTo = P(33599, 31540, 15),
	eye = P(33595, 31536, 15),
	eyeWall = P(33595, 31530, 15),
	eyeAnalyser = P(33595, 31528, 15),
	eyeExit = P(33591, 31531, 15),
	eyeLeft = P(33591, 31540, 15),
	eyeRight = P(33599, 31540, 15),
	safeRow = 31531, -- BR: the last row in the north is out of the eye's sight
}
local R = O.P2

O.VOID_KILLS = 10 -- BR/EN
O.COLLAPSE_TIME = 10 * 60 -- BR
O.PUZZLE_TIME = 5 * 60 -- BR ("em torno de 05 minutos")
O.ROOM_TIME = 5 * 60 -- BR/EN
O.READY_TIME = 60 -- ours: both say the password within a minute
O.WALL_HITS = 5 -- ours
O.EYE_DAMAGE = { 3000, 5000 } -- BR
O.STONE_ITEMS = { 23519, 23520, 23506, 23521, 23503, 23504, 23502, 23505 } -- BR: frozen lightning, plasmatic lightning,
-- plasma pearls, crystal bone, sparkion tail, sparkion legs, sparkion claw, sparkion stings
-- BR images 17/18 and EN (the Venore teaser frame): the 5x5 solution, rows north to south
O.SOLUTION = { "BYYBB", "YRRBY", "BRBRY", "BRRRB", "YRBYB" }
O.CYCLE = { [O.ITEM.white] = "B", [O.COLOUR.B] = "R", [O.COLOUR.R] = "Y", [O.COLOUR.Y] = "B" }

O.MSG.brokenSphere = "A broken opticording sphere lies just beneath the forge. Apart from a shattered shell, its mechanisms are in perfect condition." -- BR/EN
O.MSG.complete = "The Key mechanism from the broken device is still in perfect condition and completes your opticording sphere." -- BR/EN
O.MSG.puzzle = "Before you get a chance to react, you find yourself at the other side of a solid wall in the midst of a dark tunnel." -- EN
O.MSG.analyser = "The device fits. A lock clicks, the strange thing starts rumbling and then grinds to a halt faster than you can say 'magic'." -- BR/EN
O.MSG.fall = "You slip and fall right into shark infested waters but somehow you manage to escape their razor-sharp teeth. Lucky!" -- EN
O.MSG.device = "Cannot comprehend." -- EN
O.MSG.vortexClosed = "The vortex flickers but does not take you in. Slay %d creatures of this cave first (%d/%d)." -- ours
O.MSG.collapse = "The Otherworld collapses and casts you out." -- ours
O.MSG.needWeapon = "You need a melee weapon to break this wall." -- ours
O.MSG.wallCrumbles = "The fragile wall crumbles." -- ours
O.MSG.analyserUsed = "Your complete opticording sphere fits into the analyser. It starts to hum." -- ours
O.MSG.nerveCut = "A sphere appears on top of the analyser and the cord that feeds the eye is cut!" -- EN (wording ours)
O.MSG.timeUp = "Your time is up." -- ours
O.MSG.platforms = "The platforms start to rise and sink." -- ours
O.MSG.document = "You take a document from between the books." -- ours

O.TEXT.woe = "Woe of the Planegazers\n\nHere we sit and think. In the dark of today, the mist of our past. We conceil our goals, yes. Our motives never to be revealed. Our real names long forgotten, we hide more often than we show ourselves.\n\nOf course this does not apply to the initiates. Oh how I wish I could live that life again - or better, not to make that choice from the beginning. We all had a choice, yes. The scriptorum does not ask certain questions lightly. Yet, you want to know - strife... to know. We all did. All of us who wanted to know the truth - and don't they all.\n\nYou're not at all ready for this as an initiate, true. You could go all the way, ask them for a hint - beg them even. They know what happens to you if you're not prepared. The Scriptorum knows. I do, too.\n\nNow I am part of it. Trying to get to the bottom of it, unravelling secret after secret. Solving puzzles piece by piece. And then you see that you never wanted to. You can't apprehend or comprehend, you struggle. You want to scrape certain thoughts out of your head. There is no way. Not like that. It is not that simple. Then you cling on the idea to protect others from this truth, this twisted epiphany. It becomes your motto, your mantra. You suppress the thoughts, put all your energy in the veil, the Planegazers. Covering everything. Your every step and your very existence.\n\nYet our ranks grow, more and more become aware that there is something else, something behind certain things. I know that feeling. Like someone is watching, controlling you. An urge to find what's behind this or that, you see signs, omens - you just want to know. There is no way but to let certain individuals join - to channel their curiosity and to stay in control. To ultimately protect them as well.\n\n'Veil the truth' they say 'canvas your knowledge'. And do you know why, do you... want to know why? They are afraid! We all are! Anxiety is driving us, trying to take control and plunge us into madness.\n\nSo we conceiled ourselves. We 'became' wisdom the very same moment we became shadows. And for what! To hide it from others. From the world, everything.\n\nUndoubtedly you, who reads this is seeking knowledge as well. Wisdom. Enlightenment from old words and dusty tomes in dark corners. I see myself, reading this right now. If I could go back in time I would use this chance to tell my younger eager self just one simple truth:\n\nUncovering something is only one side of the coin, dealing with this knowledge can be a whole other dimension." -- BR backup "Woe of the Planegazers (Book)"
O.TEXT.stone = "This stone seems strangely fragile." -- EN
O.TEXT.wall = "You see a monument. This wall seems quite fragile." -- EN (the Mysterious Device's north wall)

-- ===== The Void and the Otherworld =====
function O.voidKills(player)
	return tonumber(O.kv(player):get("void-kills")) or 0
end

function O.onVoidKill(player)
	local n = O.voidKills(player)
	if n < O.VOID_KILLS then
		O.kv(player):set("void-kills", n + 1)
	end
end

local collapseStamp = {}

function O.collapse(cid, stamp)
	local player = O.player(cid)
	if not player or collapseStamp[cid] ~= stamp then
		return
	end
	collapseStamp[cid] = nil
	if inBox(player:getPosition(), R.owFrom, R.owTo) then
		player:teleportTo(R.voidOut)
		R.voidOut:sendMagicEffect(CONST_ME_TELEPORT)
		msg(player, O.MSG.collapse)
	end
end

-- called by upstream's heart_of_destruction/movements_teleport.lua for the vortex in The Void (action id 48063);
-- false keeps the player in The Void
function O.voidVortex(player)
	if not O.enabled() then
		return true
	end
	local n = O.voidKills(player)
	if n < O.VOID_KILLS then
		msg(player, string.format(O.MSG.vortexClosed, O.VOID_KILLS, n, O.VOID_KILLS))
		return false
	end
	local cid = player:getId()
	local stamp = os.time() .. ":" .. math.random(100000)
	collapseStamp[cid] = stamp
	addEvent(O.collapse, O.COLLAPSE_TIME * 1000, cid, stamp)
	return true
end

local function stoneTile()
	return Tile(R.stone)
end

function O.sealStone()
	local tile = stoneTile()
	if not tile then
		return false
	end
	if tile:getCreatureCount() > 0 then
		addEvent(O.sealStone, 10000)
		return false
	end
	local ground = tile:getGround()
	if ground and ground:getId() == O.ITEM.riftHole then
		ground:transform(O.ITEM.riftFloor)
	end
	local jag = tile:getItemById(O.ITEM.riftJag)
	if jag then
		jag:remove()
	end
	if not tile:getItemById(O.ITEM.strangeStone) then
		local stone = Game.createItem(O.ITEM.strangeStone, 1, R.stone)
		if stone then
			stone:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, O.TEXT.stone)
			stone:setActionId(O.STONE_AID)
		end
	end
	return true
end

-- an item thrown on the strange stone (MoveEvent additem on its square)
function O.stoneItem(item)
	if not table.contains(O.STONE_ITEMS, item:getId()) then
		return
	end
	local tile = stoneTile()
	local stone = tile and tile:getItemById(O.ITEM.strangeStone)
	if not stone then
		return
	end
	item:remove()
	stone:remove()
	local ground = tile:getGround()
	if ground then
		ground:transform(O.ITEM.riftHole)
	end
	Game.createItem(O.ITEM.riftJag, 1, R.stone)
	R.stone:sendMagicEffect(CONST_ME_GROUNDSHAKER)
	addEvent(O.sealStone, O.OPEN_TIME * 1000)
end

function O.useWreck(player)
	local q = O.get(player)
	if q ~= 8 then
		return false
	end
	if player:getItemCount(O.ITEM.broken) < 1 then
		local broken = player:addItem(O.ITEM.broken, 1)
		if broken then
			broken:decay()
		end
	end
	msg(player, O.MSG.brokenSphere)
	return true
end

function O.useBroken(player, item, target)
	if not target or not target.getId or not target.getTopParent then
		return false
	end
	local id = target:getId()
	if id ~= O.ITEM.aligned and id ~= O.ITEM.sphere then
		return false
	end
	local top = target:getTopParent()
	if not top or not top.isPlayer or not top:isPlayer() or top:getId() ~= player:getId() or O.get(player) ~= 8 then
		return false
	end
	target:transform(O.ITEM.complete)
	item:remove()
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	msg(player, O.MSG.complete)
	O.set(player, 9)
	return true
end

-- ===== Krailos =====
local DIRS = {
	[DIRECTION_NORTH] = "north",
	[DIRECTION_SOUTH] = "south",
	[DIRECTION_EAST] = "east",
	[DIRECTION_WEST] = "west",
	[DIRECTION_NORTHEAST] = "north-east",
	[DIRECTION_NORTHWEST] = "north-west",
	[DIRECTION_SOUTHEAST] = "south-east",
	[DIRECTION_SOUTHWEST] = "south-west",
}

local function direction(from, to)
	local dx, dy = to.x - from.x, to.y - from.y
	local ax, ay = math.abs(dx), math.abs(dy)
	if ay * 2.414 < ax then
		return dx > 0 and DIRECTION_EAST or DIRECTION_WEST
	elseif ax * 2.414 < ay then
		return dy > 0 and DIRECTION_SOUTH or DIRECTION_NORTH
	elseif dx > 0 then
		return dy > 0 and DIRECTION_SOUTHEAST or DIRECTION_NORTHEAST
	end
	return dy > 0 and DIRECTION_SOUTHWEST or DIRECTION_NORTHWEST
end

function O.useCompass(player, item)
	local pos = player:getPosition()
	if O.get(player) >= 9 and inBox(pos, R.krailosFrom, R.krailosTo) then
		if pos:getDistance(R.pick) <= 1 then
			msg(player, "The needle points straight down.") -- ours
		else
			msg(player, "The needle points to the " .. DIRS[direction(pos, R.pick)] .. ".") -- ours (BR/EN: it gives the direction)
		end
		return true
	end
	msg(player, O.MSG.compass)
	return true
end

-- FAMILY hook in data-otservbr-global/scripts/lib/register_actions.lua (onUsePick)
function O.onPick(player, target, toPosition)
	if not O.enabled() or toPosition ~= R.pick or O.get(player) < 9 then
		return false
	end
	toPosition:sendMagicEffect(CONST_ME_POFF)
	player:teleportTo(R.caveArrival)
	R.caveArrival:sendMagicEffect(CONST_ME_POFF)
	return true
end

local puzzleStamp = 0

function O.resetPuzzle()
	puzzleStamp = 0
	for dy = 0, 4 do
		for dx = 0, 4 do
			local tile = Tile(P(R.grid.x + dx, R.grid.y + dy, R.grid.z))
			local ground = tile and tile:getGround()
			if ground and ground:getId() ~= O.ITEM.white then
				ground:transform(O.ITEM.white)
			end
		end
	end
end

local function puzzleSolved()
	for dy = 0, 4 do
		local row = O.SOLUTION[dy + 1]
		for dx = 0, 4 do
			local tile = Tile(P(R.grid.x + dx, R.grid.y + dy, R.grid.z))
			local ground = tile and tile:getGround()
			if not ground or ground:getId() ~= O.COLOUR[row:sub(dx + 1, dx + 1)] then
				return false
			end
		end
	end
	return true
end

function O.stepColour(player, position)
	local tile = Tile(position)
	local ground = tile and tile:getGround()
	if not ground then
		return
	end
	if puzzleStamp == 0 then
		puzzleStamp = os.time()
		local stamp = puzzleStamp
		addEvent(function()
			if puzzleStamp == stamp then
				O.resetPuzzle()
			end
		end, O.PUZZLE_TIME * 1000)
	end
	local nextColour = O.CYCLE[ground:getId()]
	if nextColour then
		ground:transform(O.COLOUR[nextColour])
	end
	if puzzleSolved() then
		for _, p in ipairs(O.playersIn(R.puzzleFrom, R.puzzleTo)) do
			O.kv(p):set("krailos", 1)
			p:teleportTo(R.tunnel)
			msg(p, O.MSG.puzzle)
		end
		R.tunnel:sendMagicEffect(CONST_ME_TELEPORT)
		O.resetPuzzle()
	end
end

function O.useDraft(player)
	if player:getPosition().x > R.draft.x then
		player:teleportTo(R.beforeWall) -- EN: use it to get out of the Krailos Forge
	elseif (tonumber(O.kv(player):get("krailos")) or 0) == 1 then
		player:teleportTo(R.tunnel) -- EN: no need to solve the puzzle again
	else
		return false
	end
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end

function O.useAnalyserK(player, item)
	local q = O.get(player)
	if q < 9 or player:getItemCount(O.ITEM.complete) < 1 then
		return false
	end
	msg(player, O.MSG.analyser)
	if item:getId() == O.ITEM.analyserK then
		item:transform(O.ITEM.analyserKOn)
		local pos = item:getPosition()
		addEvent(function()
			local t = Tile(pos)
			local on = t and t:getItemById(O.ITEM.analyserKOn)
			if on then
				on:transform(O.ITEM.analyserK)
			end
		end, 10000) -- ours: it grinds to a halt
	end
	if q == 9 then
		O.set(player, 10)
	end
	return true
end

function O.useBooks(player, item)
	if (tonumber(O.kv(player):get("woe")) or 0) == 1 then
		player:showTextDialog(item:getId(), O.TEXT.woe)
		return true
	end
	local doc = player:addItem(O.ITEM.document, 1)
	if doc then
		doc:setAttribute(ITEM_ATTRIBUTE_TEXT, O.TEXT.woe)
		O.kv(player):set("woe", 1)
		msg(player, O.MSG.document)
	end
	return true
end

-- ===== Cosmic Chamber: the Mysterious Device =====
local ready = {} -- player id -> os.time() of the password

function O.deviceSay(npc, player, message)
	if player:getPosition():getDistance(npc:getPosition()) > 3 or player:getPosition().z ~= npc:getPosition().z then
		return
	end
	local word = message:upper():gsub("%s", "")
	if word ~= "PLNSTRDR" or O.get(player) < 10 then
		npc:say(O.MSG.device, TALKTYPE_SAY)
		return
	end
	local now = os.time()
	local cid = player:getId()
	ready[cid] = now
	player:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
	for other, at in pairs(ready) do
		local p = O.player(other)
		if other ~= cid and p and now - at <= O.READY_TIME and p:getPosition():getDistance(npc:getPosition()) <= 3 and p:getPosition().z == npc:getPosition().z then
			ready[other], ready[cid] = nil, nil
			O.enterAnte(p, player)
			return
		end
	end
end

-- the antechamber: both players, as the wikis say (exactly two)
function O.enterAnte(a, b)
	for i, p in ipairs({ a, b }) do
		local dest = P(R.ante.x + (i == 1 and -1 or 1), R.ante.y, R.ante.z)
		p:teleportTo(dest)
		dest:sendMagicEffect(CONST_ME_ENERGYAREA)
	end
end

-- ===== The platform rooms =====
local S = { armed = false } -- walker, controller (player ids), stamp, offsets
O.PLATFORMS = S

local function platformState(x, y)
	if S.force then
		return S.force -- self-test only
	end
	if not S.armed then
		return "under"
	end
	local t = (os.time() + (S.offsets[x * 100 + y] or 0)) % 11 -- ours: 3 s under water, 4 s rising, 4 s sinking
	if t < 3 then
		return "under"
	elseif t < 7 then
		return "rising"
	end
	return "sinking"
end

local STATE_ITEM = { under = O.ITEM.under, rising = O.ITEM.rising, sinking = O.ITEM.sinking }

local function setPlatforms()
	for x = R.platFrom.x, R.platTo.x do
		for y = R.platFrom.y, R.platTo.y do
			local tile = Tile(P(x, y, R.platFrom.z))
			if tile then
				local want = STATE_ITEM[platformState(x, y)]
				for _, id in pairs(STATE_ITEM) do
					local it = tile:getItemById(id)
					if it and id ~= want then
						it:transform(want)
					end
				end
				if not (tile:getItemById(O.ITEM.under) or tile:getItemById(O.ITEM.rising) or tile:getItemById(O.ITEM.sinking)) then
					Game.createItem(want, 1, P(x, y, R.platFrom.z))
				end
			end
		end
	end
end

function O.disarm()
	S.armed = false
	S.walker, S.controller, S.stamp = nil, nil, nil
	setPlatforms()
end

local function inPlatforms(pos)
	return inBox(pos, R.platFrom, R.platTo)
end

function O.fall(walker)
	msg(walker, O.MSG.fall)
	walker:getPosition():sendMagicEffect(CONST_ME_WATERSPLASH)
	walker:teleportTo(R.ante)
	R.ante:sendMagicEffect(CONST_ME_TELEPORT)
	O.disarm()
end

local function tick(stamp)
	if not S.armed or S.stamp ~= stamp then
		return
	end
	setPlatforms()
	local walker = S.walker and O.player(S.walker)
	if not walker or not inBox(walker:getPosition(), R.waterFrom, R.waterTo) then
		O.disarm()
		return
	end
	local wp = walker:getPosition()
	if inPlatforms(wp) and platformState(wp.x, wp.y) == "under" then
		O.fall(walker)
		return
	end
	addEvent(tick, 1000, stamp)
end

local function timeUp(stamp)
	if S.stamp ~= stamp then
		return
	end
	for _, p in ipairs(O.playersIn(R.waterFrom, R.waterTo)) do
		p:teleportTo(R.ante)
		msg(p, O.MSG.timeUp)
	end
	for _, p in ipairs(O.playersIn(R.controlAreaFrom, R.controlTo)) do
		p:teleportTo(R.ante)
		msg(p, O.MSG.timeUp)
	end
	O.disarm()
end

local function tryArm()
	local walker = S.walker and O.player(S.walker)
	local controller = S.controller and O.player(S.controller)
	if S.armed or not walker or not controller or walker == controller then
		return
	end
	if walker:getPosition() ~= R.emerald or controller:getPosition() ~= R.topaz then
		return
	end
	S.armed = true
	S.stamp = os.time() .. ":" .. math.random(100000)
	S.offsets = {}
	for x = R.platFrom.x, R.platTo.x do
		for y = R.platFrom.y, R.platTo.y do
			S.offsets[x * 100 + y] = math.random(0, 10)
		end
	end
	setPlatforms()
	msg(walker, O.MSG.platforms)
	msg(controller, O.MSG.platforms)
	addEvent(tick, 1000, S.stamp)
	addEvent(timeUp, O.ROOM_TIME * 1000, S.stamp)
end

function O.stepEmerald(player)
	if S.armed then
		return
	end
	S.walker = player:getId()
	tryArm()
end

function O.stepTopaz(player)
	if S.armed then
		return
	end
	S.controller = player:getId()
	tryArm()
end

-- the controller's steps on the ornamented floor move the walker the same way (EN)
function O.stepControl(player, position, fromPosition)
	if not S.armed or player:getId() ~= S.controller or not inBox(fromPosition, R.controlFrom, R.controlTo) then
		return
	end
	local walker = O.player(S.walker)
	if not walker then
		O.disarm()
		return
	end
	local wp = walker:getPosition()
	local target = P(wp.x + position.x - fromPosition.x, wp.y + position.y - fromPosition.y, wp.z)
	if inPlatforms(target) then
		if platformState(target.x, target.y) == "under" then
			walker:teleportTo(target)
			O.fall(walker)
			return
		end
	elseif not (inBox(target, P(R.platFrom.x, R.lever.y + 1, R.platFrom.z), P(R.platTo.x, R.lever.y + 1, R.platFrom.z)) or inBox(target, P(R.platFrom.x, R.emerald.y, R.platFrom.z), P(R.platTo.x, R.emerald.y, R.platFrom.z))) then
		return -- a wall: the walker stays
	end
	walker:teleportTo(target)
end

-- ===== An Observer Eye =====
O.EYE = nil -- the current fight

local function eyeCreature()
	return O.EYE and O.EYE.eye and Creature(O.EYE.eye)
end

local function eyePlayers()
	return O.playersIn(R.eyeFrom, R.eyeTo)
end

function O.useLever(player)
	if not S.armed or player:getId() ~= S.walker then
		return false
	end
	local controller = O.player(S.controller)
	if not controller or not inBox(controller:getPosition(), R.controlAreaFrom, R.controlTo) then
		return false
	end
	O.disarm()
	O.startEye(player, controller)
	return true
end

function O.startEye(walker, controller)
	local old = eyeCreature()
	if old then
		old:remove()
	end
	for _, c in ipairs(Game.getSpectators(R.eye, false, false, 6, 6, 6, 6)) do
		if c:isMonster() and c:getName():lower():find("observer eye") then
			c:remove()
		end
	end
	local tile = Tile(R.eyeWall)
	if tile and not tile:getItemById(O.ITEM.wallH) then
		local wall = Game.createItem(O.ITEM.wallH, 1, R.eyeWall)
		if wall then
			wall:setActionId(O.OBJECT_AID)
		end
	end
	local at = Tile(R.eyeAnalyser)
	local on = at and at:getItemById(O.ITEM.analyserCOn)
	if on then
		on:transform(O.ITEM.analyserC)
	end
	local eye = Game.createMonster("An Observer Eye", R.eye, false, true)
	if eye then
		eye:registerEvent("FamilyOpticordingEye")
		eye:registerEvent("FamilyOpticordingEyeDeath")
	end
	local stamp = os.time() .. ":" .. math.random(100000)
	O.EYE = { eye = eye and eye:getId(), cut = false, used = {}, hits = 0, stamp = stamp, players = { walker:getId(), controller:getId() } }
	-- BR: the two change sides
	walker:teleportTo(R.eyeRight)
	controller:teleportTo(R.eyeLeft)
	R.eyeRight:sendMagicEffect(CONST_ME_TELEPORT)
	R.eyeLeft:sendMagicEffect(CONST_ME_TELEPORT)
	addEvent(function()
		if not O.EYE or O.EYE.stamp ~= stamp then
			return
		end
		for _, p in ipairs(eyePlayers()) do
			p:teleportTo(R.ante)
			msg(p, O.MSG.timeUp)
		end
		local e = eyeCreature()
		if e then
			e:remove()
		end
		O.EYE = nil
	end, O.ROOM_TIME * 1000)
end

-- BR: moving in the eye's sight while it is linked to the analyser makes it blast the whole room
function O.stepEyeRoom(player, position, fromPosition)
	if not O.EYE or O.EYE.cut or not inBox(fromPosition, R.eyeFrom, R.eyeTo) then
		return
	end
	local eye = eyeCreature()
	if not eye or position.y <= R.safeRow then
		return
	end
	if not eye:getPosition():isSightClear(position, true) then
		return
	end
	for _, p in ipairs(eyePlayers()) do
		pcall(doTargetCombatHealth, eye:getId(), p, COMBAT_ENERGYDAMAGE, -O.EYE_DAMAGE[1], -O.EYE_DAMAGE[2], CONST_ME_ENERGYHIT)
	end
	eye:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
end

local MELEE = { [WEAPON_SWORD] = true, [WEAPON_CLUB] = true, [WEAPON_AXE] = true }

local function hasMelee(player)
	for _, slot in ipairs({ CONST_SLOT_LEFT, CONST_SLOT_RIGHT }) do
		local it = player:getSlotItem(slot)
		if it and MELEE[ItemType(it:getId()):getWeaponType()] then
			return true
		end
	end
	return false
end

function O.useEyeWall(player, item)
	if not O.EYE then
		return false
	end
	if not hasMelee(player) then
		msg(player, O.MSG.needWeapon)
		return true
	end
	O.EYE.hits = O.EYE.hits + 1
	R.eyeWall:sendMagicEffect(CONST_ME_HITAREA)
	if O.EYE.hits >= O.WALL_HITS then
		item:remove()
		msg(player, O.MSG.wallCrumbles)
	end
	return true
end

function O.useEyeAnalyser(player, item)
	if not O.EYE or O.EYE.cut or player:getItemCount(O.ITEM.complete) < 1 then
		return false
	end
	local cid = player:getId()
	if not table.contains(O.EYE.players, cid) then
		return false
	end
	O.EYE.used[cid] = true
	msg(player, O.MSG.analyserUsed)
	for _, id in ipairs(O.EYE.players) do
		if not O.EYE.used[id] then
			return true
		end
	end
	O.EYE.cut = true
	item:transform(O.ITEM.analyserCOn)
	R.eyeAnalyser:sendMagicEffect(CONST_ME_ENERGYAREA)
	for _, p in ipairs(eyePlayers()) do
		msg(p, O.MSG.nerveCut)
	end
	return true
end

function O.eyeHealth(creature, primaryDamage, secondaryDamage)
	if O.EYE and not O.EYE.cut and creature:getId() == O.EYE.eye then
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE) -- linked: it heals at once (BR)
		return 0, 0
	end
	return primaryDamage, secondaryDamage
end

function O.eyeDeath(creature)
	if not O.EYE or creature:getId() ~= O.EYE.eye then
		return
	end
	for _, p in ipairs(eyePlayers()) do
		O.kv(p):set("eye", 1)
	end
	O.EYE.eye = nil
end

function O.useLightsphere(player, item)
	item:transform(O.ITEM.litLightsphere) -- BR
	return true
end

-- ===== Objects and ways out =====
function O.useObject2(player, item, pos, target, toPosition)
	if pos == R.wreck then
		return O.useWreck(player)
	elseif pos == R.draft then
		return O.useDraft(player)
	elseif pos == R.analyserK then
		return O.useAnalyserK(player, item)
	elseif pos == R.books then
		return O.useBooks(player, item)
	elseif pos == R.lever then
		return O.useLever(player)
	elseif pos == R.eyeWall then
		return O.useEyeWall(player, item)
	elseif pos == R.eyeAnalyser then
		return O.useEyeAnalyser(player, item)
	end
	return false
end

local WAYS_OUT = {
	{ R.anteExit, R.hub },
	{ R.eyeExit, R.ante },
	{ R.chamberExit, R.chamberOut },
}

function O.wayOut(player, position, fromPosition)
	for _, w in ipairs(WAYS_OUT) do
		if position == w[1] then
			player:teleportTo(w[2])
			w[2]:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	return true
end

-- ===== Startup =====
function O.startup2()
	O.sealStone()
	local wt = Tile(R.wreck)
	local wreck = wt and (wt:getItemById(O.ITEM.wreckOld) or wt:getItemById(O.ITEM.wreck))
	if wreck then
		if wreck:getId() ~= O.ITEM.wreck then
			wreck:transform(O.ITEM.wreck)
			wreck = wt:getItemById(O.ITEM.wreck)
		end
		if wreck then
			wreck:setActionId(O.OBJECT_AID)
		end
	end
	if not Tile(R.chamberExit):getItemById(O.ITEM.field) then
		local f = Game.createItem(O.ITEM.field, 1, R.chamberExit)
		if f then
			f:setActionId(O.EXIT_AID)
		end
	end
	for _, pos in ipairs({ P(32812, 32900, 13), P(32819, 32900, 13) }) do
		local t = Tile(pos)
		local wall = t and t:getItemById(24192)
		if wall then
			wall:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, O.TEXT.wall)
		end
	end
	local bt = Tile(R.books)
	local books = bt and bt:getItemById(O.ITEM.book)
	if books then
		books:setAttribute(ITEM_ATTRIBUTE_TEXT, O.TEXT.woe)
	end
	O.resetPuzzle()
	O.disarm()
	for _, name in ipairs({ "Instable Breach Brood", "Instable Sparkion" }) do
		local mType = MonsterType(name)
		if mType then
			mType:registerEvent("FamilyOpticordingVoid")
		end
	end
	logger.info("[Family] Opticording Sphere part 2: stone {}, wreck {}", Tile(R.stone) and Tile(R.stone):getItemById(O.ITEM.strangeStone) and "set" or "missing", wreck and "set" or "missing")
end
