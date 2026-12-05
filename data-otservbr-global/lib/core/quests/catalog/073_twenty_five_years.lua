-- FAMILY: 25 Years of Tibia (ours, 2026-12-05): upstream had no quest log for it. Texts ours
-- (lib/others/family_twenty_five_years.lua, FamilyTwentyFive.describe). Mission ids 11312-.
local S = Storage.Quest.U12_80.TwentyFiveYears

return {
	name = "25 Years of Tibia",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "Time Travel",
			storageId = S.Questline,
			missionId = 11312,
			startValue = 1,
			endValue = 20,
			description = function(player)
				return FamilyTwentyFive and FamilyTwentyFive.describe(player) or ""
			end,
		},
	},
}
