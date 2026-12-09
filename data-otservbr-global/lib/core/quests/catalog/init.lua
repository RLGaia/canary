local questModules = {
	"001_the_queen_of_the_banshees",
	"002_the_paradox_tower",
	"003_spike_task",
	"004_a_father_s_burden",
	"005_bigfoot_s_burden",
	"006_children_of_the_revolution",
	"007_factions",
	"008_friends_and_traders",
	"009_hot_cuisine",
	"010_in_service_of_yalahar",
	"011_killing_in_the_name_of",
	"012_outfit_and_addon_quests",
	"013_sam_s_old_backpack",
	"014_sea_of_light",
	"015_secret_service",
	"016_the_ancient_tombs",
	"017_the_ape_city",
	"018_the_beginning",
	"019_the_djinn_war_efreet_faction",
	"020_the_djinn_war_marid_faction",
	"021_the_hidden_city_of_beregar",
	"022_the_ice_islands_quest",
	"023_the_inquisition",
	"024_the_postman_missions",
	"025_the_shattered_isles",
	"026_the_thieves_guild",
	"027_the_travelling_trader_quest",
	"028_the_explorer_society",
	"029_the_ultimate_challenges",
	"030_the_white_raven_monastery",
	"031_tibia_tales",
	"032_unnatural_selection",
	"033_what_a_foolish_quest",
	"034_wrath_of_the_emperor",
	"035_oramond",
	"036_forgotten_knowledge",
	"037_the_first_dragon",
	"038_cults_of_tibia",
	"039_dangerous_depths",
	"040_adventurers_guild",
	"041_dawnport",
	"042_the_rookie_guard",
	"043_the_new_frontier",
	"044_spirithunters_quest",
	"045_threatened_dreams",
	"046_blood_brothers",
	"047_grave_danger",
	"048_the_outlaw_camp",
	"049_the_secret_library",
	"050_the_dream_courts",
	"051_the_way_of_the_monk",
	"052_measuring_tibia", -- FAMILY: Cyclopedia map discovery
	"053_edron_city_tasks", -- FAMILY: Daniel Steelsoul's tasks
	"054_venore_daily_tasks", -- FAMILY: Norman the Foreman's daily tasks
	"055_grimvale_quest", -- FAMILY: Grimvale Quest (The Curse Spreads)
	"056_rathleton", -- FAMILY: Rathleton Quest (citizen status from Marvin)
	"057_the_order_of_the_lion", -- FAMILY: The Order of the Lion Quest (Bounac)
	"058_a_pirates_tail", -- FAMILY: A Pirate's Tail Quest (Eustacio and the Pirat raids)
	"059_the_scatterbrained_sorcerer", -- FAMILY: The Scatterbrained Sorcerer Quest (Eclesius)
	"060_war_against_the_hive", -- FAMILY: War Against the Hive Quest (Orockle)
	"061_kissing_a_pig", -- FAMILY: Kissing a Pig Quest (the pig on the Thais farm)
	"062_krailos", -- FAMILY: Krailos Quest (Larek, Ghorza, Vuzrog, Grubokk, the goblins)
	"063_goblin_merchant", -- FAMILY: Goblin Merchant Quest (Rafzan's six tasks)
	"064_the_repenters", -- FAMILY: The Repenters Quest (Ashari's four daily tasks, Hellgate)
	"065_adventures_of_galthen", -- FAMILY: Adventures of Galthen, Galthen and the Lost Queen (Kesar, Yselda)
	"066_the_isle_of_evil", -- FAMILY: The Isle of Evil Quest (Rapanaio, Scutty, the castle)
	"067_twenty_miles_beneath_the_sea", -- FAMILY: Twenty Miles Beneath the Sea Quest (Mr Brandon, the Guardian)
	"068_shadows_of_yalahar", -- FAMILY: Shadows of Yalahar Quest (Telas, the Golem Servant)
	"069_a_pirates_death_to_me", -- FAMILY: A Pirate's Death to Me (Smaralda, the ghost ship)
	"070_too_hot_to_handle", -- FAMILY: Too Hot to Handle (the crypt, the crystal shield, Warzone 7)
	"071_within_the_tides", -- FAMILY: Within the Tides (Of Feathers and Flowers)
	"072_podzilla", -- FAMILY: The Rise of Podzilla
	"073_twenty_five_years", -- FAMILY: 25 Years of Tibia
	"074_twenty_years_a_cook", -- FAMILY: 20 Years a Cook
	"075_opticording_sphere", -- FAMILY: Opticording Sphere
}

local catalog = dofile(CORE_DIRECTORY .. "/lib/core/quests/catalog.lua")

return catalog.build(DATA_DIRECTORY .. ".lib.core.quests.catalog", questModules)
