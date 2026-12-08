-- FAMILY: 20 Years a Cook (ours, 2026-12-08): upstream had no quest log for it. Texts ours
-- (lib/others/family_twenty_years_cook.lua, FamilyCook.describe). Mission id 11313. The end value grows with the
-- later parts.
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
			endValue = 40,
			description = function(player)
				return FamilyCook and FamilyCook.describe(player) or ""
			end,
		},
	},
}
