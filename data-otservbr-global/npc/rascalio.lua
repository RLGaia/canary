-- Gaia Family server: Rascalio (2026-12-08), 20 Years a Cook (Trash of the Titans): the Draccoon's ferryman in the north-west
-- of Meriana (TibiaWiki BR 32301,32538,7). Ours: not in upstream Canary v3.6.1. Lines: TibiaWiki BR transcript
-- (FamilyCook.rascalioSay); the greeting for players not on the mission, the farewell and the look are ours (a
-- rascoohan-like look, as Cheaty; EN picture: a grey rascoohan in a green cloak). Only his Meriana post: his other
-- posts belong to the Nimmersatt's Lair world event, which our server does not have.
local internalNpcName = "Rascalio"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 1346,
	lookHead = 0,
	lookBody = 101,
	lookLegs = 101,
	lookFeet = 101,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local topics = {}

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local C = FamilyCook
	if not (C and C.enabled() and C.rascalioSay) then
		return true
	end
	local id = player:getId()
	local lines, topic = C.rascalioSay(player, message, topics[id])
	topics[id] = topic
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	return true
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	local C = FamilyCook
	if player and C and C.enabled() and C.get(player) >= 21 then
		npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! I heard you are on a mission for my friend the draccoon!") -- BR
	else
		npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|!") -- ours
	end
	return true
end

npcHandler:setMessage(MESSAGE_FAREWELL, "Fair winds!") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Fair winds!") -- ours
npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
