-- Gaia Family server (2026-12-10): Ghost of a Planegazer, Opticording Sphere Quest part 3 (Headquarters of the
-- Planegazers). Not in upstream Canary v3.6.1. Health, experience, abilities and loot: TibiaWiki EN/BR (loot chances
-- ours). Damage taken: EN (physical, earth, death, energy, holy, ice 0%) and BR (fire 110%: "it only takes fire
-- damage"; EN writes 10%). Look ours: outfit 1043, the unused look next to the Last Planegazer's 1044 (a guess).
local mType = Game.createMonsterType("Ghost of a Planegazer")
local monster = {}

monster.description = "a ghost of a planegazer"
monster.experience = 1100
monster.outfit = {
	lookType = 1043,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.health = 1450
monster.maxHealth = 1450
monster.race = "undead"
monster.corpse = 5993 -- ours: a ghost's remains
monster.speed = 110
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
	canPushItems = true,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 4, -- EN: stays at a distance shooting its magic
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = false,
	canWalkOnPoison = true,
}

monster.light = {
	level = 0,
	color = 0,
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.loot = {
	{ id = 3031, chance = 90000, maxCount = 172 }, -- gold coin
	{ id = 3033, chance = 12000, maxCount = 2 }, -- small amethyst
	{ id = 3035, chance = 30000 }, -- platinum coin
	{ id = 237, chance = 12000 }, -- strong mana potion
	{ id = 238, chance = 10000 }, -- great mana potion
	{ id = 3052, chance = 1500 }, -- life ring
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -30 },
	{ name = "combat", interval = 2000, chance = 25, type = COMBAT_FIREDAMAGE, minDamage = -135, maxDamage = -185, range = 7, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA, target = true },
	{ name = "condition", type = CONDITION_ENERGY, interval = 2000, chance = 10, minDamage = -150, maxDamage = -150, range = 7, shootEffect = CONST_ANI_ETHEREALSPEAR, effect = CONST_ME_ENERGYHIT, target = true },
}

monster.defenses = {
	defense = 20,
	armor = 20,
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 115, maxDamage = 330, effect = CONST_ME_MAGIC_BLUE, target = false },
	{ name = "invisible", interval = 2000, chance = 10, effect = CONST_ME_MAGIC_BLUE, duration = 4000 },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 100 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 100 },
	{ type = COMBAT_EARTHDAMAGE, percent = 100 },
	{ type = COMBAT_FIREDAMAGE, percent = -10 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 100 },
	{ type = COMBAT_HOLYDAMAGE, percent = 100 },
	{ type = COMBAT_DEATHDAMAGE, percent = 100 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
