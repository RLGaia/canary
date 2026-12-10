-- Gaia Family server (2026-12-10): Reflection of a Mage, Opticording Sphere Quest part 3 (Chamber of Reflections, the
-- first to break free). Not in upstream Canary v3.6.1. TibiaWiki BR/EN: 3,500 health, 3,250 experience, "a reflection
-- of the Raging Mage": its attacks, summon and look follow upstream's Raging Mage; damage taken BR (weak to physical,
-- immune to fire and energy, strong against death); loot BR/EN items (chances ours); flees at low health (EN: deep red).
local mType = Game.createMonsterType("Reflection of a Mage")
local monster = {}

monster.description = "a reflection of a mage"
monster.experience = 3250
monster.outfit = {
	lookType = 416,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.health = 3500
monster.maxHealth = 3500
monster.race = "blood"
monster.corpse = 12678
monster.speed = 100
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10,
}

monster.strategiesTarget = {
	nearest = 70,
	health = 10,
	damage = 10,
	random = 10,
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
	canPushCreatures = true,
	staticAttackChance = 90,
	targetDistance = 1,
	runHealth = 300,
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

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Golden Servant", chance = 50, interval = 2000, count = 1 },
	},
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 250 }, -- gold coin
	{ id = 3035, chance = 60000, maxCount = 12 }, -- platinum coin
	{ id = 7368, chance = 30000, maxCount = 10 }, -- assassin star
	{ id = 238, chance = 30000, maxCount = 5 }, -- great mana potion
	{ id = 3029, chance = 15000, maxCount = 5 }, -- small sapphire
	{ id = 239, chance = 15000 }, -- great health potion
	{ id = 7443, chance = 8000 }, -- bullseye potion
	{ id = 3728, chance = 8000 }, -- dark mushroom
	{ id = 11454, chance = 5000 }, -- luminous orb
	{ id = 3062, chance = 5000 }, -- mind stone
	{ id = 2995, chance = 5000 }, -- piggy bank
	{ id = 9067, chance = 2000 }, -- crystal of power
	{ id = 3049, chance = 2000 }, -- stealth ring
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -50 },
	{ name = "combat", interval = 2000, chance = 30, type = COMBAT_FIREDAMAGE, minDamage = -100, maxDamage = -200, range = 7, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA, target = true },
	{ name = "thunderstorm rune", interval = 2000, chance = 25, minDamage = -100, maxDamage = -200, range = 7, target = true },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_MANADRAIN, minDamage = -100, maxDamage = -200, range = 7, target = false },
	{ name = "firefield", interval = 2000, chance = 10, range = 7, radius = 1, shootEffect = CONST_ANI_FIRE, target = true },
	{ name = "energyfield", interval = 2000, chance = 10, range = 7, radius = 2, shootEffect = CONST_ANI_ENERGY, target = true },
}

monster.defenses = {
	defense = 25,
	armor = 25,
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 150, maxDamage = 250, effect = CONST_ME_MAGIC_BLUE, target = false },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = -25 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 100 },
	{ type = COMBAT_EARTHDAMAGE, percent = 0 },
	{ type = COMBAT_FIREDAMAGE, percent = 100 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 0 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 15 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
