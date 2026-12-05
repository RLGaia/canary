-- Gaia Family server (2026-12-05): Lord Retro, 25 Years of Tibia (the Lord Retro fight, ours). Not in upstream Canary v3.6.1.
-- TibiaWiki BR/EN: 2500 health, no experience, sounds (EN, as written there), takes no damage from players (EN 0%). Look: two other
-- servers use 1469 (not on the wikis). He only takes the Ferumbras wave of the last stage and the cakes (the fight script).
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_five_retro.lua runs the fight.
local mType = Game.createMonsterType("Lord Retro")
local monster = {}

monster.description = "a lord retro"
monster.experience = 0
monster.outfit = {
	lookType = 1469,
}

monster.health = 2500
monster.maxHealth = 2500
monster.race = "undead"
monster.corpse = 0
monster.speed = 220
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

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "THE PRINCESS IS MINE ALONE!", yell = true },
	{ text = "I'll make you all outdated!", yell = false },
	{ text = "My daughter Nostalgia will avenge me!", yell = false },
	{ text = "I will reset this game and Tibia 1.0 wrill rule!", yell = false },
	{ text = "One retro version to rule them all!", yell = false },
	{ text = "One day Lord Retro will rule!", yell = false },
}

monster.loot = {}

monster.attacks = {}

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
