-- Gaia Family server: Cheaty (2026-12-08), 20 Years a Cook. Ours: not in upstream Canary v3.6.1. She stands on the
-- little hill south of the Venore stable (TibiaWiki BR 32843,32138,6). Lines: TibiaWiki BR transcript. Look ours
-- (EN's picture: a grey rat-like mage in a purple robe; the pirat look is the closest we know).
local internalNpcName = "Cheaty"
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
	lookBody = 94,
	lookLegs = 94,
	lookFeet = 79,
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

local LORE = {
	{ "name", "I am Cheaty Chief, just call me Cheaty, no need for formalities like calling me Miss. <chuckles>" },
	{ "cheaty", "I am Cheaty Chief, just call me Cheaty, no need for formalities like calling me Miss. <chuckles>" },
	{ "draccoon", { "The Draccoon is a magnificent creature, somewhat like a rascoohan, somewhat like a dragon. ...", "He taught me my first few spells when I was a little cub." } },
	{ "venore", "Ah, good old Venore, the city of trash." },
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local C = FamilyCook
	if not (C and C.enabled()) then
		return true
	end
	local id = player:getId()
	if topics[id] == 1 then
		topics[id] = nil
		if MsgContains(message, "yes") then
			C.raise(player, 1)
			npcHandler:say("Search for the entrance to the secret lair of the Draccoon at the Venore dumpster!", npc, creature)
		else
			npcHandler:say("Oh, well, if you change your mind, you know where to find me!", npc, creature)
		end
		return true
	end
	if MsgContains(message, "talk") then
		npcHandler:say("The Draccoon has just returned after a longer inconvenient absence. He could use the help of some talented individuals and has a mission for them. Are you interested, yes or no?", npc, creature)
		topics[id] = 1
		return true
	end
	for _, e in ipairs(LORE) do
		if MsgContains(message, e[1]) then
			npcHandler:say(e[2], npc, creature)
			return true
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! My friend, the Draccoon, wants to have a talk with you!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye, bye, |PLAYERNAME|.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
