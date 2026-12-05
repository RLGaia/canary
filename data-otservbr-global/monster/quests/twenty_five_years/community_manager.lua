-- Gaia Family server (2026-12-05): Community Manager, 25 Years of Tibia (the Lord Retro fight, ours). Not in upstream Canary v3.6.1.
-- TibiaWiki EN: sounds, takes no damage from players (0%). Health ours (the wikis: ?); the bugs hurt it through the fight
-- script. Look: the engine's Community Manager support outfit.
-- No experience, no loot; data-otservbr-global/lib/others/family_twenty_five_retro.lua runs the fight.
local mType = Game.createMonsterType("Community Manager")
local monster = {}

monster.description = "a community manager"
monster.experience = 0
monster.outfit = {
	lookType = 302,
}

monster.health = 4000
monster.maxHealth = 4000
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

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "Don't despair, brave Tibians! We'll be right on his tracks!", yell = false },
	{ text = "Evil will not prevail!", yell = false },
	{ text = "For Tibia! For the players!!", yell = false },
	{ text = "Ouch!", yell = false },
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
