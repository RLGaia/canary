-- FAMILY: Opticording Sphere Quest (ours, 2026-12-08): upstream had no quest log for it. Texts ours
-- (lib/others/family_opticording.lua, FamilyOpticording.describe). Mission id 11314. The end value grows with the
-- later parts.
local S = Storage.Quest.U10_10.OpticordingSphere

return {
	name = "Opticording Sphere",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "The Planegazers' Trail",
			storageId = S.Questline,
			missionId = 11314,
			startValue = 1,
			endValue = 40,
			description = function(player)
				return FamilyOpticording and FamilyOpticording.describe(player) or ""
			end,
		},
	},
}
