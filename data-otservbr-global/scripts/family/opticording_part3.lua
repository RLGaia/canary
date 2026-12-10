-- Gaia Family server: Opticording Sphere Quest (2026-12-10), part 3: the Deep Hub pillars, the Blue Spectacles and the
-- reflections of the Chamber of Reflections. Rules and sources: data-otservbr-global/lib/others/family_opticording_part3.lua
-- (the rectifier, the spectacles chest and the chamber lever run through scripts/family/opticording.lua's objects
-- action, the gates and ways out through its exits; the prisoners are npc/wox.lua, yielothax_npc.lua,
-- glimpse_of_allusion.lua).
local O = FamilyOpticording
local R = O and O.P3
if not R then
	return
end

local function enabled()
	return O.enabled()
end

local skull = Action()
function skull.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.usePillar(player, "skull")
end
skull:position(R.skullPillar)
skull:register()

local vine = Action()
function vine.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.usePillar(player, "vine")
end
vine:position(R.vinePillar)
vine:register()

local spectacles = Action()
function spectacles.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return O.useSpectacles(player, item)
end
spectacles:id(O.ITEM.spectacles)
spectacles:register()

local reflection = CreatureEvent("FamilyOpticordingReflection")
function reflection.onDeath(creature)
	O.reflectionDeath(creature)
	return true
end
reflection:register()
