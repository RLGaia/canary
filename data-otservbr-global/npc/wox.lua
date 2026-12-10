-- Gaia Family server: WOX (2026-12-10), Opticording Sphere Quest: a deepling held prisoner in the Headquarters of the Planegazers (EN: taken when they explored Fiehonja).
-- Not in upstream Canary v3.6.1. Our square 33944,32117,15 (EN; BR 33945,32116). Ignores a greeting ("Can't comprehend...") and answers only the password PLNSTRDR (or MOK, his name in Jekhr, BR NPC page); asks in Jekhr what you are: "buhel" (visitor)
-- (TibiaWiki BR/EN transcripts; FamilyOpticording.prisonerTalk). Look ours: a deepling scout (EN: a Deepling).
local internalNpcName = "WOX"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = "WOX"
npcConfig.description = "WOX"

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 413,
}

npcConfig.flags = {
	floorchange = false,
}

npcType.onSay = function(npc, creature, type, message)
	local O = FamilyOpticording
	local player = Player(creature)
	if not (player and O and O.enabled() and O.prisonerTalk) then
		return
	end
	if type ~= TALKTYPE_SAY and type ~= TALKTYPE_PRIVATE_PN then
		return
	end
	O.prisonerTalk(npc, player, message, "wox")
end

npcType:register(npcConfig)
