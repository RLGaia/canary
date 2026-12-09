local internalNpcName = "Mysterious Ornate Chest"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

-- FAMILY (2026-12-08): invisible, standing next to the chest object on the map (TibiaWiki EN: an invisible NPC
-- just above the chest); dialogue from FamilyOpticording (lib/others/family_opticording.lua).
npcConfig.outfit = {
	lookType = 0,
	lookTypeEx = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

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

-- FAMILY (2026-12-08): the walls of testimony and "Marionettes" (TibiaWiki BR/EN). Own topics: the greeting
-- resets the handler's topic after the greet callback.
local familyTopics = {}
local function familyTalk(answer)
	return function(npc, creature, typeOrMessage, sayMessage)
		local message = answer and sayMessage or typeOrMessage
		local player = Player(creature)
		local O = FamilyOpticording
		if not player or not O or not O.enabled() then
			return false
		end
		local id = player:getId()
		local lines, topic
		if not answer then
			lines, topic = O.chestGreet(player)
			familyTopics[id] = topic
			if not lines then
				return false -- the chest stays silent (ours)
			end
			npcHandler:setMessage(MESSAGE_GREET, lines[1])
			return true
		end
		if not npcHandler:checkInteraction(npc, creature) then
			return false
		end
		lines, topic = O.chestSay(player, message, familyTopics[id])
		familyTopics[id] = topic
		if lines then
			npcHandler:say(lines, npc, creature)
		end
		if not topic and lines then
			-- the talk ends after the line (removing the interaction at once would cancel the line)
			local npcId, playerId = npc:getId(), creature:getId()
			addEvent(function()
				local n, pl = Npc(npcId), Player(playerId)
				if n and pl then
					npcHandler:removeInteraction(n, pl)
				end
			end, 2000)
		end
		return true
	end
end
npcHandler:setCallback(CALLBACK_GREET, familyTalk(false))
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, familyTalk(true))

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
