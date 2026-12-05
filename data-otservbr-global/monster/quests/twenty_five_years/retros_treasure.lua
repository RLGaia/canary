-- Gaia Family server (2026-12-05): Retros Treasure, 25 Years of Tibia. Not in upstream Canary v3.6.1.
-- Appears where the Community Manager stood when Lord Retro is defeated (BR: "no meio da sala") and is broken with
-- regular attacks (BR). TibiaWiki BR/EN: 37500 health, no experience. Loot: the items of both wikis, chances and amounts
-- from TibiaWiki EN's loot statistics (version 12.86, 226 kills); the changing backpack is missing there (1 in 111 in
-- an older count), ours 0.3%. Look and corpse ours (a treasure chest).
local mType = Game.createMonsterType("Retros Treasure")
local monster = {}

monster.description = "a retros treasure"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 2478,
}

monster.health = 37500
monster.maxHealth = 37500
monster.race = "undead"
monster.corpse = 2478
monster.speed = 0
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 0,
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

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 118 }, -- platinum coin
	{ id = 238, chance = 34960, maxCount = 9 }, -- great mana potion
	{ id = 239, chance = 32740, maxCount = 9 }, -- great health potion
	{ id = 7642, chance = 32300, maxCount = 9 }, -- great spirit potion
	{ id = 3038, chance = 27430, maxCount = 5 }, -- green gem
	{ id = 3036, chance = 24340, maxCount = 5 }, -- violet gem
	{ id = 3039, chance = 20800, maxCount = 5 }, -- red gem
	{ id = 32624, chance = 6190 }, -- amber with a bug
	{ id = 30060, chance = 4870 }, -- giant emerald
	{ id = 30059, chance = 4420 }, -- giant ruby
	{ id = 32623, chance = 4420 }, -- giant topaz
	{ id = 30061, chance = 3980 }, -- giant sapphire
	{ id = 32622, chance = 2210 }, -- giant amethyst
	{ id = 37604, chance = 1330 }, -- brass button
	{ id = 33779, chance = 1330 }, -- watermelon tourmaline (slice)
	{ id = 37605, chance = 880 }, -- decorative plume
	{ id = 37397, chance = 880 }, -- wind-up key
	{ id = 37536, chance = 300 }, -- changing backpack
}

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
}

mType:register(monster)
