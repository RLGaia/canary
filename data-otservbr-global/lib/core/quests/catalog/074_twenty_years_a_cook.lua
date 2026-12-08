-- FAMILY: 20 Years a Cook (ours, 2026-12-08): upstream had no quest log for it. Texts ours
-- (lib/others/family_twenty_years_cook.lua, FamilyCook.describe). Mission id 11313. Questline 25 = the Draccoon's
-- herald (the end of the quest, part 4).
local S = Storage.Quest.U13_30.TwentyYearsACook

return {
	name = "20 Years a Cook",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "The Revenge of the Draccoon",
			storageId = S.Questline,
			missionId = 11313,
			startValue = 1,
			endValue = 25,
			description = function(player)
				return FamilyCook and FamilyCook.describe(player) or ""
			end,
		},
	},
}
