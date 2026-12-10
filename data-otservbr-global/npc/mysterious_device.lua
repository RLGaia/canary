-- Gaia Family server: Mysterious Device (2026-12-09), Opticording Sphere Quest: the guard of the Opticorder Control
-- Room in the Cosmic Chamber (TibiaWiki EN: 32815,32902,13, in the small room behind the "fragile" monument wall).
-- Not in upstream Canary v3.6.1. It answers everything with "Cannot comprehend." (EN); the password PLNSTRDR, said by
-- two players (BR: only in pairs), takes both to the antechamber (FamilyOpticording.deviceSay). Invisible (ours).
local internalNpcName = "Mysterious Device"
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

npcType.onSay = function(npc, creature, type, message)
	local O = FamilyOpticording
	local player = Player(creature)
	if not (player and O and O.enabled() and O.deviceSay) then
		return
	end
	if type ~= TALKTYPE_SAY and type ~= TALKTYPE_PRIVATE_PN then
		return
	end
	O.deviceSay(npc, player, message)
end

npcType:register(npcConfig)
