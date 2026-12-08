-- Gaia Family server: The Draccoon (2026-12-08), 20 Years a Cook. Ours: not in upstream Canary v3.6.1. In his lair
-- under the Venore dumpster (TibiaWiki BR 32973,32078,8). Lines: TibiaWiki BR transcripts (quest page and NPC
-- page); reminders between missions are ours (FamilyCook.draccoonMission). Look 1703 (Polish Tibiopedia data).
local internalNpcName = "The Draccoon"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 1703,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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
	{ "name", "I'm just known as 'The Draccoon'! Like some famous artists, you know. I am one of a kind anyway!" },
	{ "draccoon", "I'm just known as 'The Draccoon'! Like some famous artists, you know. I am one of a kind anyway!" },
	{ "job", "Besides being awesome? I make plans." },
	{ "venore", "The city has changed so much, since I left! I hardly recognized it!" },
	{ "plans", "I love it, when a plan comes together." },
	{ "glad", "I need your assistance in a quest of mine!" },
	{ "quest", "Due to treachery and malice the evil dragon Nimmersatt managed to catch me in a trap and held me captive for 20 years!" },
	{ "captive", "As he is greedy and always hungry, he made me one of his cooks! I had to serve him the finest meals for 20 years, to his constant complaints!" },
	{ "complaints", { "He was never satisfied and always found something to criticise and his complaints never stopped! ...", "Gladly over the years, he let his guard down and I managed to escape!" } },
	{ "escape", "Now that I am free again, I am plotting my revenge... and this is where you enter the picture!" },
	{ "picture", { "Even in captivity, I heard about all your exploits and deeds and decided you are just the person I need to bring my plans to fruition! ...", "I hope you are ready for that mission!" } },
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
	if MsgContains(message, "mission") then
		local lines = C.draccoonMission(player)
		if lines then
			npcHandler:say(lines, npc, creature)
		end
		return true
	end
	if C.draccoonWord then -- part 4: decide, gratitude (BR)
		local lines = C.draccoonWord(player, message)
		if lines then
			npcHandler:say(lines, npc, creature)
			return true
		end
	end
	for _, e in ipairs(LORE) do
		if MsgContains(message, e[1]) then
			npcHandler:say(e[2], npc, creature)
			return true
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|! I am glad to see you!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, my friend!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye, my friend!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
