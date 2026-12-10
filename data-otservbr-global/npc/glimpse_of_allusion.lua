-- Gaia Family server: Glimpse of Allusion (2026-12-10), Opticording Sphere Quest: the dreamcatcher prisoner in the Headquarters of the Planegazers.
-- Not in upstream Canary v3.6.1. Our square 33927,32117,15 (EN/BR NPC page; BR quest page 33928,32120). Ignores a greeting ("...") and answers only the password PLNSTRDR; then yes, Fiehonja, Tin Key, Food Crate (The Travelling Savant)
-- (TibiaWiki BR/EN transcripts; FamilyOpticording.prisonerTalk). Look ours: a Sight of Surrender (EN: it seems to be one).
local internalNpcName = "Glimpse of Allusion"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = "Glimpse of Allusion"
npcConfig.description = "Glimpse of Allusion"

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 583,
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
	O.prisonerTalk(npc, player, message, "glimpse")
end

npcType:register(npcConfig)
