--[[
Reserved player action storage key ranges (const.h)
	It is possible to place the storage in a quest door, so the player who has that storage will go through the door

	Reserved player action storage key ranges (const.h at the source)
	[10000000 - 20000000]
	[1000 - 1500]
	[2001 - 2011]

	Others reserved player action/storages
	[100] = unmovable/untrade/unusable items
	[101] = use pick floor
	[102] = well down action
	[103-120] = others keys action
	[103] = key 0010
	[303] = key 0303
	[1000] = level door. Here 1 must be used followed by the level.
	Example: 1010 = level 10, 1100 = level 100

	[3001-3008] = key 3001/3008
	[3012] = key 3012
	[3033] = key 3033
	[3100] = key 3100
	[3142] = key 3142
	[3200] = key 3200
	[3301] = key 3301
	[3302] = key 3302
	[3303] = key 3303
	[3304] = key 3304
	[3350] = key 3350
	[3520] = key 3520
	[3600] = key 3600
	[3610] = key 3610
	[3620] = key 3620
	[3650] = key 3650
	[3666] = key 3666
	[3667] = key 3667
	[3700] = key 3700
	[3701/3703] = key 3701/3703
	[3800/3802] = key 3800/3802
	[3899] = key 3899
	[3900] = key 3900
	[3909/3917] = key 3909/3917
	[3923] = key 3923
	[3925] = key 3925
	[3930] = key 3930
	[3932] = key 3932
	[3934] = key 3934
	[3935] = key 3935
	[3936] = key 3936
	[3938] = key 3938
	[3940] = key 3940
	[3950] = key 3950
	[3960] = key 3960
	[3980] = key 3980
	[3988] = key 3988
	[4001] = key 4001
	[4009] = key 4009
	[4022] = key 4022
	[4023] = key 4023
	[4033] = key 4033
	[4037] = key 4037
	[4055] = key 4055
	[4210] = key 4210
	[4501] = key 4501
	[4502] = key 4502
	[4503] = key 4503
	[4600] = key 4600
	[5000] = key 5000
	[5002] = key 5002
	[5010] = key 5010
	[5050] = key 5050
	[6010] = key 6010

	Questline = Storage through the Quest
]]

