-- Gaia Family server (2026-12-08): Morshabaal, 20 Years a Cook Quest (part 2). Not in upstream Canary v3.6.1.
-- TibiaWiki BR: a static copy that does not attack but reflects 50% of the damage you deal (FamilyCookReflect; its own
-- damage is cancelled). Upstream's Morshabaal look.
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_years_cook.lua runs the task.
local mType = Game.createMonsterType("Morshabaal (Replica)")
local monster = {}

monster.name = "Morshabaal"
monster.description = "morshabaal"
monster.experience = 0
monster.outfit = {
	lookType = 1468,
}

monster.events = {
	"FamilyCookReflect",
}

monster.health = 1000000
monster.maxHealth = 1000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 0
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10,
}

monster.strategiesTarget = {
	nearest = 100,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = false,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = false,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 1,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true,
}

monster.light = {
	level = 0,
	color = 0,
}

monster.loot = {}

monster.attacks = {}

monster.defenses = {
	defense = 0,
	armor = 0,
}

monster.elements = {}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = true },
}

mType:register(monster)
