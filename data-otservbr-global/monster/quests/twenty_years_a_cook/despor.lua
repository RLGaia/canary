-- Gaia Family server (2026-12-08): Despor, 20 Years a Cook Quest (part 4, Nimmersatt's Brood: the Dragon Pack). Not in
-- upstream Canary v3.6.1. TibiaWiki EN "Despor": 50000 health (25000 here, the family half), no experience, no loot
-- (the Dragon Hoard has it), its sounds; EN: earth 75%, fire 0%; holy immune (BR/EN quest pages). TibiaWiki BR/EN: its feature is skill debuff, passed on to every dragon after
-- it; the script casts the features (data-otservbr-global/lib/others/family_twenty_years_cook_part4.lua). Look from
-- the Polish Tibiopedia data unless marked; attacks and speed ours (a dragon's).
local mType = Game.createMonsterType("Despor")
local monster = {}

monster.description = "Despor"
monster.experience = 0
monster.outfit = {
	lookType = 1712,
}

monster.events = {
	"FamilyCookBrood",
}

monster.health = 25000 -- EN 50000; halved like every big boss (family rateBossHealth 0.5; no Bosstiary entry, so set here)
monster.maxHealth = 25000
monster.race = "blood"
monster.corpse = 0
monster.speed = 180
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
	{ text = "MAGIC IS AN ILLUSION!!!", yell = true },
	{ text = "STICKS DON'T HURT!!!", yell = true },
	{ text = "THE AGE OF DRAGONS WILL RETURN!", yell = true },
	{ text = "CAN'T HIT ME!!!", yell = true },
	{ text = "THE DRAGON WARS ARE JUST THE BEGINNING!", yell = true },
}

monster.loot = {}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -400 },
	{ name = "combat", interval = 2500, chance = 20, type = COMBAT_FIREDAMAGE, minDamage = -200, maxDamage = -350, length = 8, spread = 3, effect = CONST_ME_FIREAREA, target = false },
	{ name = "combat", interval = 2500, chance = 15, type = COMBAT_FIREDAMAGE, minDamage = -150, maxDamage = -300, range = 7, radius = 3, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA, target = true },
}

monster.defenses = {
	defense = 60,
	armor = 60,
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 0 },
	{ type = COMBAT_EARTHDAMAGE, percent = 25 },
	{ type = COMBAT_FIREDAMAGE, percent = 100 },
	{ type = COMBAT_LIFEDRAINDAMAGE, percent = 0 },
	{ type = COMBAT_MANADRAINDAMAGE, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 0 },
	{ type = COMBAT_HOLYDAMAGE, percent = 100 },
	{ type = COMBAT_DEATHDAMAGE, percent = 0 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = true },
}

mType:register(monster)
