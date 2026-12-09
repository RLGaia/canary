-- Gaia Family server: Opticorder Forge (2026-12-08), Opticording Sphere Quest: the invisible NPC in front of the forge
-- of the Kazordoon Planegazer site (TibiaWiki EN: 32595,32011,9; our room is ours, see
-- tools/family/otbm/opticording_rooms.py). Not in upstream Canary v3.6.1. Lines: TibiaWiki BR/EN
-- (FamilyOpticording.forgeGreet/forgeSay).
local internalNpcName = "Opticorder Forge"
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
	local O = FamilyOpticording
	if not (O and O.enabled()) then
		return true
	end
	local id = player:getId()
	local lines, topic = O.forgeSay(player, message, topics[id])
	topics[id] = topic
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

local function greetCallback(npc, creature)
	local player = Player(creature)
	local O = FamilyOpticording
	if not (player and O and O.enabled()) then
		return false
	end
	local lines, topic = O.forgeGreet(player)
	topics[player:getId()] = topic
	npcHandler:setMessage(MESSAGE_GREET, lines[1])
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
