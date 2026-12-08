-- Gaia Family server (2026-12-08): The Draccoon, 20 Years a Cook Quest (part 2). Not in upstream Canary v3.6.1.
-- TibiaWiki BR "The Draccoon (Criatura)": health infinite, in the Fryclops' cellar. Look 1703 (Polish Tibiopedia data).
-- He stands by his lever (BR: walks around; ours: still).
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_years_cook.lua runs the task.
local mType = Game.createMonsterType("The Draccoon (Machine)")
local monster = {}

monster.name = "The Draccoon"
monster.description = "the draccoon"
monster.experience = 0
monster.outfit = {
	lookType = 1703,
}

monster.health = 100
monster.maxHealth = 100
monster.race = "undead"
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
