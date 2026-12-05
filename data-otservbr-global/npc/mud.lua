-- Gaia Family server: MUD (25 Years of Tibia), 2026-12-05. Ours: upstream had no such NPC. In his black room behind
-- the blue fire of old Thais (our room: tools/family/otbm/twenty_five_rooms.py; EN 33461,31022,15 is empty on our map).
-- Invisible, as on TibiaWiki EN's picture (only his name shows). Lines: TibiaWiki BR transcript; the rest of the talk
-- (the album check, the time limit) in lib/others/family_twenty_five_retro.lua.
local internalNpcName = "MUD"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 0,
	lookTypeEx = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

local function greetCallback(npc, creature)
	npcHandler:setMessage(MESSAGE_GREET, "You arrived in Tibia! The Multi-User Dungeon (c) 1997 CipSoft GmbH ...") -- BR
	npcHandler:setTopic(creature:getId(), 0)
	local npcId, playerId = npc:getId(), creature:getId()
	addEvent(function()
		local n, p = Npc(npcId), Player(playerId)
		if n and p then
			npcHandler:say("Everything around you emits a cozy and warm feeling. Silence and a great calm clutches this place. The lights are out. There is not much to see here. You are in a room with MUD.", n, p) -- BR
		end
	end, 1500)
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if FamilyTwentyFive and FamilyTwentyFive.mudSay then
		return FamilyTwentyFive.mudSay(npc, player, message, npcHandler)
	end
	return false
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_FAREWELL, "...") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "...") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
