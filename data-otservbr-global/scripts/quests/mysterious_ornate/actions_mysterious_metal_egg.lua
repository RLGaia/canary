local mysterious = Action()

function mysterious.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- FAMILY (2026-12-08): the egg opens (TibiaWiki EN, since 2016): FamilyOpticording.useEgg
	-- (data-otservbr-global/lib/others/family_opticording.lua).
	if FamilyOpticording and FamilyOpticording.enabled() and FamilyOpticording.useEgg(player, item) then
		return true
	end
	player:say("This metal egg seems to be locked by a strange mechanism. The time for it to reveal its contents has not yet come.", TALKTYPE_MONSTER_SAY)
end

mysterious:id(19065, 22739)
mysterious:register()
