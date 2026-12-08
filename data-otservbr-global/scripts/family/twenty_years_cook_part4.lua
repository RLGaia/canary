-- Gaia Family server: 20 Years a Cook Quest, part 4 (2026-12-08): the Dragon Pack lever, the
-- ballista bolts, the Draccoon Herald addon items and the dragons' healing elements. The helm, the bolt ballista, the
-- wreck, the arena levers, the grate and the chest run through the part 2 script (action id 48829), the docks,
-- boats and arena exits too (48828); the Zao trash cans through upstream's dragolisk_teleport.lua. Rules and sources: data-otservbr-global/lib/others/family_twenty_years_cook_part4.lua.
local C = FamilyCook
local R4 = C and C.P4

local function enabled()
	return C and R4 and C.enabled()
end

local broodLever = Action()
function broodLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.useBroodLever(player, item)
end
broodLever:position(R4.broodLever)
broodLever:register()

local bolts = Action()
function bolts.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.useBolt(player, item, target)
end
bolts:id(C.ITEM.bolt, C.ITEM.enchantedBolt)
bolts:allowFarUse(true)
bolts:register()

local addons = Action()
function addons.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	return C.useAddonItem(player, item)
end
addons:id(C.ITEM.wings, C.ITEM.insignia)
addons:register()

local brood = CreatureEvent("FamilyCookBrood")
function brood.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not enabled() then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end
	local p, s = C.broodHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
	return p, primaryType, s, secondaryType
end
brood:register()
