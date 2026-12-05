-- Gaia Family server (2026-12-05): Major Bug, 25 Years of Tibia (the Lord Retro fight, ours). Not in upstream Canary v3.6.1.
-- TibiaWiki EN: no damage from players (0%; BR: only The Ban Hammer removes it). Its exori is the fight script. Numbers and look ours.
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_five_retro.lua runs the fight.
local mType = Game.createMonsterType("Major Bug")
local monster = {}

monster.description = "a major bug"
monster.experience = 0
monster.outfit = {
	lookType = 349,
}

monster.health = 2000
monster.maxHealth = 2000
monster.race = "undead"
monster.corpse = 0
monster.speed = 180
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
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -100 },
}

monster.defenses = {
	defense = 0,
	armor = 0,
}

-- No damage from players (EN: 0% for every damage); only the fight script hurts it.
monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 100 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 100 },
	{ type = COMBAT_EARTHDAMAGE, percent = 100 },
	{ type = COMBAT_FIREDAMAGE, percent = 100 },
	{ type = COMBAT_LIFEDRAINDAMAGE, percent = 100 },
	{ type = COMBAT_MANADRAINDAMAGE, percent = 100 },
	{ type = COMBAT_DROWNDAMAGE, percent = 100 },
	{ type = COMBAT_ICEDAMAGE, percent = 100 },
	{ type = COMBAT_HOLYDAMAGE, percent = 100 },
	{ type = COMBAT_DEATHDAMAGE, percent = 100 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = true },
}

mType:register(monster)
