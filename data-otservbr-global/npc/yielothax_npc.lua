-- Gaia Family server: Yielothax (2026-12-10), Opticording Sphere Quest: the Yielothax prisoner in the Headquarters of the Planegazers (EN: found bound on a ship in Venore's harbour).
-- Not in upstream Canary v3.6.1. Our square 33928,32137,15 (EN/BR NPC page; BR quest page 33928,32140). Its own NPC type, shown as Yielothax (the creature has the same name). Ignores a greeting ("...") and answers only the password PLNSTRDR; its riddle wants "five"
-- (TibiaWiki BR/EN transcripts; FamilyOpticording.prisonerTalk). Look ours: the Yielothax creature.
local internalNpcName = "Yielothax (NPC)"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = "Yielothax"
npcConfig.description = "Yielothax"

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 408,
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
	O.prisonerTalk(npc, player, message, "yielothax")
end

npcType:register(npcConfig)
