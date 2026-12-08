-- Gaia Family server: Secretive Rascoohan (2026-12-08), 20 Years a Cook: Airclairebear under cover, north of Ankrahmun
-- (TibiaWiki BR 33181,32773,7). Ours: not in upstream Canary v3.6.1. Lines: TibiaWiki BR transcript (FamilyCook.rascoohanSay);
-- the farewell and the look are ours (a rascoohan-like look, as Cheaty).
local internalNpcName = "Secretive Rascoohan"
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
	lookBody = 114,
	lookLegs = 114,
	lookFeet = 114,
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
	if not (C and C.enabled() and C.rascoohanSay) then
		return true
	end
	local id = player:getId()
	local lines, topic = C.rascoohanSay(player, message, topics[id])
	topics[id] = topic
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, '|PLAYERNAME|'! It's me, Airclairebear! I'm here to help.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good luck!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good luck!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
