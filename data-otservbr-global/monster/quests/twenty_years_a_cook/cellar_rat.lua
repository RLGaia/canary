-- Gaia Family server (2026-12-08): Cellar Rat, 20 Years a Cook Quest (part 2). Not in upstream Canary v3.6.1.
-- TibiaWiki BR: 1800 health, melee, reflects 1-3% of the damage received (FamilyCookReflect). Look 21 (Tibiopedia: the rat).
-- Melee strength and speed ours.
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_years_cook.lua runs the task.
local mType = Game.createMonsterType("Cellar Rat")
local monster = {}

monster.description = "a cellar rat"
monster.experience = 0
monster.outfit = {
	lookType = 21,
}

monster.events = {
	"FamilyCookReflect",
}

monster.health = 1800
monster.maxHealth = 1800
monster.race = "blood"
monster.corpse = 0
monster.speed = 150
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
	hostile = true,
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

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -80 },
}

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
