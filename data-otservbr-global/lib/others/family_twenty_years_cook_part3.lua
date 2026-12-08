-- Gaia Family server: 20 Years a Cook Quest, part 3 (2026-12-08): Bullwreck (the Bulltaur Lair and its Teleport
-- Controller) and The Serpentine Heist (the Secretive Rascoohan, the Ley Triangulator, the Draccoon's raid on the
-- treasure vault). Extends FamilyCook (family_twenty_years_cook.lua and _part2.lua). Rodrigo (2026-12-08): own rooms
-- where the map lacks them, family numbers.
--
-- Our map has the whole Bulltaur Lair (floors 8-11 under the Plains of Havoc, with the Rookgaard copy and the
-- Teleport Controller 44719/44720 at 32923-32924,32314,11) and its two trashcans, but no creatures in it (now 24
-- bulltaur spawns in otservbr-monster.xml). The Ankrahmun trashcan (BR 33140,32875,7) is missing (placed at startup);
-- the lever room and the vault are ours (twenty_years_cook_rooms.py, floor 15 at 33451-33476,31494-31518).
--
-- Sources: TibiaWiki BR backup "20 Years a Cook Quest" (the lair route, the controller, every NPC and Draccoon line,
-- the three spots, five minutes), "Ley Triangulator" (gone after 5 minutes), "Ominous Little Mound"; TibiaWiki EN
-- spoiler (the lair trashcan, the Rascoohan's square, the spots, the Ankrahmun trashcan, "stay in the room until your
-- questlog is updated").
--
--   * Bullwreck: the trashcan in the cave below the cemetery near the Necromant House (32799,32365,8) leads into the
--     lair (from Questline 16, and for good after it); the lair's trashcan back. Use the Teleport Controller in the
--     Rookgaard copy's temple (floor 11).
--   * The Serpentine Heist: the Secretive Rascoohan (north of Ankrahmun): hi, help, yes -> a Ley Triangulator. Use it
--     within 3 squares (ours) of the three spots (BR: near Tonar, the arena, the west of the city) within five minutes
--     (BR); then the trashcan south of the Serpentine Tower -> the lever room; the lever for everyone on the five lane
--     squares -> the vault, where the Draccoon arrives, says his three lines and leaves ominous little mounds (BR).
local C = FamilyCook
local P = function(x, y, z)
	return Position(x, y, z)
end

C.TRASH.cemetery = P(32799, 32365, 8)
C.TRASH.cemeteryArrival = P(32799, 32366, 8)
C.TRASH.lair2 = P(32875, 32376, 8)
C.TRASH.lairArrival2 = P(32874, 32375, 8)
C.TRASH.ankrahmun = P(33140, 32875, 7)
C.TRASH.ankrahmunArrival = P(33140, 32876, 7)

C.ITEM.triangulator = 44677
C.ITEM.controller = { 44719, 44720 }
C.ITEM.mound = 19211 -- "Ominous mound", named "ominous little mound" (BR) when it appears

C.P3 = {
	controller = { P(32923, 32314, 11), P(32924, 32314, 11) },
	spots = { P(33187, 32880, 7), P(33155, 32821, 7), P(33073, 32823, 7) }, -- BR (near Tonar, the arena, the west)
	spotRange = 3,
	leverRoom = { from = P(33453, 31496, 15), to = P(33461, 31501, 15) },
	leverArrival = P(33457, 31501, 15),
	lever = P(33453, 31499, 15),
	lanes = { P(33454, 31499, 15), P(33455, 31499, 15), P(33456, 31499, 15), P(33457, 31499, 15), P(33458, 31499, 15) },
	vault = { from = P(33453, 31504, 15), to = P(33470, 31516, 15) },
	vaultArrival = P(33461, 31515, 15),
	draccoon = P(33461, 31509, 15),
	exits = {
		{ P(33461, 31496, 15), P(33140, 32876, 7) },
		{ P(33470, 31516, 15), P(33140, 32876, 7) },
	},
}
local R3 = C.P3
C.N.deviceTime = 5 * 60 -- BR

local function inBox(pos, box)
	return pos.x >= box.from.x and pos.x <= box.to.x and pos.y >= box.from.y and pos.y <= box.to.y and pos.z == box.from.z
end

local function near(a, b, range)
	return a.z == b.z and math.abs(a.x - b.x) <= range and math.abs(a.y - b.y) <= range
end

local msg = C.msg
local teleport = C.teleport

-- ===== Trashcans =====
local trash2 = C.trashDest2
function C.trashDest2(position, q)
	if position == C.TRASH.cemetery then
		return q >= 16 and C.TRASH.lairArrival2 or false
	elseif position == C.TRASH.lair2 then
		return C.TRASH.cemeteryArrival
	elseif position == C.TRASH.ankrahmun then
		return q >= 19 and R3.leverArrival or false
	end
	return trash2(position, q)
end

-- ===== Bullwreck =====
function C.useController(player)
	if C.get(player) == 16 then
		C.set(player, 17)
		player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
		msg(player, "You enter the new calibration matrix. The bulltaurs' invasion force will end up in a bonelord necropolis instead of Rookgaard!") -- ours
		return true
	end
	msg(player, "A gnomish teleport controller, humming quietly.") -- ours
	return true
end

-- ===== The Serpentine Heist =====
function C.rascoohanSay(player, message, topic)
	if topic == 1 then
		if MsgContains(message, "yes") then
			if C.get(player) < 18 then
				return { "The Draccoon has not sent you yet, has he? Come back when he has." }, nil -- ours
			end
			C.giveTriangulator(player)
			return { "And here it is! Remember, you have to find all three spots in one try and have only five minutes!" }, nil -- BR
		end
		return { "Well, come back when you are ready." }, nil -- ours
	end
	if MsgContains(message, "help") then
		return {
			"I got some triangulation devices for you to target the Draccoon's teleport gate, right into the serpentine tower's vault. ...",
			"The device I'll hand you is rather fragile though and only last a few minutes, so you will have to hurry! Are you ready? Yes or no?",
		}, 1 -- BR
	end
	return nil, topic
end

function C.giveTriangulator(player)
	if player:getItemCount(C.ITEM.triangulator) < 1 then
		player:addItem(C.ITEM.triangulator, 1)
	end
	local kv = C.kv(player)
	kv:set("device-until", os.time() + C.N.deviceTime)
	kv:set("spots", 0)
end

function C.useTriangulator(player, item)
	local kv = C.kv(player)
	local untilTime = tonumber(kv:get("device-until")) or 0
	if os.time() > untilTime then
		if item and item.remove then
			item:remove(1)
		end
		msg(player, "The fragile device crumbles to dust. Ask the Secretive Rascoohan for a new one.") -- ours (BR: it is gone after 5 minutes)
		return true
	end
	if C.get(player) ~= 18 then
		msg(player, "The device hums, but you have no use for it right now.") -- ours
		return true
	end
	local mask = tonumber(kv:get("spots")) or 0
	local pos = player:getPosition()
	for i, spot in ipairs(R3.spots) do
		if near(pos, spot, R3.spotRange) then
			local bit = 2 ^ (i - 1)
			if math.floor(mask / bit) % 2 == 1 then
				msg(player, "You already took a reading here.") -- ours
				return true
			end
			mask = mask + bit
			kv:set("spots", mask)
			pos:sendMagicEffect(CONST_ME_ENERGYAREA)
			if mask == 7 then
				C.set(player, 19)
				if item and item.remove then
					item:remove(1)
				end
				msg(player, "All three readings are taken: the Draccoon's teleport gate is set. Join him secretly in the treasure chamber! The trash can south of the Serpentine Tower...") -- ours
			else
				msg(player, "The device takes a reading.") -- ours
			end
			return true
		end
	end
	msg(player, "The device finds nothing here.") -- ours
	return true
end

function C.useVaultLever(player, item)
	if item and item.transform then
		item:transform(item:getId() == C.ITEM.startLever and C.ITEM.startLever + 1 or C.ITEM.startLever)
	end
	local list = C.gather(player, 19, "vault-next", nil, R3.lanes)
	if not list then
		return true
	end
	C.startVault(list)
	return true
end

C.VAULT_LINES = { "Feel the wrath of the Draccoon!", "Take this, treacherous Ankrahmun!", "And this!" } -- BR

function C.startVault(list, options)
	local t = C.startTask("vault", list, "vault-next", options)
	t.mons = {}
	t.step = 0
	t.next = t.n + 3
	for _, e in ipairs(C.taskPlayers(t)) do
		teleport(e.player, R3.vaultArrival)
	end
	return t
end

function C.vaultTick(t)
	if t.done or t.n < t.next then
		return
	end
	t.step = t.step + 1
	t.next = t.n + 4
	local d = C.creature(t.draccoon)
	if t.step == 1 then
		R3.draccoon:sendMagicEffect(CONST_ME_TELEPORT)
		d = Game.createMonster("The Draccoon (Machine)", R3.draccoon, false, true)
		t.draccoon = d and d:getId()
		t.mons[#t.mons + 1] = t.draccoon
		return
	end
	local line = C.VAULT_LINES[t.step - 1]
	if d and line then
		d:say(line, TALKTYPE_MONSTER_YELL)
		for _ = 1, 2 do
			local pos = C.freeSquare(R3.vault)
			if pos then
				local mound = Game.createItem(C.ITEM.mound, 1, pos)
				if mound then
					mound:setActionId(IMMOVABLE_ACTION_ID)
					mound:setName("ominous little mound")
				end
			end
		end
	end
	if t.step > #C.VAULT_LINES then
		t.done = true
		for _, e in ipairs(C.taskPlayers(t)) do
			if C.get(e.player) == 19 then
				C.set(e.player, 20)
			end
			msg(e.player, "The Draccoon has had his revenge on the treasure chamber. Leave and meet him in his lair.") -- ours
		end
	end
end

-- The vault's mounds and the Draccoon go when the task ends.
local endTask = C.endTask
function C.endTask(t)
	t = t or C.task
	if t and t.kind == "vault" then
		for x = R3.vault.from.x, R3.vault.to.x do
			for y = R3.vault.from.y, R3.vault.to.y do
				local tile = Tile(Position(x, y, R3.vault.from.z))
				local mound = tile and tile:getItemById(C.ITEM.mound)
				if mound then
					mound:remove()
				end
			end
		end
	end
	return endTask(t)
end

C.KINDS.vault = {
	inside = function(pos)
		return inBox(pos, R3.vault)
	end,
	out = P(33140, 32876, 7),
	tick = function(t)
		C.vaultTick(t)
	end,
}

-- ===== Ways out of the part 3 rooms (action id 48828) =====
local wayOut2 = C.wayOut
function C.wayOut(player, position, fromPosition)
	for _, e in ipairs(R3.exits) do
		if position == e[1] then
			if C.task and C.task.players[player:getId()] then
				C.task.players[player:getId()] = nil
				C.removeIcon(player)
			end
			teleport(player, e[2])
			return true
		end
	end
	return wayOut2(player, position, fromPosition)
end

-- ===== The Draccoon, missions 7-8 (BR) =====
C.DRACCOON.serpentine = {
	"Well done my friend! While my informants try to acquire more knowledge about Nimmersatt's plans we have some time to repay old debts! ...",
	"They lured me into Nimmsersatt's trap by luring me in with the treasures of the serpentine tower in Ankrahmun. These death priests sold me for some artefacts that Nimmersatt granted them! ...",
	"And you and I will make them suffer for that! As the Fryclops' machine has proven too unreliable I'll be using some gnomish technology to teleport myself right into their treasure chamber of the serpentine tower! ...",
	"All you have to do is, to find the right coordinates for me to teleport to. Therefore you will use a gnomish device to find the right spots in Ankrahmun for a triangulation! ...",
	"The devices will be provided for you by one of our friends in the north of the city. First triangulate my teleport coordinates, the gnomish teleporter I'll be using will synchronize with your coordinates immediately. ...",
	"After you are done, SECRETLY join me in the treasure Chamber, you are smart and figure out how <winks>!",
}
C.DRACCOON.titano = {
	"Now it's time for the final blow to Nimmersatt! My informants learned, that he has a hidden base where he is conducting breeding experiments with dragons. ...",
	"He is trying to create the ultimate dragon. And his meanest creation is just ready to be unleashed on the world! It is called the Titano Dragon and supposed to be bigger than a ship! ...",
	"Right now he just left his lair, almost ready to make flight and bring doom and destruction to the civilised world, and who knows, perhaps even to places like Thais! ...",
	"You will stop that beast, though! I arranged for you to get a ship, so you can face the titanic Titano Dragon, the biggest dragon that has roamed the world since the dragons of old. ...",
	"Bigger even than Nimmersatt himself! Go in the name of the Draccoon and bring that beast down! Travel to Meriana and look for Rascalio.",
}

local mission2 = C.draccoonMission2
function C.draccoonMission2(player, q)
	local D = C.DRACCOON
	if q == 16 then
		return { "Reprogram the bulltaurs' machine! Their lair is below the cemetery near the necromant house, look for our trash can." } -- ours
	elseif q == 17 then
		C.set(player, 18)
		return D.serpentine
	elseif q == 18 then
		return { "Our friend in the north of Ankrahmun has the triangulation devices for you." } -- ours
	elseif q == 19 then
		return { "SECRETLY join me in the treasure chamber! The trash can south of the serpentine tower, you know." } -- ours
	elseif q == 20 then
		C.set(player, 21)
		return D.titano
	elseif q >= 21 then
		return { "Travel to Meriana and look for Rascalio!" } -- ours (part 4 is not built yet)
	end
	return mission2(player, q)
end

local describe2 = C.describe
function C.describe(player)
	local q = C.get(player)
	local texts = {
		[16] = "Stop the bulltaurs' invasion of Rookgaard: their lair is below the cemetery near the necromant house. Use the Teleport Controller in the temple of their Rookgaard copy.",
		[17] = "You reprogrammed the bulltaurs' teleport controller. Report to the Draccoon.",
		[18] = "Get a Ley Triangulator from the Secretive Rascoohan north of Ankrahmun and use it at three spots of the city within five minutes: near Tonar, in the arena and in the west of the city.",
		[19] = "The Draccoon's gate is set. Join him secretly in the treasure chamber: the trash can south of the Serpentine Tower.",
		[20] = "The Draccoon had his revenge on Ankrahmun's treasure chamber. Report to him.",
		[21] = "Travel to Meriana and look for Rascalio to face the Titano Dragon.",
	}
	if q >= 16 then
		return texts[math.min(q, 21)]
	end
	return describe2(player)
end

-- Objects with action id 48829 in the part 3 rooms (called from the part 2 script).
function C.useObject3(player, item, pos)
	if pos == R3.lever then
		return C.useVaultLever(player, item)
	end
	return false
end

function C.startup3()
	local tile = Tile(C.TRASH.ankrahmun)
	if tile and not tile:getItemById(C.ITEM.trashcan) then
		Game.createItem(C.ITEM.trashcan, 1, C.TRASH.ankrahmun)
	end
end
