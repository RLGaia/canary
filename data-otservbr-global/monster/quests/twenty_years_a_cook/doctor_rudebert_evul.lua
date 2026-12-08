-- Gaia Family server (2026-12-08): Doctor Rudebert Evul, 20 Years a Cook Quest (part 2). Not in upstream Canary v3.6.1.
-- TibiaWiki BR: health infinite, does not attack. Look 1611 with colours (Polish Tibiopedia data).
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_years_cook.lua runs the task.
local mType = Game.createMonsterType("Doctor Rudebert Evul")
local monster = {}

monster.description = "doctor rudebert evul"
monster.experience = 0
monster.outfit = {
	lookType = 1611,
	lookHead = 78,
	lookBody = 76,
	lookLegs = 93,
	lookFeet = 95,
}

monster.health = 100
monster.maxHealth = 100
monster.race = "blood"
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
	attackable = false,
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