Storage = {
	-- General storages
	Dragonfetish = 30003,
	EdronRopeQuest = 30004,
	OrcKingGreeting = 30006,
	MarkwinGreeting = 30007,
	-- EmoteSpells Storage cannot be changed, it is set in source code
	EmoteSpells = 30008,
	WagonTicket = 30009,
	FirstMageWeapon = 30011,
	KawillBlessing = 30014,
	FountainOfLife = 30016,
	-- Promotion Storage cannot be changed, it is set in source code
	Promotion = 30018,
	RookgaardHints = 30019,
	RookgaardDestiny = 30020,
	EruaranGreeting = 30021,
	MaryzaCookbook = 30022,
	-- unused TrainerRoom = 30027,
	-- unused NpcSpawn = 30028,
	-- unused ExerciseDummyExhaust = 30029,
	ChayenneReward = 30033,
	SwampDiggingTimeout = 30034,
	Atrad = 30036,
	WayfarerOutfit = 30041,
	DreamOutfit = 30042,
	Percht1 = 30043,
	Percht2 = 30044,
	Percht3 = 30045,
	Irmana1 = 30046,
	Irmana2 = 30047,
	Navigator = 30048,
	DwarvenLegs = 30049,
	PrinceDrazzakTime = 30050,
	-- Reserved in Global.Storage.FamiliarSummonEvent10 = 30054
	-- Reserved in Global.Storage.FamiliarSummonEvent60 = 30055
	ChayenneKeyTime = 30056,
	FreeQuests = 30057,
	ShrineEntrance = 30060,
	PlayerWeaponReward = 30061,
	--[[
	Old storages
	Over time, this will be dropped and replaced by the table above
	]]
	DeeplingsWorldChange = {
		-- Reserved storage from 50000 - 50009
		Questline = 50000,
		FirstStage = 50001,
		SecondStage = 50002,
		ThirdStage = 50003,
		Crystal = 50004,
	},
	DeeplingBosses = {
		-- Reserved storage from 50075 - 50079
		Jaul = 50075,
		Tanjis = 50076,
		Obujos = 50077,
		DeeplingStatus = 50078,
	},
	HeroRathleton = {
		-- Reserved storage from 50400 - 50419
		QuestLine = 50400,
		VotesCasted = 50401,
		Rank = 50402,
		AccessDoor = 50403,
		AccessTeleport1 = 50404,
		AccessTeleport2 = 50405,
		AccessTeleport3 = 50406,
	},
	SweetyCyclops = {
		-- Reserved storage from 50520 - 50529
		AmuletTimer = 50520,
		AmuletStatus = 50521,
	},
	OutfitQuest = {
		-- Reserved storage from 50960 - 51039
		-- Until all outfit quests are completed
		DefaultStart = 50960,
		Ref = 50961,
		RoyalCostumeOutfit = 51026,
	},
	TheHuntForTheSeaSerpent = {
		-- Reserved storage from 51410 - 51419
	},
	BanutaSecretTunnel = {
		-- Reserved storage from 51680 - 51689
		DeeperBanutaShortcut = 51680,
	},
	HorestisTomb = {
		-- Reserved storage from 52020 - 52029
		JarFloor1 = 52020,
		JarFloor2 = 52021,
		JarFloor3 = 52022,
		JarFloor4 = 52023,
		JarFloor5 = 52024,
	},
	Diapason = {
		-- Reserved storage from 52120 - 52129
		Lyre = 52120,
		LyreTimer = 52121,
		Edala = 52122,
		EdalaTimer = 52123,
	},
	HallsOfHope = {
		-- Reserved storage from 52200 - 52219
		Questline = 52200,
		Reward1 = 52201,
		Reward2 = 52202,
		Reward3 = 52203,
		Reward4 = 52204,
		Reward5 = 52205,
	},
	InsectoidCell = {
		-- Reserved storage from 52220 - 52249
		Questline = 52220,
		Reward1 = 52221,
		Reward2 = 52222,
		Reward3 = 52223,
		Reward4 = 52224,
		Reward5 = 52225,
		Reward6 = 52226,
		Reward7 = 52227,
		Reward8 = 52228,
		Reward9 = 52229,
		Reward10 = 52230,
		Reward11 = 52231,
		Reward12 = 52232,
		Reward13 = 52233,
		Reward14 = 52234,
		Reward15 = 52235,
		Reward16 = 52236,
	},
	Dawnport = {
		-- Reserved storage from 52250 - 52289
		-- Reward items storages
		SorcererHealthPotion = 52251,
		SorcererManaPotion = 52252,
		SorcererLightestMissile = 52253,
		SorcererLightStoneShower = 52254,
		SorcererMeat = 52255,
		DruidHealthPotion = 52256,
		DruidManaPotion = 52257,
		DruidLightestMissile = 52258,
		DruidLightStoneShower = 52259,
		DruidMeat = 52260,
		PaladinHealthPotion = 52261,
		PaladinManaPotion = 52262,
		PaladinLightestMissile = 52263,
		PaladinLightStoneShower = 52264,
		PaladinMeat = 52265,
		KnightHealthPotion = 52266,
		KnightManaPotion = 52267,
		KnightMeat = 52268,
		Sorcerer = 52269,
		Druid = 52270,
		Paladin = 52271,
		Knight = 52272,
		DoorVocation = 52273,
		DoorVocationFinish = 52274,
		ChestRoomFinish = 52275,
		Tutorial = 52276,
		MessageStair = 52277,
		Lever = 52278,
		Mainland = 52279,
		MonkHealthPotion = 52280,
		MonkManaPotion = 52281,
		MonkLightestMissile = 52282,
		MonkLightStoneShower = 52283,
		MonkMeat = 52284,
		Monk = 52285,
	},
	TheMummysCurse = {
		-- Reserved storage from 52350 - 52359
		Time1 = 52351,
		Time2 = 52352,
		Time3 = 52353,
		Time4 = 52354,
	},
	TheOrderOfTheLion = {
		-- Reserved storage 52360-52395 (TheRookieGuard)
		-- Reserved storage 52396-52410 (TheOrderOfTheLion)
		Drume = {
			Commander = 52396, -- Global
		},
	},
	-- News quest development
	-- These new structure will reserve ranges for each version. Please use accordingly.
	-- New storages
	Quest = {
		Key = {
			ID0010 = 103,
			ID0808 = 808,
			ID0909 = 909,
			ID3001 = 3001,
			ID3002 = 3002,
			ID3003 = 3003,
			ID3004 = 3004,
			ID3005 = 3005,
			ID3006 = 3006,
			ID3007 = 3007,
			ID3008 = 3008,
			ID3012 = 3012,
			ID3142 = 3142,
			ID3301 = 3301,
			ID3302 = 3302,
			ID3303 = 3303,
			ID3304 = 3304,
			ID3520 = 3520,
			ID3600 = 3600,
			ID3610 = 3610,
			ID3620 = 3620,
			ID3666 = 3666,
			ID3667 = 3667,
			ID3700 = 3700,
			ID3702 = 3702,
			ID3800 = 3800,
			ID3801 = 3801,
			ID3802 = 3802,
			ID3899 = 3899,
			ID3940 = 3940,
			ID3980 = 3980,
			ID4055 = 4055,
			ID4502 = 4502,
			ID4601 = 4601,
			ID4603 = 4603,
			ID5010 = 5010,
			ID6010 = 6010,
		},
		-- Start of quests per version
		-- Use the reserved storage keys accordingly
		KeysUpdate = 39999,
		U5_0 = { -- update 5.0 - Reserved Storages 40000
			DeeperFibulaKey = 40000,
		},
		PreU6_0 = { -- update pre-6.0 - Reserved Storages 40001 - 40020
			OrnamentedShield = {
				Rewards = {
					OrnamentedShield = 40006,
				},
			},
		},
		U6_1 = { -- update 6.1 - Reserved Storages 40031 - 40050
			EmperorsCookies = {
				Rewards = {
					Cookies = 40031,
				},
			},
			OrcFortress = {
				Rewards = {
					KnightAxe = 40033,
					KnightArmor = 40034,
					FireSword = 40035,
				},
			},
			Panpipe = {
				Rewards = {
					Panpipe = 40036,
				},
			},
		},
		U6_2 = { -- update 6.2 - Reserved Storages 40051 - 40070
			Draconia = {
				Rewards = {
					BagWithWeapons = 40051,
					BagWithAmulets = 40052,
				},
			},
		},
		U6_4 = { -- update 6.4 - Reserved Storages 40071 - 40110
			BerserkerTreasure = {
				Rewards = {
					WhitePearls = 40074,
				},
			},
			DemonHelmet = {
				Rewards = {
					SteelBoots = 40076,
					DemonHelmet = 40077,
					DemonShield = 40078,
				},
			},
			OutlawCampQuest = 40079,
		},
		U7_1 = { -- update 7.1 - Reserved Storages 40121 - 40140
			DragonTower = {
				Rewards = {
					Backpack1 = 40123,
					Backpack2 = 40124,
				},
			},
		},
		U7_2 = { -- update 7.2 - Reserved Storages 40141 - 40200
			Behemoth = {
				Bag = 10061,
				GuardianHalberd = 10062,
				DemonShield = 10063,
				GoldenArmor = 10064,
			},
			ParchmentRoom = {
				Bag = 10065,
			},
			TheQueenOfTheBanshees = {
				Reward = {
					StoneSkinAmulet = 10066,
					StealthRing = 10067,
					TowerShield = 10068,
					GiantSword = 10069,
					BootsOfHaste = 10070,
					PlatinumCoin = 10071,
				},
				QuestLine = 10072,
				FirstSeal = 10073,
				FirstSealDoor = 10074,
				SecondSeal = 10075,
				SecondSealDoor = 10076,
				ThirdSeal = 10077,
				ThirdSealDoor = 10078,
				ThirdSealWarlocks = 10079,
				FourthSeal = 10080,
				FourthSealDoor = 10081,
				FifthSeal = 10082,
				FifthSealDoor = 10083,
				FifthSealTile = 10084,
				SixthSeal = 10085,
				SixthSealDoor = 10086,
				LastSeal = 10087,
				LastSealDoor = 10088,
				BansheeDoor = 10089,
				FinalBattle = 10090,
			},
		},
		U7_24 = { -- update 7.24 - Reserved Storages 40201 - 40350
			FamilyBrooch = {
				Brooch = 9000,
			},
			MadMageRoom = {
				QuestLine = 10095,
				APrisoner = 10096,
			},
			TheAnnihilator = {
				Reward = 10102,
			},
			TheParadoxTower = {
				QuestLine = 10103,
				TheFearedHugo = 10104,
				FirstParadoxAcess = 10105,
				FavoriteColour = 10106,
				Mathemagics = 10107,
				Reward = {
					Egg = 10108,
					Gold = 10109,
					Talon = 10110,
					Wand = 10111,
				},
			},
			ThePostmanMissions = {
				Mission01 = 10112,
				Mission02 = 10113,
				Mission03 = 10114,
				Mission04 = 10115,
				Mission05 = 10116,
				Mission06 = 10117,
				Mission07 = 10118,
				Mission08 = 10119,
				Mission09 = 10120,
				Mission10 = 10121,
				Rank = 10122,
				Door = 10123,
				TravelCarlin = 10124,
				TravelEdron = 10125,
				TravelVenore = 10126,
				TravelCormaya = 10127,
				MeasurementsBenjamin = 10128,
				MeasurementsKroox = 10129,
				MeasurementsDove = 10130,
				MeasurementsLiane = 10131,
				MeasurementsChrystal = 10132,
				MeasurementsOlrik = 10133,
			},
			TheWhiteRavenMonastery = {
				QuestLog = 10134,
				Passage = 10135,
				Diary = 10136,
				Door = 10137,
			},
			VoodooDoll = {},
		},
		U7_3 = { -- update 7.3 - Reserved Storages 40351 - 40400
			TheMedusaQuest = 40351,
			SerpentineTower = {
				WhitePearl = 40352,
			},
		},
		U7_4 = { -- update 7.4 - Reserved Storages 40401 - 40600
			TheAncientTombs = {
				DefaultStart = 40401,
				VashresamunInstruments = 40402,
				VashresamunsDoor = 40403,
				MorguthisBlueFlameStorage1 = 40404,
				MorguthisBlueFlameStorage2 = 40405,
				MorguthisBlueFlameStorage3 = 40406,
				MorguthisBlueFlameStorage4 = 40407,
				MorguthisBlueFlameStorage5 = 40408,
				MorguthisBlueFlameStorage6 = 40409,
				MorguthisBlueFlameStorage7 = 40410,
				OmrucsTreasure = 40411,
				ThalasTreasure = 40412,
				DiphtrahsTreasure = 40413,
				MahrdisTreasure = 40414,
				VashresamunsTreasure = 40415,
				MorguthisTreasure = 40416,
				RahemosTreasure = 40417,
				ThalasSwitchesGlobalStorage = 40418,
				DiprathSwitchesGlobalStorage = 40419,
				AshmunrahSwitchesGlobalStorage = 40420,
				Diprath_sign1 = 40421,
				Diprath_sign2 = 40422,
				Diprath_sign3 = 40423,
				Diprath_sign4 = 40424,
				Diprath_sign5 = 40425,
				Diprath_sign6 = 40426,
				Diprath_sign7 = 40427,
				Diprath_sign8 = 40428,
			},
			DjinnWar = {
				Factions = 40429,
				-- Reserved storage from 50620 - 50649
				Faction = {
					Greeting = 40430,
					MaridDoor = 40431,
					EfreetDoor = 40432,
				},
				RecievedLamp = 40433,
				-- Blue djinn
				MaridFaction = {
					Start = 40434,
					Mission01 = 40435,
					Mission02 = 40436,
					RataMari = 40437,
					Mission03 = 40438,
					DoorToLamp = 40439,
					DoorToEfreetTerritory = 40440,
				},
				-- Green djinn
				EfreetFaction = {
					Start = 40441,
					Mission01 = 40442,
					Mission02 = 40443,
					Mission03 = 40444,
					DoorToLamp = 40445,
					DoorToMaridTerritory = 40446,
				},
			},
		},
		U7_5 = { -- update 7.5 - Reserved Storages 40601 - 40610
			ElephantTusk = 40601,
			SamsOldBackpack = {
				SamsOldBackpackNpc = 40602,
				SamsOldBackpackDoor = 40603,
			},
		},
		U7_6 = { -- update 7.6 - Reserved Storages 40611 - 40760
			HydraEggQuest = 40611,
			TheApeCity = {
				Started = 40612,
				Questline = 40613,
				DworcDoor = 40614,
				ChorDoor = 40615,
				ParchmentDecyphering = 40616,
				FibulaDoor = 40617,
				WitchesCapSpot = 40618,
				CasksDoor = 40619,
				Casks = 40620,
				HolyApeHair = 40621,
				SnakeDestroyer = 40622,
				ShamanOutfit = 40623,
				TheLargeAmphoras1 = 40624,
				TheLargeAmphoras2 = 40625,
				TheLargeAmphoras3 = 40626,
				TheLargeAmphoras4 = 40627,
				TheLargeAmphorasCooldown = 40628,
			},
			ExplorerSociety = {
				QuestLine = 40629,
				SpectralStone = 40630,
				JoiningTheExplorers = 40631,
				TheIceDelivery = 40632,
				TheButterflyHunt = 40633,
				ThePlantCollection = 40634,
				TheLizardUrn = 40635,
				TheBonelordSecret = 40636,
				TheOrcPowder = 40637,
				CalassaQuest = 40638,
				TheMemoryStone = 40639,
				TheRuneWritings = 40640,
				TheEctoplasm = 40641,
				TheSpectralDress = 40642,
				TheSpectralStone = 40643,
				TheAstralPortals = 40644,
				TheIslandofDragons = 40645,
				TheIceMusic = 40646,
				BansheeDoor = 40647,
				BonelordsDoor = 40648,
				CalassaDoor = 40649,
				MemoryStoneDoor = 40650,
				ElvenDoor = 40651,
				OrcDoor = 40652,
				ChorurnDoor = 40653,
				DwacatraDoor = 40654,
				FamilyBroochDoor = 40655,
				TheElvenPoetry = 40656,
				SpectralStoneDoor = 40657,
				IceMusicDoor = 40658,
				ExplorerBrooch = 40659,
				SkullOfRatha = {
					Bag1 = 40660,
					Bag2 = 40661,
				},
				GiantSmithHammer = {
					Talon = 40662,
					Hammer = 40663,
					GoldCoin = 40664,
				},
				Books = {
					Cyclops = 40665,
					Hengis = 40666,
				},
			},
			OldParchment = 40667,
			WhisperMoss = 40668,
		},
		U7_8 = { -- update 7.8 - Reserved Storages 40761 - 41000
			AssassinOutfits = {
				AssassinBaseOutfit = 40761,
				AssassinFirstAddon = 40762,
				AssassinSecondAddon = 40763,
			},
			BarbarianOutfits = {
				BarbarianAddon = 40764,
				BarbarianAddonWaitTimer = 40765,
			},
			BeggarOutfits = {
				BeggarOutfit = 40766,
				BeggarOutfitTimer = 40767,
				BeggarFirstAddonDoor = 40768,
				BeggarSecondAddon = 40769,
				BeggarOutfitTimerAddon = 40770,
			},
			CitizenOutfitsRook = {
				MissionHatRook = 40771,
				AddonHatRook = 40772,
				MissionBackpackRook = 40773,
				AddonBackpackRook = 40774,
				AddonBackpackRookTimer = 40775,
			},
			CitizenOutfits = {
				MissionHat = 40776,
				AddonHat = 40777,
				MissionBackpack = 40778,
				AddonBackpack = 40779,
				AddonBackpackTimer = 40780,
			},
			DruidOutfitsRook = {
				DruidBodyAddonRook = 40781,
			},
			DruidOutfits = {
				DruidHatAddon = 40782,
				DruidBodyAddon = 40783,
				DruidAmuletDoor = 40784,
				GriffinclawFlower = 40785,
				CeironsWaterskin = 40786,
				WolfToothChain = 40787,
			},
			HunterOutfits = {
				HunterMusicSheet01 = 40788,
				HunterMusicSheet02 = 40789,
				HunterMusicSheet03 = 40790,
				HunterMusicSheet04 = 40791,
				HunterBodyAddon = 40792,
				HunterHatAddon = 40793,
				Hunter = {
					AddonGlove = 40794,
					AddonHat = 40795,
				},
				ElaneCrossbow = 40796,
			},
			KnightOutfits = {
				AddonSword = 40797,
				MissionHelmet = 40798,
				AddonHelmet = 40799,
				AddonHelmetTimer = 40800,
				RamsaysHelmetDoor = 40801,
				RamsaysHelmetChest = 40802,
			},
			MageAndSummonerOutfits = {
				AddonWand = 40803,
				AddonBelt = 40804,
				MissionHatCloak = 40805,
				AddonHatCloak = 40806,
				AddonWandTimer = 40807,
			},
			MarlinTrophy = 40808,
			NoblemanOutfits = {
				NoblemanFirstAddon = 40809,
				NoblemanSecondAddon = 40810,
			},
			ObsidianKnife = 40811,
			OrientalOutfits = {
				FirstOrientalAddon = 40812,
				SecondOrientalAddon = 40813,
				OrientalDoor = 40814,
				CoralComb = 40815,
			},
			PirateOutfits = {
				PirateBaseOutfit = 40816,
				PirateSabreAddon = 40817,
				PirateHatAddon = 40818,
			},
			ShamanOutfits = {
				AddonStaffMask = 40819,
				MissionStaff = 40820,
				MissionMask = 40821,
			},
			FriendsAndTraders = {
				DefaultStart = 40822,
				TheSweatyCyclops = 40823,
				TheMermaidMarina = 40824,
				TheBlessedStake = 40825,
				TheBlessedStakeWaitTime = 40826,
			},
			TheShatteredIsles = {
				DefaultStart = 40827,
				TheGovernorDaughter = 40828,
				TheErrand = 40829,
				AccessToMeriana = 40830,
				APoemForTheMermaid = 40831,
				ADjinnInLove = 40832,
				AccessToLagunaIsland = 40833,
				AccessToGoroma = 40834,
				Shipwrecked = 40835,
				DragahsSpellbook = 40836,
				TheCounterspell = 40837,
				ReputationInSabrehaven = 40838,
				RaysMission1 = 40839,
				RaysMission2 = 40840,
				RaysMission3 = 40841,
				RaysMission4 = 40842,
				AccessToNargor = 40843,
				TortoiseEggNargorDoor = 40844,
				TortoiseEggNargorTime = 40845,
				YavernDoor = 40846,
				TavernMap1 = 40847,
				TavernMap2 = 40848,
				TavernMap3 = 40849,
			},
			WarriorOutfits = {
				WarriorShoulderAddon = 40850,
				WarriorSwordAddon = 40851,
				WarriorShoulderTimer = 40852,
			},
			WizardOutfits = 40853,
		},
		U7_9 = { -- update 7.9 - Reserved Storages 41001 - 41150
			DreamersChallenge = {
				LeverNightmare1 = 41001,
				LeverNightmare2 = 41002,
				LeverNightmare3 = 41003,
				LeverBrotherhood1 = 41004,
				LeverBrotherhood2 = 41005,
				LeverBrotherhood3 = 41006,
				TicTac = 41007,
				BPLongSword = 41008,
				ChestBook = 41009,
				ChestsWine = 41010,
				Chests3SmallDiamond = 41011,
			},
			NightmareOutfits = {
				Outfits = 41012,
				Door = 41013,
				KnightwatchTowerDoor = 41014,
			},
			BrotherhoodOutfits = {
				Outfits = 41015,
				Door = 41016,
			},
			ThePitsOfInferno = {
				ShortcutHubDoor = 41017,
				ShortcutLeverDoor = 41018,
				Pumin = 41019,
				ThroneInfernatil = 41020,
				ThroneTafariel = 41021,
				ThroneVerminor = 41022,
				ThroneApocalypse = 41023,
				ThroneBazir = 41024,
				ThroneAshfalor = 41025,
				ThronePumin = 41026,
				ChestTible = 41027,
				CorpseBook = 41028,
				CorpsePirateBP = 41029,
				RewardChestBP = 41030,
				RewardChestPlatinumCoins = 41031,
				RewardChestFrozenStarlight = 41032,
				RewardChestStuffed = 41033,
				RewardChestSoftBoots = 41034,
				RewardChestStaffAvengerArbalest = 41035,
			},
		},
		U8_0 = { -- update 8.0 - Reserved Storages 41151 - 41350
			BarbarianArena = {
				Arena = 41151,
				PitDoor = 41152,
				QuestLogGreenhorn = 41153,
				QuestLogScrapper = 41154,
				QuestLogWarlord = 41155,
				RewardGreenhorn = 41156,
				RewardGreenhornWeapons = 41157,
				RewardGreenhornBP = 41158,
				RewardGreenhornPresent = 41159,
				RewardScrapper = 41160,
				RewardScrapperWeapons = 41161,
				RewardScrapperBP = 41162,
				RewardScrapperPresent = 41163,
				RewardWarlord = 41164,
				RewardWarlordWeapons = 41165,
				RewardWarlordBP = 41166,
				RewardWarlordPresent = 41167,
				TrophyGreenhorn = 41168,
				TrophyScrapper = 41169,
				TrophyWarlord = 41170,
				GreenhornDoor = 41171,
				ScrapperDoor = 41172,
				WarlordDoor = 41173,
			},
			BarbarianTest = {
				Questline = 41174,
				Mission01 = 41175,
				Mission02 = 41176,
				Mission03 = 41177,
				MeadTotalSips = 41178,
				MeadSuccessSips = 41179,
			},
			FishingBox = 41180,
			ShardsofAncientWinters = {
				Inukaya = 41271,
				Tyrsung = 41272,
				Okolnir = 41273,
				Helheim = 41274,
				FormorgarMines = 41275,
			},
			TheIceIslands = {
				Questline = 41276,
				Mission01 = 41277, -- Befriending the Musher
				Mission02 = 41278, -- Nibelor 1: Breaking the Ice
				Mission03 = 41279, -- Nibelor 2: Ecological Terrorism
				Mission04 = 41280, -- Nibelor 3: Artful Sabotage
				Mission05 = 41281, -- Nibelor 4: Berserk Brewery
				Mission06 = 41282, -- Nibelor 5: Cure the Dogs
				Mission07 = 41283, -- The Secret of Helheim
				Mission08 = 41284, -- The Contact
				Mission09 = 41285, -- Formorgar Mines 1: The Mission
				Mission10 = 41286, -- Formorgar Mines 2: Ghostwhisperer
				Mission11 = 41287, -- Formorgar Mines 3: The Secret
				Mission12 = 41288, -- Formorgar Mines 4: Retaliation
				PaintSeal = 41289,
				SulphurLava = 41290,
				SporesMushroom = 41291,
				FrostbiteHerb = 41292,
				FlowerCactus = 41293,
				FlowerBush = 41294,
				MemoryCrystal = 41295,
				Obelisk01 = 41296,
				Obelisk02 = 41297,
				Obelisk03 = 41298,
				Obelisk04 = 41299,
				yakchalDoor = 41300,
				HuskyKill = 41301,
				HuskyKillStatus = 41302,
				FormorgarMinesDoor = 41303,
				FormorgarGlacierSkeleton = 41304,
				FormorgarGlacierChest = 41305,
				NorsemanOutfit = 41306,
				NoblemanFirstAddon = 41307,
				NoblemanSecondAddon = 41308,
				FormorgarMinesHoistSkeleton = 41309,
				FormorgarMinesHoistChest = 41310,
				PickAmount = 41311,
			},
		},
		U8_1 = { -- update 8.1 - Reserved Storages 41351 - 41650
			-- FAMILY: Kissing a Pig Quest (lib/others/family_kissing_pig.lua; upstream empty). Keys from the free U8_5 block 42232-42550
			KissingAPig = {
				Questline = 42232, -- 1 first kiss to the pig, 2 finished
				Hoggle = 42233, -- 1 garden job taken (gate opens), 2 lawn mowing learnt, 3 paid
				Caramellia = 42234, -- 1 reminded of "true love never dies"
				Elvith = 42235, -- 1 asked for a poem, 2 poem given
				Lynda = 42236, -- 1 ice cream given
				Zebron = 42237, -- 1 three dice games won in a row
				Grothmok = 42238, -- 1 Budrik's permission (sealed door)
				DwarvenGhost = 42239, -- 1 favour asked, 2 beard burnt, 3 secrets told
				ToothlessTim = 42240, -- 1 kissed
				FirlefanzDoor = 42241, -- 1 the farm basement door opens
				FirlefanzChest = 42242, -- 1 Firlefanz taken
			},
			KosheiTheDeathless = {
				RewardDoor = 41351,
				KosheiTheDeathlessLegs = 41352,
				KosheiTheDeathlessGold = 41353,
				KosheiTheDeathlessPlatinum = 41354,
				KosheiAmuletPart1 = 41355,
				KosheiAmuletPart2 = 41356,
				KosheiAmuletPart3 = 41357,
				KosheiAmuletPart4 = 41358,
			},
			RestInHallowedGround = {
				Questline = 41400,
				HolyWater = 41401,
				Graves = {
					Grave1 = 41402,
					Grave2 = 41403,
					Grave3 = 41404,
					Grave4 = 41405,
					Grave5 = 41406,
					Grave6 = 41407,
					Grave7 = 41408,
					Grave8 = 41409,
					Grave9 = 41410,
					Grave10 = 41411,
					Grave11 = 41412,
					Grave12 = 41413,
					Grave13 = 41414,
					Grave14 = 41415,
					Grave15 = 41416,
					Grave16 = 41417,
				},
			},
			SecretService = {
				Quest = 41440,
				TBIMission01 = 41441,
				AVINMission01 = 41442,
				CGBMission01 = 41443,
				TBIMission02 = 41444,
				AVINMission02 = 41445,
				CGBMission02 = 41446,
				TBIMission03 = 41447,
				AVINMission03 = 41448,
				CGBMission03 = 41449,
				TBIMission04 = 41450,
				AVINMission04 = 41451,
				CGBMission04 = 41452,
				TBIMission05 = 41453,
				AVINMission05 = 41454,
				CGBMission05 = 41455,
				TBIMission06 = 41456,
				AVINMission06 = 41457,
				CGBMission06 = 41458,
				Mission07 = 41459,
				RottenTree = 41460,
				AHX17L89 = 41461,
				FamilySignetRing = 41462,
				MagicSpellbook = 41463,
				BuildingPlans = 41464,
				SuspiciousDocuments = 41465,
				Book = 41466,
				RottenHeartOfTree = 41467,
				LotteryTicket = 41468,
				PoemScroll = 41469,
				IntelligenceReports = 41470,
			},
			StrongPotions = {
				Reward = 41471,
			},
			TibiaTales = {
				DefaultStart = 41472,
				UltimateBoozeQuest = 41473,
				AgainstTheSpiderCult = 41474,
				AritosTask = 41475,
				ToAppeaseTheMightyQuest = 41476,
				IntoTheBonePit = 41477,
				TheExterminator = 41478,
				AritosTaskDoor = 41479,
			},
			TheTravellingTrader = {
				Mission01 = 41480,
				Mission02 = 41481,
				Mission03 = 41482,
				Mission04 = 41483,
				Mission05 = 41484,
				Mission06 = 41485,
				Mission07 = 41486,
			},
			ToBlindTheEnemy = {
				Questline = 41487,
				DwarvenShield = 41488,
				MorningStar = 41489,
				BP1 = 41490,
				BP2 = 41491,
			},
			ToOutfoxAFoxQuest = {
				Questline = 41492,
				MiningHelmet = 41493,
			},
			TowerDefenceQuest = {
				Questline = 41494,
				Door = 41495,
			},
			WaterfallQuest = 41496,
			WhatAFoolishQuest = {
				Questline = 41500,
				Mission1 = 41501,
				Mission2 = 41502,
				Mission3 = 41503,
				Mission4 = 41504,
				Mission5 = 41505,
				Mission6 = 41506,
				Mission7 = 41507,
				Mission8 = 41508,
				Mission9 = 41509,
				Mission10 = 41510,
				Mission11 = 41511,
				PieBuying = 41512,
				PieBoxTimer = 41513,
				TriangleTowerDoor = 41514,
				EmperorBeardShave = 41515,
				JesterOutfit = 41516,
				WhoopeeCushion = 41517,
				QueenEloiseCatDoor = 41518,
				CatBasket = 41519,
				ScaredCarina = 41520,
				InflammableSulphur = 41521,
				SpecialLeaves = 41522,
				Cigar = 41523,
				Contract = 41524,
				CookieDelivery = {
					SimonTheBeggar = 41525,
					Markwin = 41526,
					Ariella = 41527,
					Hairycles = 41528,
					Djinn = 41529,
					AvarTar = 41530,
					OrcKing = 41531,
					Lorbas = 41532,
					Wyda = 41533,
					Hjaern = 41534,
				},
				OldWornCloth = 41535,
				LostDisguise = 41536,
				ScaredKazzan = 41537,
				MagicalWatch = 41538,
				BagBookKnife = 41539,
			},
		},
		U8_2 = { -- update 8.2 - Reserved Storages 41651 - 41900
			ElementalSpheres = {
				QuestLine = 41651,
				BossStorage = 41652,
				MachineGemCount = 41653,
				BossRoom = 41654,
				KnightBoss = 41655,
				SorcererBoss = 41656,
				PaladinBoss = 41657,
				DruidBoss = 41658,
				Machine1 = 41659,
				Machine2 = 41660,
				Machine3 = 41661,
				Machine4 = 41662,
			},
			-- FAMILY: Machinery of War Quest (2026-11-24; lib/others/family_machinery_of_war.lua). Upstream left it
			-- empty; 41663-41669 are free numbers of this 8.2 block.
			MachineryOfWar = {
				Rank = 41663, -- quest log "Orc War Rank": 1 started, 2 henchman, 3 mercenary, 4 orc butcher, 5 war hero
				Achievements = 41664, -- achievements reported to Baxter
				Pending = 41665, -- achievements done, not yet reported
				Repairs = 41666, -- outpost rounds repaired towards the next achievement (two = one)
				Plans = 41667, -- 1 asked for the war plans, 2 read them
				PlansTime = 41668, -- time the last war plans were reported
			},
			TheBeginningQuest = {
				TutorialHintsStorage = 41670,
				SantiagoNpcGreetStorage = 41671,
				SantiagoQuestLog = 41672,
				ZirellaNpcGreetStorage = 41673,
				ZirellaQuestLog = 41674,
				CarlosNpcTradeStorage = 41675,
				CarlosNpcGreetStorage = 41676,
				CarlosQuestLog = 41677,
			},
			TheDemonOak = {
				Done = 41678,
				Progress = 41679,
				Squares = 41680,
				AxeBlowsBird = 41681,
				AxeBlowsLeft = 41682,
				AxeBlowsRight = 41683,
				AxeBlowsFace = 41684,
			},
			TheHuntForTheSeaSerpent = {
				QuestLine = 41685,
				SuccessSwitch = 41686,
				Bait = 41687,
				Direction = 41688,
				Access = 41689,
				FishForASerpent = 41690,
			},
			TheInquisitionQuest = {
				Questline = 41691,
				Mission01 = 41692,
				Mission02 = 41693,
				Mission03 = 41694,
				Mission04 = 41695,
				Mission05 = 41696,
				Mission06 = 41697,
				Mission07 = 41698,
				RewardDoor = 41699,
				GrofGuard = 41700,
				KulagGuard = 41701,
				MilesGuard = 41702,
				TimGuard = 41703,
				WalterGuard = 41704,
				StorkusVampiredust = 41705,
				EnterTeleport = 41706,
				Reward = 41707,
				RewardRoomText = 41708,
				WitchesGrimoire = 41709,
			},
			TheThievesGuildQuest = {
				Questline = 41710,
				Mission01 = 41711,
				Mission02 = 41712,
				Mission03 = 41713,
				Mission04 = 41714,
				Mission05 = 41715,
				Mission06 = 41716,
				Mission07 = 41717,
				Mission08 = 41718,
				Door = 41719,
				Reward = 41720,
				TheatreScript = 41721,
				RewardOasis = 41722,
				RewardBook = 41723,
				GoldenGoblet = 41724,
				CompromisingLetter = 41725,
				RewardEnd = 41726,
				StealFromThieves = 41727,
			},
			TrollSabotageQuest = {
				Questline = 41728,
				JumpTimer = 41729,
			},
			VampireHunterQuest = {
				Rank = 41730,
				Door = 41731,
				BloodSkull = 41732,
			},
			TheMutatedPumpkin = {
				Skinned = 41733,
			},
		},
		U8_4 = { -- update 8.4 - Reserved Storages 41901 - 42145
			BloodBrothers = {
				QuestLine = 41901,
				Mission01 = 41902,
				-- unused GarlicBread = 41903,
				Mission02 = 41904,
				Cookies = {
					Serafin = 41905,
					Lisander = 41906,
					Ortheus = 41907,
					Maris = 41908,
					Armenius = 41909,
				},
				Mission03 = 41910,
				Mission04 = 41911,
				VengothAccess = 41912,
			},
			InServiceOfYalahar = {
				TheWayToYalahar = 41950,
				Questline = 41951,
				Mission01 = 41952,
				Mission02 = 41953,
				Mission03 = 41954,
				Mission04 = 41955,
				Mission05 = 41956,
				Mission06 = 41957,
				Mission07 = 41958,
				Mission08 = 41959,
				Mission09 = 41960,
				Mission10 = 41961,
				SewerPipe01 = 41962,
				SewerPipe02 = 41963,
				SewerPipe03 = 41964,
				SewerPipe04 = 41965,
				DiseasedDan = 41966,
				DiseasedBill = 41967,
				DiseasedFred = 41968,
				AlchemistFormula = 41969,
				BadSide = 41970,
				GoodSide = 41971,
				MrWestDoor = 41972,
				MrWestStatus = 41973,
				TamerinStatus = 41974,
				MorikSummon = 41975,
				QuaraState = 41976,
				QuaraSplasher = 41977,
				QuaraSharptooth = 41978,
				QuaraInky = 41979,
				MatrixState = 41980,
				SideDecision = 41981,
				MatrixReward = 41982,
				NotesPalimuth = 41983,
				NotesAzerus = 41984,
				DoorToAzerus = 41985,
				DoorToBog = 41986,
				DoorToLastFight = 41987,
				DoorToMatrix = 41988,
				DoorToQuara = 41989,
				DoorToReward = 41990,
				LastFight = 41991,
				WarGolemsMachine1 = 41992,
				WarGolemsMachine2 = 41993,
				SearoutesAroundYalahar = {
					TownsCounter = 41994,
					AbDendriel = 41995,
					Darashia = 41996,
					Venore = 41997,
					Ankrahmun = 41998,
					PortHope = 41999,
					Thais = 42000,
					LibertyBay = 42001,
					Carlin = 42002,
				},
			},
			TheHiddenCityOfBeregar = {
				DefaultStart = 42003,
				WayToBeregar = 42004,
				OreWagon = 42005,
				GoingDown = 42006,
				JusticeForAll = 42007,
				GearWheel = 42008,
				SweetAsChocolateCake = 42009,
				RoyalRescue = 42010,
				TheGoodGuard = 42011,
				PythiusTheRotten = 42012,
				DoorNorthMine = 42013,
				DoorWestMine = 42014,
				DoorSouthMine = 42015,
				BrownMushrooms = 42016,
				TunnellingGuide = 42017,
				CorpseGoldIngot = 42018,
				CorpseSmallTopazes = 42019,
				CorpseRustedArmor = 42020,
				PrisonCellKey = 42021,
				BPTheUndeathStare = 42022,
				FirewalkerBoots = 42023,
			},
			TopOfTheCity = {},
		},
		U8_5 = { -- update 8.5 - Reserved Storages 42146 - 42550
			DarashiaDragon = 42146,
			HotCuisineQuest = {
				QuestStart = 42147,
				CurrentDish = 42148,
				QuestLog = 42149,
				CookbookDoor = 42150,
				LastInteractionDate2 = 42151,
				LastInteractionDate3 = 42152,
				LastInteractionDate4 = 42153,
				LastInteractionDate5 = 42154,
				LastInteractionDate6 = 42155,
				LastInteractionDate7 = 42156,
				LastInteractionDate8 = 42157,
				LastInteractionDate9 = 42158,
				LastInteractionDate10 = 42159,
				LastInteractionDate11 = 42160,
				LastInteractionDate12 = 42161,
				LastInteractionDate13 = 42162,
				LastInteractionDate14 = 42163,
				LastInteractionDate15 = 42164,
				CookbookDoor2 = 42231, -- FAMILY: Cookbook II door after the Sweet Mangonaise Elixir (family_hot_cuisine.lua)
			},
			KillingInTheNameOf = {
				LugriNecromancers = 42165,
				BudrikMinos = 42166,
				MissionTiquandasRevenge = 42167,
				MissionDemodras = 42168,
				BossPoints = 42169,
				QuestLogEntry = 42170,
				PawAndFurRank = 42171,
				GreenDjinnTask = 42172,
				BlueDjinnTask = 42173,
				PirateTask = 42174,
				TrollTask = 42175,
				GoblinTask = 42176,
				RotwormTask = 42177,
				CyclopsTask = 42178,
				MonsterKillCount = {
					KillCount = 42179,
					-- Grizzly Adams
					CrocodileCount = 42180,
					BadgerCount = 42181,
					TarantulaCount = 42182,
					CarniphilasCount = 42183,
					StoneGolemCount = 42184,
					MammothCount = 42185,
					GnarlhoundCount = 42186,
					TerramiteCount = 42187,
					ApesCount = 42188,
					ThornbackTortoiseCount = 42189,
					GargoyleCount = 42190,
					IceGolemCount = 42191,
					QuaraScoutsCount = 42192,
					MutatedRatCount = 42193,
					AncientScarabCount = 42194,
					WyvernCount = 42195,
					LancerBeetleCount = 42196,
					WailingWidowCount = 42197,
					KillerCaimanCount = 42198,
					BonebeastCount = 42199,
					CrystalSpiderCount = 42200,
					MutatedTigerCount = 42201,
					UnderwaterQuarasCount = 42202,
					GiantSpiderCount = 42203,
					WerewolveCount = 42204,
					NightmareCount = 42205,
					HellspawnCount = 42206,
					HighClassLizardCount = 42207,
					StamporCount = 42208,
					BrimstoneBugCount = 42209,
					MutatedBatCount = 42210,
					HydraCount = 42211,
					SerpentSpawnCount = 42212,
					MedusaCount = 42213,
					BehemothCount = 42214,
					SeaSerpentsCount = 42215,
					HellhoundCount = 42216,
					GhastlyDragonCount = 42217,
					DrakenCount = 42218,
					DestroyerCount = 42219,
					UndeadDragonCount = 42220,
					DemonCount = 42221,
					-- Others
					GreenDjinnCount = 42222,
					BlueDjinnCount = 42223,
					PirateCount = 42224,
					MinotaurCount = 42225,
					NecromancerCount = 42226,
					TrollCount = 42227,
					GoblinCount = 42228,
					RotwormCount = 42229,
					CyclopsCount = 42230,
				},
				BossKillCount = {
					-- Grizzly Adams
					SnapperCount = 42350,
					HideCount = 42351,
					DeathbineCount = 42352,
					BloodtuskCount = 42353,
					ShardheadCount = 42354,
					EsmeraldaCount = 42355,
					FleshcrawlerCount = 42356,
					RibstrideCount = 42357,
					BloodwebCount = 42358,
					ThulCount = 42359,
					WidowCount = 42360,
					HemmingCount = 42361,
					TormentorCount = 42362,
					FlamebornCount = 42363,
					FazzrahCount = 42364,
					TromphonyteCount = 42365,
					ScuttlerCount = 42366,
					PayneCount = 42367,
					ManyCount = 42368,
					NoxiousCount = 42369,
					GorgoCount = 42370,
					StonecrackerCount = 42371,
					LeviathanCount = 42372,
					KerberosCount = 42373,
					EthershreckCount = 42374,
					PauperizerCount = 42375,
					BretzecutionerCount = 42376,
					ZanakephCount = 42377,
					TiquandasCount = 42378,
					DemodrasCount = 42379,
					-- Others
					NecropharusCount = 42380,
					FoxCount = 42381,
					PiratesCount = 42382,
					MerikhCount = 42383,
					FahimCount = 42384,
				},
				AltKillCount = {
					-- Grizzly Adams
					-- Apes
					KongraCount = 42450,
					MerlkinCount = 42451,
					SibangCount = 42452,
					-- Quara Scouts
					QuaraConstrictorScoutCount = 42453,
					QuaraHydromancerScoutCount = 42454,
					QuaramMntassinScoutCount = 42455,
					QuaraPincherScoutCount = 42456,
					QuaraPredatorScoutCount = 42457,
					-- Underwater Quara
					QuaraConstrictorCount = 42458,
					QuaraHydromancerCount = 42459,
					QuaraMantassinCount = 42460,
					QuaraPincherCount = 42461,
					QuaraPredatorCount = 42462,
					-- Nightmares
					NightmareCount = 42463,
					NightmareScionCount = 42464,
					-- High Class Lizards
					LizardChosenCount = 42465,
					LizardDragonPriestCount = 42466,
					LizardHighGuardCount = 42467,
					LizardLegionnaireCount = 42468,
					LizardZaogunCount = 42469,
					-- Sea Serpents
					SeaSerpentCount = 42470,
					YoungSeaSerpentCount = 42471,
					-- Drakens
					DrakenAbominationCount = 42472,
					DrakenEliteCount = 42473,
					DrakenSpellweaverCount = 42474,
					DrakenWarmasterCount = 42475,
					-- Others
					-- Minotaurs
					MinotaurCount = 42476,
					MinotaurGuardCount = 42477,
					MinotaurMageCount = 42478,
					MinotaurArcherCount = 42479,
					-- Necromancers and Priestesses
					NecromancerCount = 42480,
					PriestessCount = 42481,
					BloodPriestCount = 42482,
					BloodHandCount = 42483,
					ShadowPupilCount = 42484,
					-- Green Djinns or Efreets
					GreenDjinnCount = 42485,
					EfreetCount = 42486,
					-- Blue Djinns or Marids
					BlueDjinnCount = 42487,
					MaridCount = 42488,
					-- Pirates
					PirateMarauderCount = 42489,
					PirateCutthroadCount = 42490,
					PirateBuccaneerCount = 42491,
					PirateCorsairCount = 42492,
					-- Trolls
					TrollCount = 42493,
					TrollChampionCount = 42494,
					-- Goblins
					GoblinCount = 42495,
					GoblinScavengerCount = 42496,
					GoblinAssassinCount = 42497,
					-- Rotworms
					RotwormCount = 42498,
					CarrionWormnCount = 42499,
					-- Cyclops
					CyclopsCount = 42500,
					CyclopsDroneCount = 42501,
					CyclopsSmithCount = 42502,
				},
			},
			LoneMedusa = 42503,
			PilgrimageOfAshes = {},
			-- FAMILY: Shadows of Yalahar Quest (2026-11-27; lib/others/family_shadows_of_yalahar.lua); upstream left it empty.
			-- 42243-42268 are free numbers of this 8.5 block.
			ShadowsOfYalahar = {
				Mission = 42243, -- 2n-1 = mission n given, 2n = mission n reported, 26 = done
				Notes = 42244, -- bits: research notes (Milos, Cerdras, Boveas, Scutty, Dreadeye)
				Charges = 42245, -- bits: A, B, C delivered
				Charge = 42246, -- the charge carried (1 A ... 5 Y)
				Core = 42247, -- 1 = a cooled core waits in the dispenser
				Ritual = 42248, -- 1 = the ritual reconstructed
				Books = 42249, -- bits: books read in a row
				Headache = 42250, -- os.time() the headache ends
				Ingredients = 42251, -- bits: mission 10 ingredients delivered
				Ingredient = 42252, -- the ingredient asked for now
				Showered = 42253, -- 1 = took the electric shower
				Servant = 42254, -- Golem Servant repair progress
				ServantItem = 42255, -- the part he asked for
				ServantTime = 42256, -- os.time() it must be brought by
				Lift = 42257, -- 1 = the Fenrock lift repaired
				Ready = 42258, -- os.time() Telas is ready for mission 13
				Activated = 42259, -- 1 = pulled the golem lever
				Got = 42260, -- bits: blueprint, power core, stabilizer, head, wrench taken
				Door2 = 42261, -- quest doors of the mission rooms: set while open (FamilyShadowsYalahar.setStage)
				Door5 = 42262,
				Door6 = 42263,
				Door7 = 42264,
				Door8 = 42265,
				Door9 = 42266,
				Door10 = 42267,
				Door11 = 42268,
			},
			-- FAMILY: The Isle of Evil Quest (2026-11-27; lib/others/family_isle_of_evil.lua). Upstream left it empty;
			-- 42535-42541 are free numbers of this 8.5 block.
			TheIsleOfEvil = {
				Mission = 42535, -- 1 started ... 10 done (FamilyIsleOfEvil.advance); also the action id of the door west of Rapanaio
				Paper = 42536, -- 1 = the paper taken from the box west of Rapanaio
				Scutty = 42537, -- 1 worm task taken, 2 six carrion worms scared off, 3 machine crate given
				Worms = 42538, -- carrion worms scared off so far
				Penalty = 42539, -- 1 = hit a drilling worm, owes Scutty 500 gold
				Bosses = 42540, -- bits: boss corpses already used (Doctor Perhaps 1 ... Monstor 16)
				Mastermind = 42541, -- 1 = the Evil Mastermind's corpse used: no more boss items
			},
			TheLightbearer = {},
			-- FAMILY: The Scatterbrained Sorcerer Quest (2026-11-15; lib/others/family_sorcerer.lua). Upstream left it empty;
			-- 42510-42516 are free numbers of this 8.5 block. Details (swept furniture, bats, questionnaire...) are in player KV family-sorcerer.
			TheScatterbrainedSorcerer = {
				Questline = 42510, -- 1 = Eclesius' assistant
				Mission = 42511, -- missions 1-6, see FamilySorcerer.M
				Sweep = 42512, -- daily tasks: 0 free, 1 taken, 2 done (report it), 3 reported today, 4 failed today
				Polish = 42513,
				Feed = 42514,
				Exterminate = 42515,
				Prevent = 42516,
			},
			-- FAMILY: Treasure Hunt Quest (2026-11-24; lib/others/family_treasure_hunt.lua). Upstream left it empty;
			-- 42520-42550 are free numbers of this 8.5 block (42517 is a Scatterbrained Sorcerer action id).
			TreasureHunt = {
				Questline = 42520, -- quest log (Tibia Tales, "Treasure Hunt")
				State = 42521, -- main line: 4 top right part found (the dig spot closes), see FamilyTreasureHunt
				Decrypt = 42522, -- time Wyrdin took the encrypted text (0 = none or done)
				PoemDoor = 42523, -- the sealed door next to Wyrdin carries this number as action id
				Poem = 42524, -- 1 = poem taken from the chest
				Logbook = 42525, -- 1 = Klaus' logbook taken
				Pirates = 42526, -- bits: Klaus asked about Nutty Jack 1, Rapp Scallion 2, Captain Nathaniel 4
				BoatPart = 42527, -- 1 = lower left part taken from the boat
				NoodlesPart = 42528, -- 1 = lower right part taken at Mac Noodles
				RumTime = 42529, -- time the snake head got its rum (the bridge opens for 25 s)
				Guard = 42530, -- 1 = the Skeleton Guard heard "47"
				Parrots = 42531, -- 1 = Polly and Skip told the captain's age
				Telescope = 42532, -- 1 = bejeweled ship's telescope taken
				Ingots = 42533, -- 1 = gold ingots taken
				Left = 42534, -- 1 = left the treasure room (no way back, EN)
			},
		},
		U8_54 = { -- update 8.54 - Reserved Storages 42551 - 42950
			AnUneasyAlliance = {
				Questline = 42551,
				QuestDoor = 42552,
			}, -- 42551 - 42600
			ChildrenOfTheRevolution = {
				Questline = 42601,
				Mission00 = 42602, -- Prove Your Worzz!
				Mission01 = 42603,
				Mission02 = 42604,
				Mission03 = 42605,
				Mission04 = 42606,
				Mission05 = 42607,
				SpyBuilding01 = 42608,
				SpyBuilding02 = 42609,
				SpyBuilding03 = 42610,
				StrangeSymbols = 42611,
				teleportAccess = 42612,
				ChestTomeOfKnowledge1 = 42613,
				FlaskOfExtraGreasyOil = 42614,
				ChestTomeOfKnowledge2 = 42615,
			},
			SeaOfLight = {
				Questline = 42616,
				Mission1 = 42617,
				Mission2 = 42618,
				Mission3 = 42619,
				StudyTimer = 42620,
				LostMinesCrystal = 42621,
			},
			TheNewFrontier = { -- 42701 - 42750
				Questline = 42701,
				FarmineFirstTravel = 42702,
				Mission01 = 42703,
				Mission02 = {
					42704,
					Beaver1 = 42705,
					Beaver2 = 42706,
					Beaver3 = 42707,
				},
				Mission03 = 42708,
				Mission04 = 42709,
				Mission05 = {
					42710,
					KingTibianus = 42711,
					Leeland = 42712,
					Angus = 42713,
					Wyrdin = 42714,
					Telas = 42715,
					Humgolf = 42716,
					LeelandKeyword = 42841,
					AngusKeyword = 42842,
					WyrdinKeyword = 42843,
					TelasKeyword = 42844,
					HumgolfKeyword = 42845,
				},
				Mission06 = 42717,
				Mission07 = {
					42718,
					HiddenNote = 42719,
				},
				Mission08 = 42720,
				Mission09 = {
					42721,
					ArenaDoor = 42722,
					RewardDoor = 42723,
				},
				Mission10 = {
					42724,
					MagicCarpetDoor = 42725,
				},
				Reward = {
					Potions = 42726,
					GoldIngot = 42727,
					PigBank = 42728,
				},
				TomeofKnowledge = 42729,
				ZaoPalaceDoors = 42730, -- 10th Tome: Zao Palace
				SnakeHeadTeleport = 42731, -- 7th Tome: Snake Head Teleport
				CorruptionHole = 42732, -- 8th Tome: Corruption Hole
				ChestTomeOfKnowledge1 = 42733,
				ChestTomeOfKnowledge2 = 42734,
			},
			TomesOfKnowledge = {
				OrcCamp = 42751,
				TheNewFrontier = 42752,
				UneasyAlliance = 42753,
				LizardCamp = 42754,
				TopTower = 42755,
				MortalCombat = 42756,
				Hills = 42757,
				ChildrenoftheRevolution = 42758,
				Arena = 42759,
				CobraHead = 42760,
				OrcRaid = 42761,
				ZaoPalace = 42762,
				ChestTomeOfKnowledge1 = 42763,
				ChestTomeOfKnowledge2 = 42764,
				ChestTomeOfKnowledge3 = 42765,
				ChestTomeOfKnowledge4 = 42766,
			},
			UnnaturalSelection = {
				Questline = 42781,
				Mission01 = 42782,
				Mission02 = 42783,
				Mission03 = 42784,
				Mission04 = 42785,
				Mission05 = 42786,
				Mission06 = 42787,
				DanceStatus = 42788,
			}, -- 42781 - 42830
		},
		U8_6 = { -- update 8.6 - Reserved Storages 42951 - 43200
			AFathersBurden = {
				QuestLog = 42951,
				Progress = 42952,
				Status = 42953,
				Sinew = 42954,
				Wood = 42955,
				Cloth = 42956,
				Silk = 42957,
				Crystal = 42958,
				Root = 42959,
				Iron = 42960,
				Scale = 42961,
				Corpse = {
					Scale = 42962,
					Sinew = 42963,
				},
			},
			AnInterestInBotany = {
				Questline = 42964,
				ChestDoor = 42965,
				BotanyAlmanach = 42966,
			},
			TheSpiritWillGetYou = {},
			WayfarerOutfits = {},
			WrathOfTheEmperor = {
				Questline = 43000,
				Mission01 = 43001,
				Mission02 = 43002,
				Mission03 = 43003,
				Mission04 = 43004,
				Mission05 = 43005,
				Mission06 = 43006,
				Mission07 = 43007,
				Mission08 = 43008,
				Mission09 = 43009,
				Mission10 = 43010,
				Mission11 = 43011,
				Mission12 = 43012,
				Message = 43013, --1068
				GuardcaughtYou = 43014, --1062
				ZumtahStatus = 43015, --1066
				PrisonReleaseStatus = 43017, --1067
				GhostOfAPriest01 = 43018, --1070
				GhostOfAPriest02 = 43019, --1071
				GhostOfAPriest03 = 43020, --1072
				InterdimensionalPotion = 43021, --1084
				BossStatus = 43022, --1090
				-- unused platinumReward = 43023,
				-- unused backpackReward = 43024,
				-- unused MainReward = 43025,
				TeleportAccess = {
					Rebel = 43026,
					Zlak = 43027,
					Zizzle = 43028,
					SleepingDragon = 43029,
					InnerSanctum = 43030,
					AwarnessEmperor = 43031,
					Wote10 = 43032,
					BossRoom = 43033,
				},
				Chest100PlatinumCoins = 43034,
				ChestBag = 43035,
				ChestItems = 43036,
				Light01 = 43037,
				Light02 = 43038,
				Light03 = 43039,
				Light04 = 43040,
				Bosses = {
					Fury = 43041,
					Wrath = 43042,
					Scorn = 43043,
					Spite = 43044,
				},
			},
		},
		U8_61 = { -- update 8.61 - Reserved Storages 43201 - 43230
			RiseOfDevovorga = {},
		},
		U8_7 = { -- update 8.7 - Reserved Storages 43231 - 43350
			APieceOfCake = {},
			-- FAMILY: A Pirate's Death to Me (2026-11-28; lib/others/family_pirate_death.lua); upstream left it empty.
			-- 43328-43332 are free numbers of this 8.7 block.
			APiratesDeathToMe = {
				Mark = 43328, -- the spirit mark (FamilyPirateDeath.marks)
				Joined = 43329, -- 1 = Smaralda gave the scum bag
				Scum = 43330, -- spectral scum caught for the next journey
				Ready = 43331, -- 1 = may use the crystal ball
				Journeys = 43332, -- successful journeys (achievements)
			},
			AnnualAutumnVintage = {},
			Bewitched = {},
			DemonsLullaby = {},
			JackFutureQuest = {
				QuestLine = 43300,
				Furniture01 = 43301,
				Furniture02 = 43302,
				Furniture03 = 43303,
				Furniture04 = 43304,
				Furniture05 = 43305,
				Mother = 43306,
				Sister = 43307,
				Statue = 43308,
				LastMissionState = 43309,
			},
			-- FAMILY: Last Creep Standing (2026-11-25; lib/others/family_last_creep.lua). Upstream left it empty;
			-- 43324-43350 are free numbers of this 8.7 block (43320-43322 belong to its Spirit Hunters storages).
			LastCreepStanding = {
				Wand = 43324, -- 1 = Casper gave the shapechanger (only once, EN)
				Forms = 43325, -- bits: forms that reached their teleporter (all 8 = Master Shapeshifter)
				Reward = 43326, -- 1 = a reward box waits at Casper (a round with 4+ teleporters)
				Ring = 43327, -- 1 = a shapeshifter ring waits in the prize chest
			},
			ResearchAndDevelopment = {},
			RottinWoodAndTheMarriedMen = {
				Questline = 43310,
				RottinStart = 43311,
				Trap = 43312,
				Corpse = 43313,
				Time = 43314,
				Mission03 = 43315,
				FirstTime = 43316,
			},
			SpiritHunters = {
				Mission01 = 43317,
				TombUse = 43318,
				CharmUse = 43319,
				NightstalkerUse = 43320,
				SouleaterUse = 43321,
				GhostUse = 43322,
			},
			TheColoursOfMagic = {},
		},
		U9_1 = { --update 9.1 - Reserved Storages 43351 - 43550
			AwashWorldChange = {},
			DemonWarsWorldChange = {},
			ElementalistOutfits = {
				Questline = 43351,
				Outfit = 43352,
				Addon1 = 43353,
				Addon2 = 43354,
			},
			HorseStationWorldChange = {
				Timer = 43355,
			},
			LooseEnds = {},
			OverhuntingWorldChange = {},
			SteamshipWorldChange = {},
			SwampFeverWorldChange = {},
			TheMagesTowerWorldChange = {},
			TheMummysCurseWorldChange = {},
			TheRookieGuard = {
				Questline = 43356,
				Mission01 = 43357,
				Mission02 = 43358,
				Mission03 = 43359,
				Mission04 = 43360,
				Mission05 = 43361,
				Mission06 = 43362,
				Mission07 = 43363,
				Mission08 = 43364,
				Mission09 = 43365,
				Mission10 = 43366,
				Mission11 = 43367,
				Mission12 = 43368,
				StonePileTimer = 43369,
				Catapults = 43370,
				RatKills = 43371,
				PoacherCorpse = 43372,
				LibraryChest = 43373,
				TrollChests = 43374,
				TunnelPillars = 43375,
				Sarcophagus = 43376,
				AcademyChest = 43377,
				KraknaknorkChests = 43378,
				TutorialDelay = 43379,
				LibraryDoor = 43380,
				UnholyCryptDoor = 43381,
				AcademyDoor = 43382,
				AcademyChestTimer = 43383,
				WarWolfDenChest = 43384,
				UnholyCryptChests = 43385,
				OrcFortressChests = 43386,
				Level8Warning = 43387,
			},
			TheirMastersVoiceWorldChange = {
				CurrentServantWave = 43388,
				ServantsKilled = 43389,
				SlimeGobblerTimeout = 43390,
				SlimeGobblerReceived = 43391,
			},
			ThornfireWorldChange = {},
			TwistedWatersWorldChange = {},
		},
		U9_4 = { -- update 9.4 - Reserved Storages 43551 - 43750
			BankRobberyMiniWorldChange = {},
			BoredMiniWorldChange = {},
			DeeplingsWorldChange = {},
			DownTheDrainMiniWorldChange = {},
			FireFromTheEarthMiniWorldChange = {},
			HiveBornWorldChange = {},
			InsectoidOutfits = {},
			KingsdayMiniWorldChange = {},
			LiquidBlackQuest = {
				Questline = 50010,
				Visitor = 50011,
			},
			LumberjackMiniWorldChange = {},
			NomadsMiniWorldChange = {},
			NoodlesIsGoneMiniWorldChange = {},
			OrientalTraderMiniWorldChange = {},
			RiverRunsDeepMiniWorldChange = {},
			StampedeMiniWorldChange = {},
			ThawingMiniWorldChange = {},
			WarAgainstTheHive = { -- FAMILY: War Against the Hive Quest (lib/others/family_hive.lua)
				Questline = 43700,
				WarExp = 43701,
				Favour = 43702,
				Times = { Acid = 43703, Blind = 43704, Digestion = 43705, Disable = 43706, Kill = 43707, Break = 43708 },
				Progress = { Acid = 43709, Blind = 43710, Digestion = 43711, Disable = 43712, Kill = 43713, Break = 43714 },
				Pheromone = 43715,
				QuitTime = 43716,
			},
		},
		U9_5 = { -- update 9.5 - Reserved Storages 43751 - 43850
			SpringIntoLife = {},
		},
		U9_60 = { -- update 9.60 - Reserved Storages 43851 - 44000
			BigfootsBurden = {
				QuestLine = 43851,
				Test = 43852,
				Shooting = 43853,
				QuestLineComplete = 43854,
				MelodyTone1 = 43855,
				MelodyTone2 = 43856,
				MelodyTone3 = 43857,
				MelodyTone4 = 43858,
				MelodyTone5 = 43859,
				MelodyTone6 = 43860,
				MelodyTone7 = 43861,
				MelodyStatus = 43862,
				Rank = 43863,
				MissionCrystalKeeper = 43864,
				CrystalKeeperTimout = 43865,
				RepairedCrystalCount = 43866,
				MissionRaidersOfTheLostSpark = 43867,
				ExtractedCount = 43868,
				RaidersOfTheLostSparkTimeout = 43869,
				MissionExterminators = 43870,
				ExterminatedCount = 43871,
				ExterminatorsTimeout = 43872,
				MissionMushroomDigger = 43873,
				MushroomCount = 43874,
				MushroomDiggerTimeout = 43875,
				MissionMatchmaker = 43876,
				MatchmakerStatus = 43877,
				MatchmakerIdNeeded = 43878,
				MatchmakerTimeout = 43879,
				MissionTinkersBell = 43880,
				GolemCount = 43881,
				TinkerBellTimeout = 43882,
				MissionSporeGathering = 43883,
				SporeCount = 43884,
				SporeGatheringTimeout = 43885,
				MissionGrindstoneHunt = 43886,
				GrindstoneStatus = 43887,
				GrindstoneTimeout = 43888,
				WarzoneStatus = 43889,
				Warzone1Access = 43890,
				Warzone2Access = 43891,
				Warzone3Access = 43892,
				Warzone1Reward = 43893,
				Warzone2Reward = 43894,
				Warzone3Reward = 43895,
				BossKills = 43896,
				DoorGoldenFruits = 43897,
				GnomedixMsg = 43898,
				Warzones = 43899,
				Weeper = 43900,
				Versperoth = {
					Battle = 43901,
					Health = 43902,
				},
				Mouthpiece = 43903,
			},
			DevovorgasEssenceMiniWorldChange = {},
			SpiderNestMiniWorldChange = {},
			WarpathMiniWorldChange = {},
		},
		U9_80 = { -- update 9.80 - Reserved Storages 44001 - 44100
			AdventurersGuild = {
				Stone = 52130,
				MagicDoor = 52131,
				CharosTrav = 52132,
				FreeStone = {
					Alia = 52133,
					Amanda = 52134,
					Brewster = 52135,
					Isimov = 52136,
					Kasmir = 52137,
					Kjesse = 52138,
					Lorietta = 52139,
					Maealil = 52140,
					Quentin = 52141,
					RockWithASoftSpot = 52142,
					Tyrias = 52143,
					Yberius = 52144,
					Rahkem = 52145,
				},
				QuestLine = 52148,
			},
			ChildOfDestiny = {},
			-- FAMILY: Goblin Merchant Quest (2026-11-23; upstream left it empty and had no tasks).
			-- Rules: lib/others/family_goblin_merchant.lua. Tasks -1/0 free, 1 taken, 2 done,
			-- 3 reported (free again 20 h later); counts are task progress. Free after these: 44013-44100.
			GoblinMerchant = {
				Questline = 44001, -- quest log (1 = a task was taken)
				Advertising = 44002,
				Perfume = 44003,
				Guards = 44004,
				Busy = 44005,
				Destroy = 44006,
				Kill = 44007,
				AdvertisingCount = 44008,
				GuardsCount = 44009,
				DestroyCount = 44010,
				KillCount = 44011,
				Reports = 44012, -- tasks reported in all (Task Manager at 500)
			},
			VenoreDailyTasks = {},
		},
		U10_10 = { -- update 10.10 - Reserved Storages 44101 - 44300
			-- FAMILY: The Repenters Quest (2026-11-23; upstream had no tasks). Rules:
			-- lib/others/family_repenters.lua. Tasks -1/0 free, 1 taken, 2 done, 3 reported (free
			-- again 20 h later). Free after these: 44111-44199.
			TheRepenters = {
				Questline = 44101, -- quest log (1 = a task was taken)
				Watering = 44102,
				Magic = 44103,
				Fire = 44104,
				Mushroom = 44105,
				MagicStage = 44106, -- wild magic colours caught in order (0-4)
				Flames = 44107, -- flames caught in the firecatcher urn (0-5)
				Mushrooms = 44108, -- mushrooms sterilised (0-5)
				Passages = 44109, -- shortcut passages left (Ashari's bonus gives 5)
				Bonus = 44110, -- 1 = a bonus was paid once
			},
			FuryGatesMiniWorldChange = {},
			HuntingForTokens = {},
			OpticordingSphere = {
				-- FAMILY (2026-12-08): Opticording Sphere Quest (lib/others/family_opticording.lua)
				Questline = 44111,
			},
			SmallSapphire = {},
			TheGravediggerOfDrefia = {
				QuestStart = 44200,
				Mission01 = 44201,
				Mission02 = 44203,
				Mission03 = 44204,
				Mission04 = 44205,
				Mission05 = 44206,
				Mission06 = 44207,
				Mission07 = 44208,
				Mission08 = 44209,
				Mission09 = 44210,
				Mission10 = 44211,
				Mission11 = 44212,
				Mission12 = 44213,
				Mission13 = 44214,
				Mission14 = 44215,
				Mission15 = 44216,
				Mission16 = 44217,
				Mission17 = 44218,
				Mission18 = 44219,
				Mission19 = 44220,
				Mission20 = 44221,
				Mission21 = 44222,
				Mission22 = 44223,
				Mission23 = 44224,
				Mission24 = 44225,
				Mission25 = 44226,
				Mission26 = 44227,
				Mission27 = 44228,
				Mission28 = 44229,
				Mission29 = 44230,
				Mission30 = 44231,
				Mission31 = 44232,
				Mission32 = 44233,
				Mission32a = 44234,
				Mission32b = 44235,
				Mission33 = 44236,
				Mission34 = 44237,
				Mission35 = 44238,
				Mission36 = 44239,
				Mission36a = 44240,
				Mission37 = 44241,
				Mission38 = 44242,
				Mission38a = 44243,
				Mission38b = 44244,
				Mission38c = 44245,
				Mission39 = 44246,
				Mission40 = 44247,
				Mission41 = 44248,
				Mission42 = 44249,
				Mission43 = 44250,
				Mission44 = 44251,
				Mission45 = 44252,
				Mission46 = 44253,
				Mission47 = 44254,
				Mission48 = 44255,
				Mission49 = 44256,
				Mission50 = 44257,
				Mission51 = 44258,
				Mission52 = 44259,
				Mission53 = 44260,
				Mission54 = 44261,
				Mission55 = 44262,
				Mission56 = 44263,
				Mission57 = 44264,
				Mission58 = 44265,
				Mission59 = 44266,
				Mission60 = 44267,
				Mission61 = 44268,
				Mission62 = 44269,
				Mission63 = 44270,
				Mission64 = 44271,
				Mission65 = 44272,
				Mission66 = 44273,
				Mission67 = 44274,
				Mission68 = 44275,
				Mission69 = 44276,
				Mission70 = 44277,
				Mission71 = 44278,
				Mission72 = 44279,
				Mission73 = 44280,
				Mission74 = 44281,
				Mission75 = 44282,
				Mission76 = 44283,
				Bookcase = 44285,
				SmallDragonTears1 = 44286,
				SmallDragonTears2 = 44287,
				SmallDragonTears3 = 44288,
			},
			-- FAMILY: TheRepenters = {} was here (empty); now filled at the top of this block
		},
		U10_20 = { -- update 10.20 - Reserved Storages 44301 - 44400
			SpikeTaskQuest = {
				QuestLine = 44301,
				Gnomilly = 44302,
				Gnombold = {
					Points = 44303,
					Nests = 44304,
					Fertilise = 44305,
					Kill = 44306,
					Charges = 44307,
				},
				Gnomargery = {
					Points = 44308,
					Deliver = 44309,
					Undercover = 44310,
					Temperature = 44311,
					Kill = 44312,
				},
				Spike_Fame_Points = 44313,
				Spike_Upper_Pacifier_Main = 44314,
				Spike_Upper_Pacifier_Daily = 44315,
				Spike_Upper_Mound_Main = 44316,
				Spike_Upper_Mound_Daily = 44317,
				Spike_Upper_Track_Main = 44318,
				Spike_Upper_Track_Daily = 44319,
				Spike_Upper_Kill_Main = 44320,
				Spike_Upper_Kill_Daily = 44321,
				Spike_Middle_Charge_Main = 44322,
				Spike_Middle_Charge_Daily = 44323,
				Spike_Middle_Mushroom_Main = 44324,
				Spike_Middle_Mushroom_Daily = 44325,
				Spike_Middle_Nest_Main = 44326,
				Spike_Middle_Nest_Daily = 44327,
				Spike_Middle_Kill_Main = 44328,
				Spike_Middle_Kill_Daily = 44329,
				Spike_Lower_Parcel_Main = 44330,
				Spike_Lower_Parcel_Daily = 44331,
				Spike_Lower_Undercover_Main = 44332,
				Spike_Lower_Undercover_Daily = 44333,
				Spike_Lower_Lava_Main = 44334,
				Spike_Lower_Lava_Daily = 44335,
				Spike_Lower_Kill_Main = 44336,
				Spike_Lower_Kill_Daily = 44337,
			},
			SpiritGroundsMiniWorldChange = {},
		},
		U10_30 = { -- update 10.30 - Reserved Storages 44401 - 44500
			DreamWardenOutfits = {},
			RoshamuulQuest = {
				Roshamuul_Mortar_Thrown = 44401,
				Roshamuul_Killed_Frazzlemaws = 44402,
				Roshamuul_Killed_Silencers = 44403,
				Roshamuul_Gold_Record = 44404,
			},
		},
		U10_37 = { -- update 10.37 - Reserved Storages 44501 - 44550
			TinderBoxQuestChyllfroest = {
				Reward = 44501,
				Obedience = 44502,
			},
			ChyllfroestMiniWorldChange = {},
		},
		U10_50 = { -- update 10.50 - Reserved Storages 44551 - 44750
			DarkTrails = {
				Mission01 = 44551,
				Mission02 = 44552,
				Mission03 = 44553,
				Mission04 = 44554,
				Mission05 = 44555,
				Mission06 = 44556,
				Mission07 = 44557,
				Mission08 = 44558,
				Mission09 = 44559,
				Mission10 = 44560,
				Mission11 = 44561,
				Mission12 = 44562,
				Mission13 = 44563,
				Mission14 = 44564,
				Mission15 = 44565,
				Mission16 = 44567,
				Mission17 = 44568,
				Mission18 = 44569,
				Outfit = 44570,
				DoorQuandon = 44571,
				DoorHideout = 44572,
				RewardSmallNotebook = 44573,
				Reward05GlothAndBelongings = 44574,
				Reward10GlothAndBelongings = 44575,
				OramondTaskProbing = 44576,
			},
			GloothEngineerOutfits = {
				Addon1 = 44577,
				Addon2 = 44578,
			},
			OramondQuest = {
				QuestLine = 44579,
				VotingPoints = 44580,
				ToTakeRoots = {
					Mission = 44581,
					Count = 44582,
					Door = 44583,
				},
				Probing = {
					Mission = 44584,
					MonoDetector = 44585,
				},
				TheAncientSewers = {
					Mission = 44586,
					Door = 44587,
				},
				ThePowderOfTheStars = {
					Mission = 44588,
				},
			},
			Rathleton = {},
		},
		U10_55 = { -- update 10.55 - Reserved Storages 44751 - 44800
			Dawnport = {
				VocationReward = 44751,
				Questline = 44752,
				GoMain = 44753,
				TheLostAmulet = 44754,
				TheStolenLogBook = 44755,
				TheRareHerb = 44756,
				TheDormKey = 44757,
				StrangeAmulet = 44758,
				TornLogBook = 44759,
				HerbFlower = 44760,
				MorriskTroll = 44761,
				MorrisTrollCount = 44762,
				MorrisGoblin = 44763,
				MorrisGoblinCount = 44764,
				MorrisMinos = 44765,
				MorrisMinosCount = 44766,
			},
			SanctuaryOfTheLizardGod = {
				LegionHelmet = 44767,
				LizardGodTeleport = 44768,
			},
		},
		U10_70 = { -- update 10.70 - Reserved Storages 44801 - 44950
			HeroOfRathleton = {},
			LionsRock = {
				Questline = 44801,
				OuterSanctum = {
					Skeleton = 44802,
					LionsStrength = 44803,
					LionsBeauty = 44804,
					LionsTears = 44805,
				},
				InnerSanctum = {
					SnakeSign = 44806,
					LizardSign = 44807,
					ScorpionSign = 44808,
					HyenaSign = 44809,
					Message = 44810,
				},
				Time = 44811,
				LionsRockFields = 44812,
			},
			TheCursedCrystal = {
				Questline = 44813,
				Oneeyedjoe = 44814,
				MedusaOil = 44815,
				Time = 44816,
				SheetOfPaper = 44817,
				SmallCrystalBell = 44818,
			},
			TheFireFeatheredSerpentWorldChange = {},
			-- FAMILY: Twenty Miles Beneath the Sea Quest (2026-11-27; lib/others/family_twenty_miles.lua); upstream
			-- left it empty. 44819-44825 are free numbers of this 10.70 block.
			TwentyMilesBeneathTheSea = {
				Mission = 44819, -- 1 ... 24 (FamilyTwentyMiles.mission)
				Bones = 44820, -- bits: the 5 piles of bones searched
				Laid = 44821, -- skulls laid to rest
				Slabs = 44822, -- bits: blue (ship chest), yellow (shrine chest) taken
				Altars = 44823, -- bits: left, centre, right altar repaired
				Yeo = 44824, -- 1 = Yeo asked for the pearl
				Song = 44825, -- bits: the five song lines heard
			},
		},
		U10_80 = { -- update 10.80 - Reserved Storages 44951 - 45200
			AsuraPalace = {},
			Cartography101 = {},
			ChakoyaIcebergMiniWorldChange = {},
			GrimvaleMineWorldChange = {},
			GrimvaleQuest = {
				AncientFeudDoors = 45150,
				AncientFeudShortcut = 45151,
				SilverVein = 45152,
				WereHelmetEnchant = 45153,
			},
			HiveOutpostMiniWorldChange = {},
			JungleCampMiniWorldChange = {},
			NightmareIslesMiniWorldChange = {},
			PoacherCavesMiniWorldChange = {},
			TheGreatDragonHunt = {
				WarriorSkeleton = 45180,
				DragonCounter = 45181,
				Achievement = 45182,
			},
			TheLostBrotherQuest = 45183,
			TheTaintedSouls = {},
		},
		U10_90 = { -- update 10.90 - Reserved Storages 45201 - 45350
			FerumbrasAscension = {
				RiftRunner = 45201, -- Scroll
				Tarbaz = 45202,
				Razzagorn = 45203,
				Ragiaz = 45204,
				Zamulosh = 45205,
				Shulgrax = 45206,
				Mazoran = 45207,
				Plagirath = 45208,
				Access = 45209,
				TheShatterer = 45210,
				ZamuloshTeleports = 45211,
				BasinCounter = 45212,
				TheLordOfTheLiceAccess = 45213,
				FirstDoor = 45214,
				MonsterDoor = 45215,
				TarbazDoor = 45216,
				HabitatsAccess = 45217,
				HabitatsTimer = 45218,
				TarbazNotes = 45219,
				ColorLever = 45220,
				BoneFluteWall = 45221,
				BoneFlute = 45222,
				Ring = 45223,
				Statue = 45224,
				Fount = 45225,
				Vampire = 45226,
				Flower = 45227,
				Ring2 = 45228,
				Bone = 45229,
				Reward = 45230,
				TheShattererLever = 45231,
				TheShattererTimer = 45232,
				TheLordOfTheLiceTimer = 45233,
				TarbazTimer = 45234,
				RagiazTimer = 45235,
				PlagirathTimer = 45236,
				RazzagornTimer = 45237,
				ZamuloshTimer = 45238,
				MazoranTimer = 45239,
				ShulgraxTimer = 45240,
				FerumbrasMortalShellTimer = 45241,
				ZamuloshSummon = 45242,
				FerumbrasEssence = 45243,
				DesperateSoul = 45244,
				FlowerPuzzleTimer = 45245,
				Crystals = {
					Crystal1 = 45246,
					Crystal2 = 45247,
					Crystal3 = 45248,
					Crystal4 = 45249,
					Crystal5 = 45250,
					Crystal6 = 45251,
					Crystal7 = 45252,
					Crystal8 = 45253,
					AllCrystals = 45254,
				},
				Habitats = {
					Roshamuul = 45255,
					Grass = 45256,
					Mushroom = 45257,
					Desert = 45258,
					Venom = 45259,
					Ice = 45260,
					Corrupted = 45261,
					Dimension = 45262,
					AllHabitats = 45263,
				},
				Elements = {
					First = 45264,
					Second = 45265,
					Third = 45266,
					Four = 45267,
					Active = 45268,
					Done = 45269,
				},
				TheRiteOfEternalNight = 45270,
				StoneCoffinsBones = 45271,
				VampireTeeth = 45272,
			},
			-- FAMILY: Krailos Quest (2026-11-22; upstream left this block empty and had no quest).
			-- Rules: lib/others/family_krailos.lua. Free in this block after these: 45304-45350.
			Krailos = {
				Questline = 45273, -- quest log (1 = a Krailos mission was taken)
				HungryNewWorld = 45274, -- Larek: 1 orchid, 2 orchid given, 3 map, 4 map given, 5 amulet, 6 done (depot)
				GreatHunger = 45275, -- Ghorza: 1 gourd, 2 paint, 3 sites, 4 hyaena, 5 runes, 6 done (trade)
				GreatHungerSites = 45276, -- bit mask of the blessed ritual sites
				GreatHungerRunes = 45277, -- bit mask of the repaired rune spots
				Thirst = 45278, -- Ghorza/Larek: 1 spirits, 2 lake filled, 3 detoxify, 4 lake clean, 5 done
				ThirstSouls = 45279, -- water spirits in the carafe (0-5)
				ThirstPours = 45280, -- carafes poured into the salt lake (6)
				ThirstPowder = 45281, -- golden quartz powder scattered into the lake (30)
				ThirstDay = 45282, -- game day (06:00) of the three counters above
				Survival = 45283, -- Grubokk: 1 sabotage, 2 poison, 3 flood, 4 flooded, 5 done
				SurvivalWheels = 45284, -- water wheels sabotaged (10)
				SurvivalSalt = 45285, -- bit mask: salt crystals hit (1, 2, 4), wells poisoned (8, 16)
				SurvivalTreadmills = 45286, -- bit mask of the treadmills cut
				Revolt = 45287, -- goblins: 1 frogs, 2 frogs given, 3 weapon, 4 weapon given, 5 wheels, 6 done
				RevoltPassword = 45288, -- 1 Swordfish, 2 Sugatrap, 3 Hopgoblin
				RevoltWheels = 45289, -- water wheels fixed (10)
				GoblinsWait = 45290, -- os.time when Grubokk or the goblins give work again (00:00)
				Menu = 45291, -- Vuzrog: 1 taken, 2 delivered (wait for 00:00), 3 food given, reward not yet
				MenuTimes = 45292, -- meals delivered (Ogre Chef at 3)
				MenuWait = 45293, -- os.time when Vuzrog is hungry again (00:00)
				ThunderTusk = 45294, -- Vuzrog: 1 taken, 2 done (Mugruu trades)
				ThunderTuskKills = 45295, -- Thunder Tusk ogres killed (200)
				FloodTime = 45296, -- os.time when the flooded mines wash you out (Survival of the Strongest)
				DoorSugatrap = 45297, -- A Goblin Exile's northern door (quest door action id; 1 = open for you)
				WeaponTaken = 45298, -- the holy weapon was taken from its cave (today's round)
				GourdFill = 45299, -- bit mask: shark teeth (1) and onyx chips (2) in the gourd
				FlaskWait = 45300, -- os.time when the floating green flask has shark teeth again (00:00)
				BeerWait = 45301, -- os.time when the barrel has ogre beer again (00:00)
				DoorSwordfish = 45302, -- A Goblin Exile's eastern door
				DoorHopgoblin = 45303, -- A Goblin Exile's southern door
			},
		},
		U10_94 = { -- update 10.94 - Reserved Storages 45351 - 45450
			HeartOfDestruction = {},
		},
		U11_02 = { -- update 11.02 - Reserved Storages 45451 - 45650
			FestiveOutfits = {
				Addon1 = 45451,
				Addon2 = 45452,
			},
			TheFirstDragon = {
				Questline = 45453,
				DragonCounter = 45454,
				ChestCounter = 45455,
				SecretsCounter = 45456,
				GelidrazahAccess = 45457,
				DesertTile = 45458,
				StoneSculptureTile = 45459,
				SuntowerTile = 45460,
				Horn = 45461,
				Scale = 45462,
				Bones = 45463,
				Tooth = 45464,
				AccessCave = 45465,
				SomewhatBeatable = 45466,
				FirstDragonTimer = 45467,
				RewardFeather = 45468,
				RewardMask = 45469,
				RewardBackpack = 45470,
				Feathers = 45471,
			},
			ForgottenKnowledge = {
				AccessDeath = 45472,
				AccessViolet = 45473,
				AccessEarth = 45474,
				AccessFire = 45475,
				AccessIce = 45476,
				AccessGolden = 45477,
				AccessLast = 45478,
				OldDesk = 45479,
				GirlPicture = 45480,
				SilverKey = 45481,
				Phial = 45482,
				BirdCounter = 45483,
				PlantCounter = 45484,
				GoldenServantCounter = 45485,
				DiamondServantCounter = 45486,
				AccessPortals = 45487,
				AccessMachine = 45488,
				LadyTenebrisKilled = 45489,
				LloydKilled = 45490,
				ThornKnightKilled = 45491,
				DragonkingKilled = 45492,
				HorrorKilled = 45493,
				TimeGuardianKilled = 45494,
				LastLoreKilled = 45495,
				BirdCage = 45496,
				AccessLavaTeleport = 45497,
				Ivalisse = 45498,
				Chalice = 45499,
				Tomes = 45500,
				BabyDragon = 45501,
				SpiderWeb = 45502,
				LloydEvent = 45503,
				ActiveTree = 45504,
				MechanismGolden = 45505,
				MechanismDiamond = 45506,
				GoldenServant = 45507,
				DiamondServant = 45508,
				AstralPowerCounter = 45509,
				AstralGlyph = 45510,
			},
		},
		U11_40 = { -- update 11.40 - Reserved Storages 45651 - 45850
			CultsOfTibia = { -- 45651 - 45750
				Questline = 45651,
				Minotaurs = {
					BossAccessDoor = 45652,
					JamesfrancisTask = 45653,
					Mission = 45654,
					BossTimer = 45655,
					AccessDoor = 45656,
				},
				MotA = {
					Mission = 45657,
					Stone1 = 45658,
					Stone2 = 45659,
					Stone3 = 45660,
					Answer = 45661,
					QuestionId = 45662,
					AccessDoorInvestigation = 45663,
					AccessDoorGareth = 45664,
					AccessDoorDenominator = 45665,
				},
				Barkless = {
					Mission = 45666,
					Sulphur = 45667,
					Tar = 45668,
					Ice = 45669,
					Death = 45670,
					Objects = 45671,
					Temp = 45672,
					BossTimer = 45673,
					TrialAccessDoor = 45674,
					TarAccessDoor = 45675,
					AccessDoor = 45676,
					BossAccessDoor = 45677,
					SulphurAccessDoor = 45678,
				},
				Orcs = {
					Mission = 45679,
					LookType = 45680,
					BossTimer = 45681,
				},
				Life = {
					Mission = 45682,
					BossTimer = 45683,
					AccessDoor = 45684,
				},
				Humans = {
					Mission = 45685,
					Vaporized = 45686,
					Decaying = 45687,
					BossTimer = 45688,
					WallDecaying = 45689,
				},
				Misguided = {
					Mission = 45690,
					Monsters = 45691,
					Exorcisms = 45692,
					Time = 45693,
					BossTimer = 45694,
					AccessDoor = 45695,
				},
				FinalBoss = {
					Mission = 45696,
					BossTimer = 45697,
					AccessDoor = 45698,
				},
			},
			ThreatenedDreams = { -- 45751 - 45850
				QuestLine = 45751,
				Mission01 = {
					45752, -- Troubled Animals
					PoacherChest = 45753,
					PoacherNotes = 45754,
					FeathersCount = 45755,
					Feathers1 = 45756,
					Feathers2 = 45757,
					Feathers3 = 45758,
					Feathers4 = 45759,
					Feathers5 = 45760,
				},
				Mission02 = {
					45761, -- Nightmare Intruders
					FrazzlemawsCount = 45762,
					EnfeebledCount = 45763,
					KroazurAccess = 45764,
					KroazurTimer = 45765,
					KroazurKill = 45766,
					DarkMoonMirror = 45767,
					FairiesCounter = 45768,
					Fairy01 = 45769,
					Fairy02 = 45770,
					Fairy03 = 45771,
					Fairy04 = 45772,
					Fairy05 = 45773,
					ChargedMoonMirror = 45774,
					MoonMirrorPos01 = 45775,
					MoonMirrorPos02 = 45776,
					MoonMirrorPos03 = 45777,
					MoonMirrorPos04 = 45778,
					MoonMirrorPos05 = 45779,
					ChargedSunCatcher = 45780,
					SunCatcherPos01 = 45781,
					SunCatcherPos02 = 45782,
					SunCatcherPos03 = 45783,
					SunCatcherPos04 = 45784,
					SunCatcherPos05 = 45785,
					ChargedStarlightVial = 45786,
					StarlightPos01 = 45787,
					StarlightPos02 = 45788,
					StarlightPos03 = 45789,
					StarlightPos04 = 45790,
					StarlightPos05 = 45791,
				},
				Mission03 = {
					45792, -- An Unlikely Couple
					UnlikelyCouple = 45793,
					PanpipesTimer = 45794,
					RavenHerbTimer = 45795,
					DarkSunCatcher = 45796,
					EmptyStarlightVial = 45797,
				},
				Mission04 = {
					45798,
				},
				Mission05 = 45799,
				-- FAMILY: 45800-45835 are The Fairy Treasure, The Swan Feather Cloak and the blessed acorns
				-- (lib/others/family_threatened_dreams.lua, FamilyThreatenedDreams.S)
			},
		},
		U11_50 = { -- update 11.50 - Reserved Storages 45851 - 46000
			DangerousDepths = {
				Questline = 45851,
				Dwarves = {
					Points = 45852,
					Home = 45853,
					Subterranean = 45854,
					LostExiles = 45855,
					Prisoners = 45856,
					Organisms = 45857,
					TimeTaskHome = 45858,
					TimeTaskSubterranean = 45859,
				},
				Scouts = {
					Points = 45860,
					Diremaw = 45861,
					Growth = 45862,
					DiremawsCount = 45863,
					GnomishChest = 45864,
					BarrelCount = 45865,
					FirstBarrel = 45866,
					SecondBarrel = 45867,
					ThirdBarrel = 45868,
					FourthBarrel = 45869,
					FifthBarrel = 45870,
					TimeTaskDiremaws = 45871,
					TimeTaskGrowth = 45872,
					Barrel = 45873,
					BarrelTimer = 45874,
				},
				Gnomes = {
					Points = 45875,
					Ordnance = 45876,
					Measurements = 45877,
					Charting = 45878,
					GnomeChartChest = 45879,
					GnomeChartPaper = 45880,
					GnomesCount = 45881,
					CrawlersCount = 45882,
					LocationA = 45883,
					LocationB = 45884,
					LocationC = 45885,
					LocationD = 45886,
					LocationE = 45887,
					LocationCount = 45888,
					OldGate = 45889,
					TheGaze = 45890,
					LostRuin = 45891,
					Outpost = 45892,
					Bastion = 45893,
					BrokenTower = 45894,
					ChartingCount = 45895,
					TimeTaskOrdnance = 45896,
					TimeTaskMeasurements = 45897,
					TimeTaskCharting = 45898,
				},
				Access = {
					LavaPumpWarzoneVI = 45899,
					TimerWarzoneVI = 45900,
					LavaPumpWarzoneV = 45901,
					TimerWarzoneV = 45902,
					LavaPumpWarzoneIV = 45903,
					TimerWarzoneIV = 45904,
				},
				Crystals = {
					WarzoneVI = {
						BigCrystal1 = 45905,
						BigCrystal2 = 45906,
						MediumCrystal1 = 45907,
						MediumCrystal2 = 45908,
						SmallCrystal1 = 45909,
						SmallCrystal2 = 45910,
					},
					WarzoneV = {
						BigCrystal1 = 45911,
						BigCrystal2 = 45912,
						MediumCrystal1 = 45913,
						MediumCrystal2 = 45914,
						SmallCrystal1 = 45915,
						SmallCrystal2 = 45916,
					},
					WarzoneIV = {
						BigCrystal1 = 45917,
						BigCrystal2 = 45918,
						MediumCrystal1 = 45919,
						MediumCrystal2 = 45920,
						SmallCrystal1 = 45921,
						SmallCrystal2 = 45922,
					},
				},
				Bosses = {
					TheCountOfTheCore = 45923,
					TheDukeOfTheDepths = 45924,
					TheBaronFromBelow = 45925,
					TheCountOfTheCoreAchiev = 45926,
					TheDukeOfTheDepthsAchiev = 45927,
					TheBaronFromBelowAchiev = 45928,
					LastAchievement = 45929,
				},
				Geodes = {
					WarzoneVI = 45930,
					WarzoneV = 45931,
					WarzoneIV = 45932,
				},
			},
			HiddenThreats = {
				QuestLine = 45971,
				RatterDoor = 45972,
				ServantDoor = 45973,
				CorymWorksDoor01 = 45974,
				CorymWorksDoor02 = 45975,
				CorymWorksDoor03 = 45976,
				Rewards = {
					metalFile = 45977,
					keyFragment01 = 45978,
					keyFragment02 = 45979,
				},
				CorymRescued01 = 45980,
				CorymRescued02 = 45981,
				CorymRescued03 = 45982,
				CorymRescued04 = 45983,
				CorymRescued05 = 45984,
				CorymRescued06 = 45985,
				CorymRescued07 = 45986,
				CorymRescued08 = 45987,
				CorymRescueMission = 45988,
			},
		},
		U11_80 = { -- update 11.80 - Reserved Storages 46001 - 46300
			TheSecretLibrary = {
				Questlog = 46001,
				Asuras = {
					Questline = 46002,
					FlammingOrchid = 46003,
					SkeletonNotes = 46004,
					StrandHair = 46005,
					LotusKey = 46006,
					EyeKey = 46007,
					ScribbledNotes = 46008,
					EbonyPiece = 46009,
					PeacockBallad = 46010,
					BlackSkull = 46011,
					SilverChimes = 46012,
					DiamondTimer = 46013,
					BlazingTimer = 46014,
					DarkTimer = 46015,
					Fragrance = 46016,
				},
				FalconBastion = {
					Questline = 46017,
					KillingBosses = 46018,
					OberonTimer = 46019,
					OberonHeal = 46020,
					LastBossMsgInterval = 46021,
					OberonSay = 46022,
					ChestsTimer = {
						Coast = 46023,
						Island = 46024,
						ThroneHall = 46025,
						Shortcut = 46026,
						LowerBastion = 46027,
						UndergroundBastion = 46028,
						Key0909 = 46029,
					},
					FalconBastionAccess = 46030,
				},
				Darashia = {
					Questline = 46031,
					PuzzleSqm = 46032,
					FirstChest = 46033,
					SecondChest = 46034,
					ThirdChest = 46035,
					FourthChest = 46036,
					RedColor = 46037,
					GreenColor = 46038,
					BlueColor = 46039,
					ColorPuzzle = 46040,
					EatenFood = 46041,
					FirstTotem = 46042,
					SecondTotem = 46043,
					ThirdTotem = 46044,
					FourthTotem = 46045,
					FifthChest = 46046,
					ScorpionTimer = 46047,
				},
				LiquidDeath = {
					Questline = 46048,
					Statue1 = 46049,
					Statue2 = 46050,
					Statue3 = 46051,
					Statue4 = 46052,
					Statue5 = 46053,
					Statue6 = 46054,
					Statue7 = 46055,
					Statue8 = 46056,
					Statue9 = 46057,
					StatueCount = 46058,
					BrokulTimer = 46059,
					BrokulTimerGlobal = 46060,
				},
				MoTA = {
					Questline = 46061,
					LeverPermission = 46062,
					SampleBlood = 46063,
					BonyRod = 46064,
					BrokenCompass = 46065,
					Crystal1 = 46066,
					Crystal2 = 46067,
					Crystal3 = 46068,
					Crystal4 = 46069,
					Crystal5 = 46070,
					Crystal6 = 46071,
					Crystal7 = 46072,
					Crystal8 = 46073,
					YellowGem = 46074,
					GreenGem = 46075,
					RedGem = 46076,
					FinalBasin = 46077,
					SkullSample = 46078,
					TakenRod = 46079,
					TrialTimer = 46080,
					MuseumTimer = 46081,
				},
				SmallIslands = {
					Questline = 46082,
					Parchment = 46083,
					Sapphire = 46084,
					Shovel = 46085,
					Fishing = 46086,
					RaxiasTimer = 46087,
					BoatStages = 46088,
					Hawser = 46089,
					Turtle = 46090,
				},
				LibraryPermission = 46091,
				Library = {
					Questline = 46092,
					MazzinorTimer = 46093,
					LokathmorTimer = 46094,
					GhuloshTimer = 46095,
					GorzindelTimer = 46096,
					Ghulosh = 46097,
				},
			},
			BattleMageOutfits = {
				Addon1 = 46098,
				Addon2 = 46099,
			},
			DiscovererOutfits = {},
			-- FAMILY: Measuring Tibia quest log (data/scripts/family/map_discovery.lua)
			MeasuringTibia = {
				Questline = 46280,
				SpeckOfLand = 46281,
				WideWorld = 46282,
			},
		},
		U12_00 = { -- update 12.00 - Reserved Storages 46301 - 46600
			TheDreamCourts = {
				Main = {
					Questline = 46301,
					CourtChest = 46302,
					TheSummerCourt = 46303,
					TheWinterCourt = 46304,
				},
				WardStones = {
					Questline = 46305,
					Count = 46306,
					OkolnirStone = 46307,
					FoldaStone = 46308,
					CalassaStone = 46309,
					FeyristStone = 46310,
					MerianaStone = 46311,
					CormayaStone = 46312,
					PortHopeStone = 46313,
					CatedralStone = 46314,
				},
				UnsafeRelease = {
					Questline = 46315,
					GotAxe = 46316,
					HasBait = 46317,
				},
				HauntedHouse = {
					Questline = 46318,
					SkeletonContainer = 46319,
					Cellar = 46320,
					Temple = 46321,
					Tomb = 46322,
					IdolCount = 46323,
				},
				BurriedCatedral = {
					FishingRod = 46324,
					EstatueWord = 46325,
					BarrelWord = 46326,
					BedWord = 46327,
					LakeWord = 46328,
					WordCount = 46329,
					SequenceBooks = 46330,
					FacelessTimer = 46331,
					FacelessLifes = 46332,
				},
				TheSevenKeys = {
					Questline = 46333,
					RoseBush = 46334,
					MushRoom = 46335,
					Book = 46336,
					OrcSkull = 46337,
					Recipe = 46338,
					MinotaurSkull = 46339,
					TrollSkull = 46340,
					Lock = 46341,
					DoorMedusa = 46342,
					DoorInvisible = 46343,
					Painting = 46344,
					SequenceSkulls = 46345,
					Count = 46346,
				},
				DreamScar = {
					Permission = 46347,
					BossCount = 46348,
					MaxxeniusTimer = 46349,
					AlptramunTimer = 46350,
					PlagueRootTimer = 46351,
					IzcandarTimer = 46352,
					MalofurTimer = 46353,
					NightmareTimer = 46354,
					LastBossCurse = 46355,
				},
				BurriedCatedralGlobal = {
					FacelessTiles = 46356,
					FacelessTimer = 46357,
				},
				DreamScarGlobal = {
					MaxxeniusTimer = 46358,
					AlptramunTimer = 46359,
					PlagueRootTimer = 46360,
					IzcandarTimer = 46361,
					MalofurTimer = 46362,
					AlptramunSummonsKilled = 46363,
					IzcandarOutfit = 46364,
					NightmareTimer = 46365,
					LastBossCurse = 46366,
				},
				NightmareCurse = 46367,
				Malofur = 46368,
			},
		},
		U12_02 = { -- update 12.02 - Reserved Storages 46601 - 46800
			TibiaAnniversary = {},
			WinterlightSolstice = {},
		},
		U12_15 = { -- update 12.15.8659 - Reserved Storages 46801 - 46850
			GoldenOutfits = 46801,
		},
		U12_20 = { -- update 12.20 - Reserved Storages 46851 - 47000
			GraveDanger = {
				Questline = 46851,
				Stage = 46852,
				Cobra = 46853,
				GaffirKilled = 46854,
				CustodianKilled = 46855,
				QuaidKilled = 46856,
				ScarlettKilled = 46857,
				FireWall = 46858,
				Graves = {
					Progress = 46859,
					Edron = 46860,
					DarkCathedral = 46861,
					Ghostlands = 46862,
					Cormaya = 46863,
					FemorHills = 46864,
					Ankrahmun = 46865,
					Kilmaresh = 46866,
					Vengoth = 46867,
					Darashia = 46868,
					Thais = 46869,
					Orclands = 46870,
					IceIslands = 46871,
				},
				Bosses = {
					LordAzaram = {
						Killed = 46872,
						Timer = 46873,
						Room = 46874,
					},
					CountVlarkorth = {
						Killed = 46875,
						Timer = 46876,
						Room = 46877,
					},
					EarlOsam = {
						Killed = 46878,
						Timer = 46879,
						Room = 46880,
					},
					BaelocNictros = {
						Timer = 46881,
						Room = 46882,
						Killed = 46883,
					},
					DukeKrule = {
						Timer = 46884,
						Room = 46885,
						TransformCD = 46886,
						Killed = 46887,
					},
					KingZelos = {
						Killed = 46888,
						Timer = 46889,
						Room = 46890,
					},
				},
				CobraBastion = {
					Questline = 46891,
				},
			},
			HandOfTheInquisitionOutfits = {
				Outfits = 46892,
				Addon1 = 46893,
				Addon2 = 46894,
			},
			KilmareshQuest = {
				Questline = 46895,
				First = {
					Title = 46896,
				},
				Second = {
					Investigating = 46897,
				},
				Third = {
					Recovering = 46898,
				},
				Fourth = {
					Moe = 46899,
					MoeTimer = 46900,
				},
				Fifth = {
					Memories = 46901,
					MemoriesShards = 46902,
				},
				Sixth = {
					Favor = 46903,
					FourMasks = 46904,
					BlessedStatues = 46905,
					IvoryMask = 46906,
					MirrorMask = 46907,
					SilverMask = 46908,
					GryphonMask = 46909,
				},
				Set = {
					Ritual = 46910,
				},
				Eighth = {
					Yonan = 46911,
					Narsai = 46912,
					Shimun = 46913,
					Tefrit = 46914,
				},
				Nine = {
					Owl = 46915,
				},
				Tem = {
					Bleeds = 46916,
				},
				Eleven = {
					Basin = 46917,
				},
				Twelve = {
					Boss = 46918,
					Bragrumol = 46919,
					Mozradek = 46920,
					Xogixath = 46921,
				},
				Thirteen = {
					Fafnar = 46922,
					Lyre = 46923,
					Presente = 46924,
				},
				Fourteen = {
					Remains = 46925,
				},
				AccessDoor = 46926,
			},
			Orcsoberfest = {},
		},
		U12_30 = { -- update 12.30 - Reserved Storages 47001 - 47200
			FalconerOutfits = {},
			FeasterOfSouls = {
				UnazKilled = 47008,
				VokKilled = 47010,
				FearFeasterKilled = 47012,
				DreadMaidenKilled = 47014,
				UnwelcomeKilled = 47016,
				PaleWormEntrance = 47017,
				PaleWormKilled = 47019,
			},
			PoltergeistOutfits = {
				Received = 47020,
			},
		},
		U12_40 = { -- update 12.40 - Reserved Storages 47201 - 47500
			RevenantOutfits = {},
			TheOrderOfTheLion = {
				QuestLine = 47401,
				AccessEastSide = 47402,
				AccessSouthernSide = 47403,
			},
			SoulWar = {
				GoshnarMaliceKilled = 47211,
				GoshnarHatredKilled = 47213,
				GoshnarSpiteKilled = 47215,
				GoshnarCrueltyKilled = 47217,
				GoshnarGreedKilled = 47219,
				GoshnarMegalomaniaAccess = 47220,
				GoshnarMegalomaniaKilled = 47222,
				QuestReward = 47223,
				OutfitReward = 47224,
				MountReward = 47225,
			},
		},
		U12_60 = { -- update 12.60 - Reserved Storages 47501 - 47600
			APiratesTail = {
				QuestLine = 47501,
				-- FAMILY: Eustacio and the Pirat raids (lib/others/family_pirates_tail.lua)
				RaidPoints = 47502, -- Eustacio's score
				FlintstoneTime = 47503, -- os.time() of the last greenish flintstone from Eustacio
				OrbTime = 47504, -- os.time() of the last magical water orb from Eustacio
				RaidCredit = 47505, -- points earned in the raid RaidSerial (at most 300)
				RaidSerial = 47506, -- start time of the raid RaidCredit belongs to
				-- FAMILY: Rascacoon (lib/others/family_pirates_tail.lua, scripts/family/rascacoon.lua)
				TrustPoints = 47507, -- Tik'hi Tak'he's trust points
				Rascacoon = 47508, -- 1 helping the colony, 2 trusted friend (1200 spent: the ship teleport, Tentugly's door)
				MemoryTime = 47509, -- os.time() when the memory test may be taken again
				SupplyTime = 47510, -- os.time() when the supply mission may be done again
				StealthTime = 47511, -- os.time() when the stealth mission may be done again
				RascacoonShortcut = 47512,
				TentuglyKilled = 47513,
				TentuglyDoor = 47514,
				CheesyKey = 47515, -- FAMILY: the cheesy key was given (first victory over Tentugly's Head, BR)
				RatmiralKilled = 47516, -- FAMILY: Ratmiral Blackwhiskers defeated (Tik'hi gives the Rascoohan outfit, BR)
			},
			RascoohanOutfits = {},
		},
		U12_70 = { -- update 12.70 - Reserved Storages 47601 - 47800
			AdventuresOfGalthen = {
				AccessDoor = 47601,
				-- FAMILY: Galthen and the Lost Queen (2026-11-23; lib/others/family_galthen.lua).
				-- Free in this block after these: 47612-47800.
				LostQueen = 47602, -- story: 1 Kesar, 2 Lesh, 3 Spectulus, 4 Alphonse, 5 Lion access, 6 kettle, 7 Yselda killed, 8 reported, 9 tulip delivered
				Fingers = 47603, -- carnisylvan fingers put into the soup kettle (20)
				Barks = 47604, -- carnisylvan barks (10)
				Teeth = 47605, -- human teeth (2)
				Outcome = 47606, -- best Yselda kill: 1 saplings died, 2 saplings alive
				Tulip = 47607, -- 1 Kesar gave the violet tulip, 2 delivered
				JohnPermission = 47608, -- 1 Kesar sent you to John
				JohnAddon = 47609, -- 1 John gave the first addon
				Questline = 47610, -- quest log
				Outfit = 47611, -- 1 Kesar gave the outfit
			},
			CitizenOfIssaviOutfits = {},
			RoyalBounaceanAdvisorOutfits = {},
			-- FAMILY: Too Hot to Handle (2026-11-29; lib/others/family_too_hot.lua); 47620-47649 of this block.
			TooHotToHandle = {
				Questline = 47620, -- 1 favour, 2 Brodraem's job, 3 repaired, 4 diremaws seen, 5 news told, 6 shield
				Sarcophagi = 47621, -- cleaned (5)
				Columns = 47622, -- repaired (3)
				Floors = 47623, -- holes filled (4)
				Coffin = 47624, -- os.time() of the last tools from the coffin
				ShieldLevel = 47625, -- 1-7
				Shield = 47626, -- what is left of the crystal shield
				Heat = 47627, -- heat level
				Layers = 47628, -- protective layers
				Splinters = 47629, -- crystal splinters
			},
		},
		U12_80 = { -- update 12.80 - Reserved Storages 47801 - 47850
			RoyalCostumeOutfits = {},
			-- FAMILY: 25 Years of Tibia (2026-12-05; lib/others/family_twenty_five_years.lua); 47801-47810 of this block.
			TwentyFiveYears = {
				Questline = 47801, -- 1 time machine, 2 lion statue, 3 Secret Library, 4 Oramond (machine broken), 5 repaired
			},
		},
		U12_90 = { -- update 12.90 - Reserved Storages 47851 - 47900
			PrimalOrdeal = {
				QuestLine = 47851,
				Bosses = {
					MagmaBubbleKilled = 47853,
					ThePrimalMenaceKilled = 47855,
				},
			},
			-- FAMILY: Within the Tides (2026-12-01; lib/others/family_within_the_tides.lua); 47860-47899 of this block.
			WithinTheTides = {
				Questline = 47860, -- Of Feathers and Flowers: 1 Tarun, 2 parchment, 3 Tarun's report, 4 Gilmak, 5 talisman, 6 Marapur
				SilverHand = 47861, -- chest taken (os.time)
				GoldenHand = 47862,
				Message = 47863,
				BronzeHand = 47864,
				Coastal = 47865, -- Coastal Concerns: 1 Nilavarna, 2 Dhira's ingredients, 3 cure given, 4 kill task, 5 Timira, 6 water lily
				CoastalKills = 47866,
				TimiraRedeemed = 47867,
				MoonMint = 47868, -- plant used (os.time)
				Lovers = 47869, -- Star-Crossed Lovers: 1 Candra asked, 3 Kusuma, 4 done
				Tarisu = 47870, -- 1 asked about the wedding, 2 omens named
				Vrisaki = 47871, -- 1 asked about the wedding, 2 omens named
				Udu = 47872, -- 1 access, 2 wheel repaired, 3 lens asked, 4 chart given, 5 chart complete
				CandraOmens = 47873, -- bits: 1 blessed water, 2 moonshine pearl
				NihakaOmens = 47874, -- bits: 1 coral vow flower, 2 damselfly
				KusumaKilled = 47875,
				Charts = 47876, -- bits: 1 turtle, 2 crab, 4 rose
				Flags = 47877, -- bits: 1 damselflies found dead, 2 pond melted, 4 wheel slowed, 8 kit given
				Eggs = 47878, -- Mountainous Matters II: 1 Saraki, 2 Kaumudi, 3 Vrisaki's chisel, 4 spirits strengthened, 5 vision, 6 eggs returned, 7 Saraki's Timira, 8 done
				EggOffers = 47879, -- bits: 1 parder fur, 2 canary feather, 4 ice flowers
			},
		},
		U13_10 = { -- update 13.10 - Reserved Storages 47901 - 47951
			CradleOfMonsters = {
				QuestLine = 47901,
				Access = {
					Ingol = 47902,
					LowerIngol = 47903,
					Monster = 47904,
					MutatedAbomination = 47905,
				},
			},
		},
		U13_20 = { -- update 13.20 - Reserved Storages 47952 - 47970
			RottenBlood = {
				AccessDoor = 47952,
			},
		},
		-- FAMILY: Gaia Family server, 20 Years a Cook Quest (update 13.30, 2026-12-08). Upstream has no 13.30 block; we use
		-- the free part of the 13.20 reserve (47953 - 47970). Used by data-otservbr-global/lib/others/family_twenty_years_cook.lua.
		U13_30 = {
			TwentyYearsACook = {
				Questline = 47953, -- 1 Cheaty, 2 Draccoon: Ratha, 3 Ratha found, 4 Ghost Hunt, 5 done, 6 the rack, 7 drunk, 8 Fryclops, 9 launched, 10 crystals (part 2)
			},
		},
		-- FAMILY: Gaia Family server, The Rise of Podzilla (update 13.40, 2026-12-02) - Reserved Storages 47971 - 47999.
		-- Used by data-otservbr-global/lib/others/family_podzilla.lua and quest catalog 072.
		U13_40 = {
			Podzilla = {
				Questline = 47971, -- 1 Gunther, 2 sea journey done, 3 Atui, 4 Two Lips (Crimson Death Blossom), 5 Crimson Death Blossom done, 6 the Bloom protected, 7 Two Lips: the heart, 8 the heart healed, 9 Two Lips: go deeper, 10 Sprout Sentinel: For the Sprout, 11 sprouts saved, 12 Sentinel: cocoons, 13 cocoons done, 14 Sentinel: Coin Toss, 15 Coin Toss done, 16 The Rootkraken killed, 17 Two Lips gave the Rootwalker outfit (part 4)
				RootEaten = 47972, -- 1 after eating a demon root
				RootsEaten = 47973, -- demon roots eaten (Holzkopf at 100)
				RootsCut = 47974, -- Crimson Death Blossom: corrupted roots cut (10)
				JourneyRest = 47975, -- os.time() until another try of the sea journey
				SproutRest = 47976, -- os.time() until another try of For the Sprout (2 hours after a failure, BR)
				PupatedKilled = 47977, -- pupated rootthings killed for Symbiosis (20)
			},
		},
		-- FAMILY: Gaia Family server, Edron City Tasks (Daniel Steelsoul) - Reserved Storages 48600 - 48799.
		-- Used by data-otservbr-global/scripts/family/edron_tasks.lua and quest catalog 053.
		FamilyEdronTasks = {
			Questline = 48600,
			-- times each task was finished (-1 never taken, 0 taken but not finished yet); 48601 - 48613
			Times = {
				Trolls = 48601,
				Goblins = 48602,
				Rotworms = 48603,
				Cyclopes = 48604,
				Orcs = 48605,
				Dwarves = 48606,
				Treelings = 48607,
				Wyverns = 48608,
				Undead = 48609,
				Lycanthropes = 48610,
				Heroes = 48611,
				Dragons = 48612,
				Demons = 48613,
			},
			-- new tasks: state (-1 never, 0 active, 1 finished), kill count, then one counter per creature
			-- (base + 2 + creature index - 1); 10 storages per task, 48620 - 48709
			Orcs = 48620,
			Dwarves = 48630,
			Treelings = 48640,
			Wyverns = 48650,
			Undead = 48660,
			Lycanthropes = 48670,
			Heroes = 48680,
			Dragons = 48690,
			Demons = 48700,
		},
		-- FAMILY: Sinatuki (Grimlund), green perches and rainbow trouts eaten so far (0 - 100)
		FamilySinatuki = {
			Fish = 48710,
		},
		-- FAMILY: Waterskin of Mead barrel in the Formorgar Mines (1 = taken)
		FamilyWaterskinOfMead = {
			Reward = 48711,
		},
		-- FAMILY: The Spirit Will Get You (Cranky Lizard Crone): mission -1 none, 1 searching, 2 done; pages 1 = found
		FamilySpiritWillGetYou = {
			Mission = 48712,
			Pages = { 48713, 48714, 48715 },
		},
		-- FAMILY: Pilgrimage of Ashes: mission -1 none, 1 on the pilgrimage, 2 done; discount used per blessing id
		FamilyPilgrimageOfAshes = {
			Mission = 48716,
			Discount = { [2] = 48717, [3] = 48718, [4] = 48719, [5] = 48720, [6] = 48721 },
		},
		-- FAMILY: Venore Daily Tasks (Norman the Foreman), lib/others/family_venore_tasks.lua:
		-- tasks -1/0 free, 1 taken, 2 done, 3 reported today; kills, machines and deliveries
		-- are progress counters / bit masks; bonus 1 = paid today
		FamilyVenoreTasks = {
			Questline = 48722,
			Sabotage = 48723,
			Maintenance = 48724,
			Pathfinder = 48725,
			Kills = 48726,
			Machines = 48727,
			Deliveries = 48728,
			Bonus = 48729,
		},
		-- FAMILY: Top of the City (ours, 2026-10-25; scripts/family/top_of_the_city.lua)
		FamilyTopOfTheCity = {
			Mission = 48730, -- 1 chase, 2 crate for Jimmy, 3 chest for Iriana, 4 done; also the action id of Jimmy's door
			AssassinsCalled = 48731,
		},
		-- FAMILY: Cartography 101 (ours, 2026-10-26; scripts/family/cartography_101.lua)
		-- (48732-48733 are action ids of Top of the City, kept free here)
		FamilyCartography = {
			Mission = 48734, -- 1 charting, 2 done (achievement given)
			Charted = 48735, -- bit mask of the charted locations
		},
		-- FAMILY: Dragon Slayer Outfits (ours, 2026-10-26; lib/others/family_dragon_slayer.lua)
		FamilyDragonSlayer = {
			Mission = 48736, -- 1 asked Big Ben, 2 outfit, 3 first addon, 4 second addon
		},
		-- FAMILY: Grimvale Quest, The Curse Spreads (ours, 2026-10-28; lib/others/family_grimvale.lua)
		-- (48743 is the action id of the box with Milos' note, kept free here)
		FamilyCurseSpreads = {
			Mission = 48737, -- 1-12, see lib/others/family_grimvale.lua
			Notes = 48738, -- bit mask of Milos' notes taken (1 gold, 2 silver, 4 shadow bite, 8 scribbled note)
			Totems = 48739, -- bit mask of the cleansed totems (1 Krailos, 2 Banuta, 4 Vengoth)
			Leaders = 48740, -- bit mask of the were-beast leaders killed during the mission
			Ritual = 48741, -- 1 = ritual in the Grimvale ruins performed
			Brew = 48742, -- ingredients put into the apparatus so far (0-3)
		},
		-- FAMILY: Grimvale Quest, An Ancient Feud (ours, 2026-10-28; lib/others/family_ancient_feud.lua)
		FamilyAncientFeud = {
			Mission = 48744, -- 1-14, see lib/others/family_ancient_feud.lua
			Clues = 48745, -- bit mask: 1 pool of blood, 2 skulls on a stonepile, 4 blood-stained pagoda, 8 a Skull named the leader
			Kills = 48746, -- werehyaenas and werehyaena shamans killed during the mission (up to 300)
			Phrase = 48747, -- 1 = the phrase was said at the door of the Lion Sanctum
		},
		-- FAMILY: Grimvale Quest, shared quest log start (set by any of its missions)
		FamilyGrimvale = {
			Questline = 48748,
		},
		-- FAMILY: Grimvale Quest, The Curse of the Full Moon (ours, 2026-10-28; lib/others/family_full_moon.lua)
		FamilyFullMoon = {
			Mission = 48749, -- 1 in progress, 2 Were-Creatures and Moonshadow done (Feroxa's lair open), 3 Feroxa defeated
			Blossoms = 48750, -- purple nightshade blossoms delivered to Maeryn (-1: not asked yet)
			Kills = 48751, -- were-creatures killed (up to 50; back to 0 when Feroxa is defeated)
			PlantWait = { 48752, 48753, 48754 }, -- os.time() until each blooming nightshade can be harvested again
			VeinWait = 48755, -- os.time() until the next try at a silver vein
		},
		-- FAMILY: The Explorer Society, The Frozen Trench (2026-11-01; npc/lurik.lua, scripts/family/frozen_trench.lua)
		FamilyFrozenTrench = {
			Mission = 48756, -- 1 accepted with Lurik, 2 found the frozen human, 3 reported (Sea Scout)
		},
		-- FAMILY: The Order of the Cobra, completed (2026-11-01; scripts/family/cobra_bastion.lua)
		-- (48759 is the action id of Greig's ledger, kept free here)
		FamilyCobraBastion = {
			Chess = 48757, -- 1 = solved the chess riddle (may pass Scarlett's metal wall)
			KeyBag = 48758, -- 1 = took the bag with Key 0303 from the pile of bones
			CurseLifted = 48760, -- 1 = tossed a coin in the treasure room (2026-11-02; scripts/family/cobra_bastion_secrets.lua)
			FirePass = 48761, -- 1 = may pass the fire wall east of the Custodian once (set by his death)
		},
		-- FAMILY: Blood Brothers Quest, missions 5-10 and extras (2026-11-02; lib/others/family_blood_brothers.lua)
		-- (missions 1-4 keep the upstream Storage.Quest.U8_4.BloodBrothers storages)
		FamilyBloodBrothers = {
			Mission05 = 48762, -- 1 find a blood crystal, 2 charge it, 3 go to the castle spots, 4 attuned (inside), 5 reported
			Mission06 = 48763, -- 1 find the diary, 2 reported
			Mission07 = 48764, -- 1 Boreth, 2 reported
			Mission08 = 48765, -- 1 Lersatio, 2 reported
			Mission09 = 48766, -- 1 Marziel, 2 reported
			Mission10 = 48767, -- 1 Arthei, 2 reported (vampiric crest)
			Marks = 48768, -- bit mask of the 8 spots on Julius' map (bits 0-7); bits 8-11 = spots already paid for
			Finds = 48769, -- bit mask: 1-32 diary pages found (II-VII), 64 blood crystal chest, 128 diary book,
			-- 256 blood goblet, 512 ghost's tear, 1024-32768 pages delivered to Julius (II-VII), 65536 garden door,
			-- 131072 a crystal was charged by A Wandering Soul
		},
		-- FAMILY: Rathleton Quest, Marvin's voting and citizen ranks (2026-11-08; lib/others/family_rathleton.lua)
		-- (the votes still to cast stay in the upstream Storage.Quest.U10_50.OramondQuest.VotingPoints)
		FamilyRathleton = {
			VotesCast = 48770, -- votes cast at Marvin in total (topics and the Dark Trails funding vote)
			Rank = 48771, -- 1 commoner, 2 inhabitant, 3 citizen, 4 squire
			StatusLog = 48772, -- 1 = Marvin put the citizen status in the quest log
			Voted = 48773, -- bit mask of the options voted at least once (FamilyRathleton.topics, bits 0-11)
		},
		-- FAMILY: Oramond Quest kill and delivery tasks (2026-11-08; lib/others/family_oramond_tasks.lua).
		-- Kill counts: -1 = never started, else kills since the last report.
		FamilyOramondTasks = {
			Rot = 48788, -- Taking the Rot Out (Terrence)
			Beast = 48789, -- The Name of the Beast (Terrence)
			Minor = 48790, -- The Minor Taurs (Terrence)
			Gargoyles = 48791, -- Rust in Peace (Terrence)
			Major = 48792, -- The Major Taurs (Terrence)
			Bandits = 48793, -- Nature's Balance (Drystan Wildweed)
			Capsules = 48794, -- The Glooth Bandits (Elbert): 1 asked, 2 capsules delivered at least once
			Sabotage = 48795, -- Sabotage (Terrence): armor racks destroyed since the last report
			Turnips = 48796, -- Rathleton Turnip Party (Terrence): crates sunk since the last report
			Communication = 48797, -- Communication Breakdown (Doubleday): 1 asked, 2 vial filled
			Combinatorics = 48798, -- Combinatorics (Doubleday): 1 = started (details in player KV family-oramond)
			Merlay = 48799, -- Dr Merlay's Misery: 1 letters given, 2 mixture shown
			-- 48614-48619 are free between the Edron task blocks
			Statues = 48614, -- Four Demanding Statues (Elbert): 1 asked, 2 warlock dead, 3 letter found, 4 done
			Plague = 48615, -- The Mutated Glooth Plague (Georgia Rainbird): 1 device given, 2 antidote told, 3 eight pools done
			Gloud = 48616, -- The Gloud Ship (Zeronex): 1 cloth, 2 gloo, 3 gas bag, 4 done; tasks 5 harvesting, 6 concocting, 7 retrieving
			Gloothworms = 48617, -- Tending Gloothworms (Wesley): 1 read the machine, 2 report, 3-6 task, 7 done for today
		},
		-- FAMILY: The Order of the Lion (2026-11-09; lib/others/family_order_of_the_lion.lua). The mission itself
		-- uses the upstream Storage.Quest.U12_40.TheOrderOfTheLion.QuestLine (1-12); details in player KV family-lion.
		-- (48619 is the action id of the usurpers' ledger and map, kept free here; the Family range is full)
		FamilyOrderOfTheLion = {
			Hero = 48618, -- 1 = Hero of Bounac; also the action id of the Bounac doors sealed until then
		},
		-- FAMILY: In Service of Yalahar fixes (lib/others/family_in_service_of_yalahar.lua)
		FamilyInServiceOfYalahar = {
			Side03 = 48780, -- side taken in Mission 03: 1 Palimuth, 2 Azerus
			Side04 = 48781,
			Side05 = 48782,
			Side06 = 48783,
			Side07 = 48784,
			Side08 = 48785,
			Guards = 48786, -- Mission 02 bit mask: 1 Tony, 2 Hal, 4 Bruce, 8 Reed, 16 Barry, 32 Oliver, 64 Peter
			Told = 48787, -- bit mask: 1 Azerus heard the Mission 07 report of Palimuth's side
		},
		-- FAMILY: The Postman Missions Quest fixes (lib/others/family_postman.lua)
		FamilyPostman = {
			Bones = 48774, -- Mission 04: bones handed to Kevin so far (one by one or all)
			LokurSent = 48775, -- Mission 07: 1 = Lokur sent the player to Kroox
		},
		U14_15 = { -- update 14.15 - Reserved Storages 49101 - 49150
			TheWayOfTheMonk = {
				QuestLine = 49101,
				ShrinesCount = 49102,
				DawnportFirstShrine = 49103,
				DawnportSecondShrine = 49104,
				DawnportThirdShrine = 49105,
				DawnportFourthShrine = 49106,
				Missions = {
					TreeFoldPath = 49107,
				},
			},
		},
	},
	-- Reserved storage from 63951 - 63999
	ThaisExhibition = {
		FriendshipAmulet = 63951,
		HandPuppets = 63952,
		EpaminondasDoll = 63953,
		NorsemanDoll = 63954,
		BookwormDoll = 63955,
		GoldenNewspaper = 63956,
		TibiacityEncyclopedia = 63957,
		GoldenFalcon = 63958,
		DragonGoblet = 63959,
		FerumbrasDoll = 63960,
		FrozenHeart = 63961,
		DrakenDoll = 63962,
		MusicBox = 63963,
		DurinTheAlmighty = 63964,
		DragonEye = 63965,
		MemoryBox = 63966,
		NobleSword = 63967,
		MedusaSkull = 63968,
		MathmasterShield = 63969,
		Imortus = 63970,
		OldRadio = 63971,
		EpicWisdom = 63972,
		DreadDoll = 63973,
		PhoenixStatue = 63974,
		OrcsJawShredder = 63975,
		BagOfOrientalSpices = 63976,
		TibiorasBox = 63977,
	},

	VipSystem = {
		OnlineCoinsGain = 150002,
		OnlineTokensGain = 150003,
	},
}

GlobalStorage = {
	Feroxa = {
		-- Reserved storage from 60020 - 60029
		Chance = 60020,
		Active = 60021,
	},
	HeroRathleton = {
		-- Reserved storage from 60070 - 60089
		FirstMachines = 60070,
		SecondMachines = 60071,
		ThirdMachines = 60072,
		FourthMachines = 60073,
		DeepRunning = 60074,
		HorrorRunning = 60075,
		LavaRunning = 60076,
		LavaCounter = 60077,
		MaxxenRunning = 60078,
		TentacleWave = 60079,
		DevourerWave = 60080,
		GloothWave = 60081,
		LavaChange = 60082,
		FastWay = 24867,
	},
	TheOrderOfTheLion = {
		-- Reserved storage from 60170 - 60171
		Drume = {
			TotalLionCommanders = 60170, -- Global
			TotalUsurperCommanders = 60171, -- Global
		},
	},
	HeartOfDestruction = {
		-- Reserved storage from 60172 - 60190
		ChargedAnomaly = 60172,
		ForeshockHealth = 60173,
		AftershockHealth = 60174,
		ForeshockStage = 60175,
		AftershockStage = 60176,
		RuptureResonanceStage = 60177,
		RuptureResonanceActive = 60178,
		EradicatorWeak = 60179,
		EradicatorReleaseT = 60180,
		OutburstStage = 60181,
		OutburstHealth = 60182,
		OutburstChargingKilled = 60183,
	},
	WorldBoard = {
		NightmareIsle = {
			AnkrahmunNorth = 60191,
			DarashiaNorth = 60192,
			DarashiaWest = 60193,
		},
	},
	FuryGates = 65000,
	Yakchal = 65001,
	PitsOfInfernoLevers = 65002,
	NaginataStone = 65003,
	ExpBoost = 65004,
	SwordOfFury = 65005,
	GloothFairyTimer = 65006,
	TheMummysCurse = 65008,
	OberonEventTime = 65009,
	PrinceDrazzakEventTime = 65010,
	ScarlettEtzelEventTime = 65011,
	Inquisition = 65013,
	Yasir = 65014,
	IceCrack = 65016,
	UglyMonster = 65017,
	KeysUpdate = 40000, -- Reserved storage from 40000 - 40000
}

startupGlobalStorages = {
	Storage.Quest.U7_4.TheAncientTombs.AshmunrahSwitchesGlobalStorage,
	Storage.Quest.U7_4.TheAncientTombs.DiprathSwitchesGlobalStorage,
	Storage.Quest.U7_4.TheAncientTombs.ThalasSwitchesGlobalStorage,
	GlobalStorage.HeroRathleton.FirstMachines,
	GlobalStorage.HeroRathleton.SecondMachines,
	GlobalStorage.HeroRathleton.ThirdMachines,
	GlobalStorage.HeroRathleton.DeepRunning,
	GlobalStorage.HeroRathleton.HorrorRunning,
	GlobalStorage.HeroRathleton.LavaRunning,
	GlobalStorage.HeroRathleton.MaxxenRunning,
	GlobalStorage.HeroRathleton.LavaCounter,
	GlobalStorage.HeroRathleton.FourthMachines,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal1,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal2,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal3,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal4,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal5,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal6,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal7,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.Crystal8,
	Storage.Quest.U10_90.FerumbrasAscension.Crystals.AllCrystals,
	Storage.Quest.U10_90.FerumbrasAscension.FerumbrasEssence,
	GlobalStorage.Feroxa.Active,
	Storage.Quest.U10_90.FerumbrasAscension.Habitats.AllHabitats,
	Storage.Quest.U10_90.FerumbrasAscension.Elements.Active,
	Storage.Quest.U10_90.FerumbrasAscension.Elements.First,
	Storage.Quest.U10_90.FerumbrasAscension.Elements.Second,
	Storage.Quest.U10_90.FerumbrasAscension.Elements.Third,
	Storage.Quest.U10_90.FerumbrasAscension.Elements.Done,
}
