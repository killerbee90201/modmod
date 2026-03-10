

PrefabFiles = {
-------PRE A NEW REIGN
    --"juicyberrybush", (ressources_content)
    --"berries_juicy", (ressources_content)
    --"berries_juicy_cooked", (ressources_content)
    --"dug_berrybush_juicy", (ressources_content)
	--"grassgekko", (ressources_content)
	--"grassgekkoherd", (ressources_content)
	--"twiggytree", (ressources_content)
	--"twiggy_nut", (ressources_content)
	--"twiggy_nut_sapling", (ressources_content)
	--"new_crops", (food_content)
	--"new_recipes", (food_content)
	--"new_batcave", (cave_content)
	--"wormlight_plant", (cave_content)
	--"wormlight_lesser", (cave_content)
	--"new_cave_entrance", (cave_content)
	--"hutch", (cave_content)
	--"hutch_fishbowl", (cave_content)
	--"new_cave_exit", (cave_content)
	--"turf_dragonfly", [ROG, HAM] (heat_content)
	--"new_fx", [ROG, SW]  (heat_content)
	--"waterballoon", [ROG, SW]  (heat_content)
	--"fan_wheel", [ROG, SW, HAM] (heat_content)
	--"minifan", [ROG, SW, HAM] (heat_content)
	--"lavae_egg", [ROG] (heat_content)
	--"lavae_tooth", [ROG] (heat_content)
	--"lavae_pet", [ROG] (heat_content)
	
---A Litle Fixer Upper
	--"shadowmeteor", (meteor_shower_activated)
	--"meteorwarning", (meteor_shower_activated)
	--"burntground", (meteor_shower_activated)
	--"new_rocks", [ROG] (moon_content)
	--"moonrocknugget", [ROG] (moon_content)
	--"new_walls", [ROG] (moon_content)
	--"moonrockcrater", [ROG] (moon_content)
	--"mooneye", [ROG] (moon_content)
	--"new_staff", [ROG] (moon_content)
	--"new_stafflight", [ROG] (moon_content)
	--"moonbase", [ROG] (moon_content)
	--"positronbeam", [ROG] (moon_content)
	--"moonrock_pieces", [ROG] (moon_content)
	--"gargoyles", [ROG] (moon_content)
	--"new_hound", [ROG] (moon_content)
	--"moonpig", [ROG] (moon_content)
	--"sculptures", (shadow_content)
	--"sculpture_pieces", (shadow_content)
	--"statue_marble", (shadow_content)
	
--Varglet Small Update	
	--"warglet", [ROG] (warglet_activated)
	
--WartAndAll	
	--"toadstool_cap", (toadstool_content)
	--"toadstool", (toadstool_content)
	--"mushroombomb", (toadstool_content)
	--"sporebomb", (toadstool_content)
	--"sporecloud", (toadstool_content)
	--"mushroomsprout", (toadstool_content)
	--"shroom_skin", (toadstool_content)
	--"mushtree_spores", (toadstool_content)
	--"new_hats", (toadstool_content)
	--"new_blueprint", (toadstool_content)
	--"mushroom_light", (toadstool_content)
	--"scarecrow", [ROG+] (toadstool_content)
	--"new_birds", [ROG+] (toadstool_content)
	--"dragonfurnace", (heat_content)
	--"new_feathers", [ROG+] (toadstool_content)
	--"new_blowdart", [ROG+] (toadstool_content)
	--"electrichitsparks", [ROG+] (toadstool_content)
}

-------------------------------- PRE A New REIGN
local cave_content = GetModConfigData("cave_content")
local heat_content = GetModConfigData("heat_content") and (GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC)) 
local ressources_content = GetModConfigData("ressources_content")
local food_content = GetModConfigData("food_content")

if cave_content then
    table.insert(PrefabFiles, "new_batcave")
    table.insert(PrefabFiles, "wormlight_plant")
    table.insert(PrefabFiles, "wormlight_lesser")
    table.insert(PrefabFiles, "new_cave_entrance")
    table.insert(PrefabFiles, "hutch")
    table.insert(PrefabFiles, "hutch_fishbowl")
    table.insert(PrefabFiles, "new_cave_exit")
end

if ressources_content then
    table.insert(PrefabFiles, "juicyberrybush")
    table.insert(PrefabFiles, "berries_juicy")
    table.insert(PrefabFiles, "berries_juicy_cooked")
    table.insert(PrefabFiles, "dug_berrybush_juicy")
    table.insert(PrefabFiles, "grassgekko")
    table.insert(PrefabFiles, "grassgekkoherd")
    table.insert(PrefabFiles, "twiggytree")
    table.insert(PrefabFiles, "twiggy_nut")
    table.insert(PrefabFiles, "twiggy_nut_sapling")
end

if food_content then
    table.insert(PrefabFiles, "new_crops")
    table.insert(PrefabFiles, "new_recipes")
end

if heat_content then 
	--Need Dragonfly Scales
    table.insert(PrefabFiles, "turf_dragonfly")
end

if heat_content then 
	--Need Wetness, Ice, Mosquitoes
    table.insert(PrefabFiles, "new_fx")
    table.insert(PrefabFiles, "waterballoon")
end

if heat_content then 
	--Need Overheating
    table.insert(PrefabFiles, "fan_wheel")
    table.insert(PrefabFiles, "minifan")
end

if heat_content then 
	--Need Dragonfly
    table.insert(PrefabFiles, "lavae_egg")
    table.insert(PrefabFiles, "lavae_tooth")
    table.insert(PrefabFiles, "lavae_pet")
end

if food_content then
	AddIngredientValues({"berries_juicy"}, {fruit=.5}, true)
	AddIngredientValues({"garlic"}, {veggie=1}, true)
	AddIngredientValues({"onion"}, {veggie=1}, true)
	AddIngredientValues({"potato"}, {veggie=1}, true)
	AddIngredientValues({"pepper"}, {veggie=1}, true)
	AddIngredientValues({"tomato"}, {veggie=1}, true)
end

if cave_content then
	AddIngredientValues({"wormlight_lesser"}, {fruit=.5})
end

Assets = 
{
--PREANewReign
	--InventoryImage
    Asset("IMAGE", "images/inventoryimages/twiggytree_nut.tex"),
    Asset("ATLAS", "images/inventoryimages/twiggytree_nut.xml"),
    Asset("IMAGE", "images/inventoryimages/wormlight_lesser.tex"),
    Asset("ATLAS", "images/inventoryimages/wormlight_lesser.xml"),
    Asset("IMAGE", "images/inventoryimages/hutch_fishbowl.tex"),
    Asset("ATLAS", "images/inventoryimages/hutch_fishbowl.xml"),
    Asset("IMAGE", "images/inventoryimages/hutch_fishbowl_dead.tex"),
    Asset("ATLAS", "images/inventoryimages/hutch_fishbowl_dead.xml"),
	Asset("IMAGE", "images/inventoryimages/waterballoon.tex"),
	Asset("ATLAS", "images/inventoryimages/waterballoon.xml"),
	Asset("IMAGE", "images/inventoryimages/minifan.tex"),
	Asset("ATLAS", "images/inventoryimages/minifan.xml"),
	Asset("IMAGE", "images/inventoryimages/lavae_egg.tex"),
	Asset("ATLAS", "images/inventoryimages/lavae_egg.xml"),
	Asset("IMAGE", "images/inventoryimages/lavae_tooth.tex"),
	Asset("ATLAS", "images/inventoryimages/lavae_tooth.xml"),
	--Minimap
	Asset("IMAGE", "minimap/juicyberrybush.tex"),
	Asset("ATLAS", "minimap/juicyberrybush.xml"),
	Asset("IMAGE", "minimap/twiggytree.tex"),
	Asset("ATLAS", "minimap/twiggytree.xml"),
	Asset("IMAGE", "minimap/twiggytree_stump.tex"),
	Asset("ATLAS", "minimap/twiggytree_stump.xml"),
	Asset("ATLAS", "minimap/twiggytree_burnt.xml"),
	Asset("ATLAS", "minimap/twiggytree_burnt.xml"),
	Asset("IMAGE", "minimap/new_batcave.tex"),
	Asset("ATLAS", "minimap/new_batcave.xml"),
	Asset("IMAGE", "minimap/hutch.tex"),
	Asset("ATLAS", "minimap/hutch.xml"),
	Asset("IMAGE", "minimap/hutch_pufferfish.tex"),
	Asset("ATLAS", "minimap/hutch_pufferfish.xml"),
	Asset("IMAGE", "minimap/hutch_musicbox.tex"),
	Asset("ATLAS", "minimap/hutch_musicbox.xml"),
	Asset("IMAGE", "minimap/hutch_fishbowl.tex"),
	Asset("ATLAS", "minimap/hutch_fishbowl.xml"),
----
	--Little Fixer Upper 
	--InventoryImage
	Asset("IMAGE", "images/inventoryimages/moonrocknugget.tex"),
	Asset("ATLAS", "images/inventoryimages/moonrocknugget.xml"),
	Asset("IMAGE", "images/inventoryimages/wall_moonrock.tex"),
	Asset("ATLAS", "images/inventoryimages/wall_moonrock.xml"),
	Asset("IMAGE", "images/inventoryimages/moonrockcrater.tex"),
	Asset("ATLAS", "images/inventoryimages/moonrockcrater.xml"),
	Asset("IMAGE", "images/inventoryimages/redmooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/redmooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/greenmooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/greenmooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/bluemooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/bluemooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/orangemooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/orangemooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/yellowmooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/yellowmooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/purplemooneye.tex"),
	Asset("ATLAS", "images/inventoryimages/purplemooneye.xml"),
	Asset("IMAGE", "images/inventoryimages/opalstaff.tex"),
	Asset("ATLAS", "images/inventoryimages/opalstaff.xml"),
	--minimap
	Asset("IMAGE", "minimap/moon_rock.tex"),
	Asset("ATLAS", "minimap/moon_rock.xml"),
	Asset("IMAGE", "minimap/redmooneye_minimap.tex"),
	Asset("ATLAS", "minimap/redmooneye_minimap.xml"),
	Asset("IMAGE", "minimap/greenmooneye_minimap.tex"),
	Asset("ATLAS", "minimap/greenmooneye_minimap.xml"),
	Asset("IMAGE", "minimap/bluemooneye_minimap.tex"),
	Asset("ATLAS", "minimap/bluemooneye_minimap.xml"),
	Asset("IMAGE", "minimap/orangemooneye_minimap.tex"),
	Asset("ATLAS", "minimap/orangemooneye_minimap.xml"),
	Asset("IMAGE", "minimap/yellowmooneye_minimap.tex"),
	Asset("ATLAS", "minimap/yellowmooneye_minimap.xml"),
	Asset("IMAGE", "minimap/purplemooneye_minimap.tex"),
	Asset("ATLAS", "minimap/purplemooneye_minimap.xml"),
	Asset("IMAGE", "minimap/moonbase.tex"),
	Asset("ATLAS", "minimap/moonbase.xml"),
	Asset("IMAGE", "minimap/sculpture_rook.tex"),
	Asset("ATLAS", "minimap/sculpture_rook.xml"),
	Asset("IMAGE", "minimap/sculpture_knight.tex"),
	Asset("ATLAS", "minimap/sculpture_knight.xml"),
	Asset("IMAGE", "minimap/sculpture_bishop.tex"),
	Asset("ATLAS", "minimap/sculpture_bishop.xml"),
	Asset("IMAGE", "minimap/sculpture_rooknose.tex"),
	Asset("ATLAS", "minimap/sculpture_rooknose.xml"),
	Asset("IMAGE", "minimap/sculpture_knighthead.tex"),
	Asset("ATLAS", "minimap/sculpture_knighthead.xml"),
	Asset("IMAGE", "minimap/sculpture_bishophead.tex"),
	Asset("ATLAS", "minimap/sculpture_bishophead.xml"),
	Asset("IMAGE", "minimap/statue_small.tex"),
	Asset("ATLAS", "minimap/statue_small.xml"),
	
--WartAndAll
--Inventory
	Asset("IMAGE", "images/inventoryimages/shroom_skin.tex"),
	Asset("ATLAS", "images/inventoryimages/shroom_skin.xml"),
	Asset("IMAGE", "images/inventoryimages/spore_small.tex"),
	Asset("ATLAS", "images/inventoryimages/spore_small.xml"),
	Asset("IMAGE", "images/inventoryimages/spore_tall.tex"),
	Asset("ATLAS", "images/inventoryimages/spore_tall.xml"),
	Asset("IMAGE", "images/inventoryimages/spore_medium.tex"),
	Asset("ATLAS", "images/inventoryimages/spore_medium.xml"),
	Asset("IMAGE", "images/inventoryimages/hat_red_mushroom.tex"),
	Asset("ATLAS", "images/inventoryimages/hat_red_mushroom.xml"),
	Asset("IMAGE", "images/inventoryimages/hat_green_mushroom.tex"),
	Asset("ATLAS", "images/inventoryimages/hat_green_mushroom.xml"),
	Asset("IMAGE", "images/inventoryimages/hat_blue_mushroom.tex"),
	Asset("ATLAS", "images/inventoryimages/hat_blue_mushroom.xml"),
	Asset("IMAGE", "images/inventoryimages/mushroom_light.tex"),
	Asset("ATLAS", "images/inventoryimages/mushroom_light.xml"),
	Asset("IMAGE", "images/inventoryimages/mushroom_light2.tex"),
	Asset("ATLAS", "images/inventoryimages/mushroom_light2.xml"),
	Asset("IMAGE", "images/inventoryimages/scarecrow.tex"),
	Asset("ATLAS", "images/inventoryimages/scarecrow.xml"),
	Asset("IMAGE", "images/inventoryimages/canary.tex"),
	Asset("ATLAS", "images/inventoryimages/canary.xml"),
	Asset("IMAGE", "images/inventoryimages/dragonfly_furnace.tex"),
	Asset("ATLAS", "images/inventoryimages/dragonfly_furnace.xml"),
	Asset("IMAGE", "images/inventoryimages/feather_canary.tex"),
	Asset("ATLAS", "images/inventoryimages/feather_canary.xml"),
	Asset("IMAGE", "images/inventoryimages/blowdart_yellow.tex"),
	Asset("ATLAS", "images/inventoryimages/blowdart_yellow.xml"),
--Minimap
	Asset("IMAGE", "minimap/toadstool_hole.tex"),
	Asset("ATLAS", "minimap/toadstool_hole.xml"),
	Asset("IMAGE", "minimap/toadstool_cap.tex"),
	Asset("ATLAS", "minimap/toadstool_cap.xml"),
	Asset("IMAGE", "minimap/scarecrow.tex"),
	Asset("ATLAS", "minimap/scarecrow.xml"),
	Asset("IMAGE", "minimap/dragonfly_furnace.tex"),
	Asset("ATLAS", "minimap/dragonfly_furnace.xml"),
--Anim
    Asset("ANIM", "anim/mushroom_tree_med_bloom.zip"),
    Asset("ANIM", "anim/mushroom_tree_small_bloom.zip"),
    Asset("ANIM", "anim/mushroom_tree_tall_bloom.zip"),
}

--PREANewReign
AddMinimapAtlas("minimap/juicyberrybush.xml")
AddMinimapAtlas("minimap/twiggytree.xml")
AddMinimapAtlas("minimap/twiggytree_stump.xml")
AddMinimapAtlas("minimap/twiggytree_burnt.xml")
AddMinimapAtlas("minimap/new_batcave.xml")
AddMinimapAtlas("minimap/hutch.xml")
AddMinimapAtlas("minimap/hutch_pufferfish.xml")
AddMinimapAtlas("minimap/hutch_musicbox.xml")
AddMinimapAtlas("minimap/hutch_fishbowl.xml")

--Little Fixer Upper
AddMinimapAtlas("minimap/moon_rock.xml")
AddMinimapAtlas("minimap/redmooneye_minimap.xml")
AddMinimapAtlas("minimap/greenmooneye_minimap.xml")
AddMinimapAtlas("minimap/bluemooneye_minimap.xml")
AddMinimapAtlas("minimap/orangemooneye_minimap.xml")
AddMinimapAtlas("minimap/yellowmooneye_minimap.xml")
AddMinimapAtlas("minimap/purplemooneye_minimap.xml")
AddMinimapAtlas("minimap/moonbase.xml")
AddMinimapAtlas("minimap/sculpture_rook.xml")
AddMinimapAtlas("minimap/sculpture_knight.xml")
AddMinimapAtlas("minimap/sculpture_bishop.xml")
AddMinimapAtlas("minimap/sculpture_rooknose.xml")
AddMinimapAtlas("minimap/sculpture_knighthead.xml")
AddMinimapAtlas("minimap/sculpture_bishophead.xml")
AddMinimapAtlas("minimap/statue_small.xml")

--WartAndAll
AddMinimapAtlas("minimap/toadstool_hole.xml")
AddMinimapAtlas("minimap/toadstool_cap.xml")
AddMinimapAtlas("minimap/scarecrow.xml")
AddMinimapAtlas("minimap/dragonfly_furnace.xml")

--Juicy Berry Bush
GLOBAL.TUNING.BERRY_JUICY_REGROW_TIME =  GLOBAL.TUNING.TOTAL_DAY_TIME * 9
GLOBAL.TUNING.BERRY_JUICY_REGROW_INCREASE = GLOBAL.TUNING.TOTAL_DAY_TIME*.5
GLOBAL.TUNING.BERRY_JUICY_REGROW_VARIANCE = GLOBAL.TUNING.TOTAL_DAY_TIME*2
GLOBAL.TUNING.BERRYBUSH_JUICY_CYCLES = 3

--Grass Gecko
GLOBAL.TUNING.GRASSGEKKO_LIFE = 150
GLOBAL.TUNING.GRASSGEKKO_WALK_SPEED = 1 --0.5
GLOBAL.TUNING.GRASSGEKKO_RUN_SPEED = 10
GLOBAL.TUNING.GRASSGEKKO_REGROW_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME*2
GLOBAL.TUNING.GRASSGEKKO_REGROW_INCREASE = GLOBAL.TUNING.TOTAL_DAY_TIME*.5
GLOBAL.TUNING.GRASSGEKKO_REGROW_VARIANCE = GLOBAL.TUNING.TOTAL_DAY_TIME
GLOBAL.TUNING.GRASSGEKKO_CYCLES = 3
GLOBAL.TUNING.GRASSGEKKO_MORPH_DELAY = GLOBAL.TUNING.TOTAL_DAY_TIME * 25
GLOBAL.TUNING.GRASSGEKKO_MORPH_DELAY_VARIANCE = GLOBAL.TUNING.TOTAL_DAY_TIME * 5
GLOBAL.TUNING.GRASSGEKKO_MORPH_CHANCE = 1 / 100
GLOBAL.TUNING.GRASSGEKKO_MORPH_ENABLED = true
GLOBAL.TUNING.GRASSGEKKO_DENSITY_RANGE = 20
GLOBAL.TUNING.GRASSGEKKO_MAX_DENSITY = 6

GLOBAL.TUNING.MIN_CATNAP_INTERVAL = 30
GLOBAL.TUNING.MAX_CATNAP_INTERVAL = 120
GLOBAL.TUNING.MIN_CATNAP_LENGTH = 20
GLOBAL.TUNING.MAX_CATNAP_LENGTH = 40

--Twiggy Tree
GLOBAL.TUNING.DAY_TIME = GLOBAL.TUNING.SEG_TIME * GLOBAL.TUNING.DAY_SEGS_DEFAULT
GLOBAL.TUNING.TWIGGY_TREE_GROW_TIME =
{
	{base=1.5*GLOBAL.TUNING.DAY_TIME, random=0.5*GLOBAL.TUNING.DAY_TIME},   --short
	{base=3*GLOBAL.TUNING.DAY_TIME, random=1*GLOBAL.TUNING.DAY_TIME},   --normal
	{base=3*GLOBAL.TUNING.DAY_TIME, random=1*GLOBAL.TUNING.DAY_TIME},   --tall
	{base=5*GLOBAL.TUNING.DAY_TIME, random=0.5*GLOBAL.TUNING.DAY_TIME}   --old
}

GLOBAL.TUNING.TWIGGY_TREE_REGROWTH = {
	OFFSPRING_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 8,
	DESOLATION_RESPAWN_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 50,
	DEAD_DECAY_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 30,
}

--BatCave
GLOBAL.TUNING.BATCAVE_REGEN_PERIOD = GLOBAL.TUNING.SEG_TIME * 4
GLOBAL.TUNING.BATCAVE_SPAWN_PERIOD = 20
GLOBAL.TUNING.BATCAVE_MAX_CHILDREN = 4
GLOBAL.TUNING.BATCAVE_ENABLED = true

GLOBAL.TUNING.CAVE_ENTRANCE_BATS_REGEN_PERIOD = GLOBAL.TUNING.SEG_TIME * 2
GLOBAL.TUNING.CAVE_ENTRANCE_BATS_MAX_CHILDREN = 6
GLOBAL.TUNING.CAVE_ENTRANCE_BATS_ENABLED = true

--Lesser Glow Berry
GLOBAL.TUNING.WORMLIGHT_RADIUS = 3
GLOBAL.TUNING.WORMLIGHT_DURATION = GLOBAL.TUNING.SEG_TIME * 8

GLOBAL.TUNING.WORMLIGHT_PLANT_REGROW_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME*4

--Hutch
local wilson_health = 150
GLOBAL.TUNING.HUTCH_HEALTH = wilson_health * 3
GLOBAL.TUNING.HUTCH_RESPAWN_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 1
GLOBAL.TUNING.HUTCH_HEALTH_REGEN_AMOUNT = (wilson_health*3) * 3/60
GLOBAL.TUNING.HUTCH_HEALTH_REGEN_PERIOD = 3
GLOBAL.TUNING.HUTCH_RADIUS = 1.5
GLOBAL.TUNING.HUTCH_DMG_PERIOD = 1.2
GLOBAL.TUNING.HUTCH_PRICKLY_DAMAGE = 30

--Waterballoon
GLOBAL.TUNING.WATERBALLOON_EXTINGUISH_HEAT_PERCENT = -1
GLOBAL.TUNING.WATERBALLOON_TEMP_REDUCTION = 5
GLOBAL.TUNING.WATERBALLOON_ADD_WETNESS = 20
GLOBAL.TUNING.WATERBALLOON_PROTECTION_TIME = 30

--Whirly Fan
local wilson_attack = 34
GLOBAL.TUNING.MINIFAN_DAMAGE = wilson_attack*.5
GLOBAL.TUNING.MINIFAN_FUEL = GLOBAL.TUNING.DAY_TIME * 0.3
GLOBAL.TUNING.MINIFAN_COOLER = 55

--Lavae
GLOBAL.TUNING.NIGHT_TIME = GLOBAL.TUNING.SEG_TIME * GLOBAL.TUNING.NIGHT_SEGS_DEFAULT
GLOBAL.TUNING.LAVAE_HEALTH = 500
GLOBAL.TUNING.LAVAE_DAMAGE = 50
GLOBAL.TUNING.LAVAE_ATTACK_PERIOD = 4
GLOBAL.TUNING.LAVAE_HIT_RANGE = 3
GLOBAL.TUNING.LAVAE_ATTACK_RANGE = 6
GLOBAL.TUNING.LAVAE_HUNGER_RATE = 50/GLOBAL.TUNING.TOTAL_DAY_TIME
GLOBAL.TUNING.LAVAE_LIFESPAN = 30

GLOBAL.TUNING.LAVAE_HATCH_CRACK_TIME = 10
GLOBAL.TUNING.LAVAE_HATCH_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME*2
--GLOBAL.TUNING.LAVAE_HATCH_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME*0.2
GLOBAL.TUNING.LAVAE_HATCH_FAIL_TIME = GLOBAL.TUNING.NIGHT_TIME

local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING
local RECIPE_GAME_TYPE = GLOBAL.RECIPE_GAME_TYPE

--Food Recipe

if food_content then
	mashedpotatoes =
	{
		name = "mashedpotatoes",
		test = function(cooker, names, tags) return ((names.potato and names.potato > 1) or (names.potato_cooked and names.potato_cooked > 1) or (names.potato and names.potato_cooked)) and (names.garlic or names.garlic_cooked) and not tags.meat and not tags.inedible end,
		priority = 20,
		foodtype = "VEGGIE",
		weight = 1,
		health = TUNING.HEALING_MED,
		hunger = TUNING.CALORIES_LARGE,
		perishtime = TUNING.PERISH_SLOW,
		sanity = TUNING.SANITY_LARGE,
		cooktime = 1,
	}

	pepperpopper =
	{
		name = "pepperpopper",
		test = function(cooker, names, tags) return (names.pepper or names.pepper_cooked) and tags.meat and tags.meat <= 1.5 and not tags.inedible end,
		priority = 20,
		weight = 1,
		foodtype = "MEAT",
		health = TUNING.HEALING_MEDLARGE,
		hunger = TUNING.CALORIES_MED,
		perishtime = TUNING.PERISH_SLOW,
		sanity = -TUNING.SANITY_TINY,
		--temperature = TUNING.HOT_FOOD_BONUS_TEMP,
		--temperatureduration = TUNING.FOOD_TEMP_LONG,
		cooktime = 2,
		--floater = nil,
		--card_def = {ingredients = {{"pepper", 1}, {"smallmeat", 2}, {"potato", 1}} },
	}

	salsa =
	{
		name = "salsa",
		test = function(cooker, names, tags) return (names.tomato or names.tomato_cooked) and (names.onion or names.onion_cooked) and not tags.meat and not tags.inedible and not tags.egg end,
		priority = 20,
		foodtype = "VEGGIE",
		weight = 1,
		health = TUNING.HEALING_SMALL,
		hunger = TUNING.CALORIES_MED,
		perishtime = TUNING.PERISH_SLOW,
		sanity = TUNING.SANITY_LARGE,
		cooktime = 0.5,
		--potlevel = "low",
		--floater = {nil, 0.1, {0.7, 0.6, 0.7}},
	}

	potatotornado =
	{
		name = "potatotornado",
		test = function(cooker, names, tags) return (names.potato or names.potato_cooked) and names.twigs and (not tags.monster or tags.monster <= 1) and not tags.meat and (tags.inedible and tags.inedible <= 2) end,
		priority = 10,
		foodtype = "VEGGIE",
		weight = 1,
		health = TUNING.HEALING_SMALL,
		hunger = TUNING.CALORIES_LARGE,
		perishtime = TUNING.PERISH_MED,
		sanity = TUNING.SANITY_MED,
		cooktime = .75,
		--floater = {nil, 0.05},
	}

	AddCookerRecipe("cookpot", mashedpotatoes)
	AddCookerRecipe("portablecookpot", mashedpotatoes)
	AddCookerRecipe("cookpot", pepperpopper)
	AddCookerRecipe("portablecookpot", pepperpopper)
	AddCookerRecipe("cookpot", salsa)
	AddCookerRecipe("portablecookpot", salsa)
	AddCookerRecipe("cookpot", potatotornado)
	AddCookerRecipe("portablecookpot", potatotornado)
end

--DeconstructRecipe("turf_dragonfly",	{Ingredient("gears", 2), Ingredient("nightmarefuel", 3)})
--Recipe2("turf_dragonfly",					{Ingredient("dragon_scales", 1), Ingredient("cutstone", 1)},											TECH.SCIENCE_TWO,			{numtogive=4})

if heat_content then  
	--Turfs
	--Dragonfly Turf
	--if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) then 
		local NEW_TURFS = { 
		   [GLOBAL.GROUND.SCALE] = "turf_dragonfly",
		}

		AddComponentPostInit("terraformer", function(self)
		local function SpawnTurf(turf, pt)
			if turf then
				local loot = GLOBAL.SpawnPrefab(turf)
				loot.Transform:SetPosition(pt.x, pt.y, pt.z)
				if loot.Physics then
					local angle = math.random()*2*GLOBAL.PI
					loot.Physics:SetVel(2*math.cos(angle), 10, 2*math.sin(angle))
				end
			end
		end

		local _Terraform = self.Terraform
		self.Terraform = function(self, pt)
			if self:CanTerraformPoint(pt) == false then
				return false
			end
			local ground = GLOBAL.GetWorld()
			local original_tile_type = ground.Map:GetTileAtPoint(pt.x, pt.y, pt.z)
			local ret = _Terraform(self, pt)
			if ret == true then
				local turf_prefab = NEW_TURFS[original_tile_type] 
				if turf_prefab ~= nil then
		--			GetWorld():PushEvent("floodblockerremoved",{blocker = inst})
					SpawnTurf(turf_prefab, pt) 
				end
				return true
			end
			return false
		end   end)
	--end

	local ACTIONS = GLOBAL.ACTIONS
	local Action = GLOBAL.Action
	local STRINGS = GLOBAL.STRINGS

	--Waterballoon Action and Attack
	--if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) then 
	local data = {
		mount_enabled = false,
		valid_hold_action = false,
	}
	local TossAction = Action(data, 10, true, true, 8)
	TossAction.str = "Toss"
	TossAction.id = "TOSS"
	TossAction.instant = true
	TossAction.valid_hold_action = false

	local function RemoveInst(inst)
		--inst:Remove()
	end

	local THROW_RANGE = 8  -- Define the max throw range

	local function StartThrowAtDestination(inst)
		StartThrow(inst, inst.targetMovemementThrow)
	end

	-- Store the target position
	local function StartThrow(doer, targetPos)
		if not doer or not targetPos then return end

		local item_in_hand = doer.components.inventory:GetEquippedItem(GLOBAL.EQUIPSLOTS.HANDS)

		if item_in_hand and item_in_hand.prefab == "waterballoon" then
			local playerPos = doer:GetPosition()
			local distance = playerPos:Dist(targetPos)

			if distance > THROW_RANGE then
				-- Compute stop position (THROW_RANGE away from target)
				local direction = (targetPos - playerPos):GetNormalized()
				local stopPosition = targetPos - direction * (THROW_RANGE - 0.5)

				doer.targetMovemementThrow = targetPos
				-- Move player to stop position
				doer.components.locomotor:GoToPoint(stopPosition, nil, true)
				doer.components.locomotor:SetReachDestinationCallback(function()	
					doer:DoTaskInTime(0, function()
						StartThrow(doer, targetPos)
					end)
				end)
				-- Recheck once the player moves
				--doer:DoTaskInTime(0, function()
					--StartThrow(doer, targetPos)
				--end)

				return
			else 
				if not doer.throw_cd then
			-- If player is in range, throw the projectile
					local projectile = doer.components.inventory:DropItem(item_in_hand, false)

					if projectile then
						projectile.components.complexprojectile:Launch(targetPos, doer)
						doer.throw_cd = true
						doer:DoTaskInTime(0.5, function()
							doer.throw_cd = false
						end)
					end
				end
			end
		end
	end

	-- Main action function
	function TossAction.fn(inst, doer)
		if not doer then
			doer = GLOBAL.GetPlayer()
		end

		local reticulePosition = nil
		
		-- Try controller reticule first
		if doer.components.playercontroller ~= nil and doer.components.playercontroller:UsingMouse() == false then
			--reticulePosition = doer.components.playercontroller:GetReticuleTargetPosition()
			local item_in_hand = doer.components.inventory:GetEquippedItem(GLOBAL.EQUIPSLOTS.HANDS)
			if item_in_hand and item_in_hand.prefab == "waterballoon" then
				reticulePosition = item_in_hand.components.reticule.targetpos  -- Set right-click action
			--else
				--self.RMBAction = nil  -- Reset to default if the item is unequipped
			end
		end

		-- Fallback to mouse position
		if not reticulePosition then
			reticulePosition = GLOBAL.TheInput:GetWorldPosition()
		end

		-- Start the throw process
		StartThrow(doer, reticulePosition)

		return true
	end

	local toss = {
		action = TossAction,
		GetActionString = function(self)
			return "Toss"  -- You can customize this string as needed
		end,
		TestForStart = function(self)
		--if self:IsValid() then
			return true
		--end
		end,
		Do = function(self)
		--if self:IsValid() then
			self.action.fn()
		--end
		end
	}


	--function CustomAction:GetActionString()
		--return "Throw Waterballoon"  -- You can customize this string as needed
	--end

	local ACTIONS = GLOBAL.ACTIONS

	AddAction(TossAction)

	--PlayerController:OnUpdate(dt)
	GLOBAL.STRINGS.ACTIONS.TOSS = "Toss"

	AddComponentPostInit("playercontroller", function(self)
		-- Store the original OnUpdate function
		local OldOnUpdate = self.OnUpdate

		function self:OnUpdate(dt)
			-- Call the original function first
			if OldOnUpdate then
				OldOnUpdate(self, dt)
			end

			-- Check if the player has a waterballoon in hand
			local item_in_hand = self.inst.components.inventory:GetEquippedItem(GLOBAL.EQUIPSLOTS.HANDS)

			if item_in_hand and item_in_hand.prefab == "waterballoon" then
				self.RMBaction = toss  -- Set right-click action
			--else
				--self.RMBAction = nil  -- Reset to default if the item is unequipped
			end
		end
		
		local OldDoControllerAltAction = self.DoControllerAltAction

		function self:DoControllerAltAction()
			if OldDoControllerAltAction then
				OldDoControllerAltAction(self)
			end
			
			local item_in_hand = self.inst.components.inventory:GetEquippedItem(GLOBAL.EQUIPSLOTS.HANDS)

			if item_in_hand and item_in_hand.prefab == "waterballoon" then
				self:DoAction(toss)  -- Set right-click action
			end
		end
	end)

	AddComponentPostInit("combat", function(self)
		-- Store the original OnUpdate function
		local OldDoAttack = self.DoAttack
		function self:DoAttack(target_override, weapon, projectile, stimuli, instancemult)
		
			local targ = target_override or self.target
			local weapon = weapon or self:GetWeapon()
			
			if self:CanHitTarget(targ, weapon) then

				self.inst:PushEvent("onattackother", {target = targ, weapon = weapon, projectile = projectile, stimuli = stimuli})
				if weapon and weapon.components.complexprojectile and not projectile then
					
					if not self.inst.throw_cd then
						
						local projectile = self.inst.components.inventory:DropItem(weapon, false)

						if projectile then
							
							projectile.components.complexprojectile:Launch(targ:GetPosition(), self.inst)
							self.inst.throw_cd = true
							self.inst:DoTaskInTime(0.5, function()
								self.inst.throw_cd = false
							end)
						end
					end
				end
			end
			
			if OldDoAttack then
				OldDoAttack(self, target_override, weapon, projectile, stimuli, instancemult)
			end
		end
	end)

	--end

	--Lavae
	
	--if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) then 
	AddPrefabPostInit("charcoal", function(inst)
		if inst then
			-- Add a custom tag to charcoal
			inst:AddTag("edible_BURNT")
			inst:AddComponent("edible")
			inst.components.edible.foodtype = "BURNT"
			inst.components.edible.hungervalue = 20
			inst.components.edible.healthvalue = 20
			inst:AddComponent("tradable")
		end
	end)

	AddPrefabPostInit("ash", function(inst)
		if inst then
			-- Add a custom tag to charcoal
			--inst:AddTag("charcoal")
			inst:AddTag("edible_BURNT")
			inst:AddComponent("edible")
			inst.components.edible.foodtype = "BURNT"
			inst.components.edible.hungervalue = 20
			inst.components.edible.healthvalue = 20
			inst:AddComponent("tradable")
		end
	end)

	AddComponentPostInit("playeractionpicker", function(self)
		-- Store the original OnUpdate function
		local OldSortActionList = self.SortActionList

		function self:SortActionList(actions, target, useitem)
			-- Call the original function first
			if target ~= nil and target.entity then
				if target:HasTag("lavae_pet") then
					--if actions[1].id == "GIVE" and actions[2].id == "COOK" then
						--actions[1].priority = 1
					--end
					for _, action in pairs(actions) do
						if type(action) == "table" and action.id == "COOK" then
							action.priority = 1
						end
					end
				end
			end
			
			
			return OldSortActionList(self, actions, target, useitem)
		end
	end)

	AddPrefabPostInit("dragonfly", function(inst)
		if inst and inst.components.lootdropper then
			local configMultiplier = GetModConfigData("lavae_egg_chance")
			if configMultiplier ~= 0 then
				inst.components.lootdropper:AddChanceLoot("lavae_egg", configMultiplier)
			end
			inst.components.lootdropper:AddChanceLoot("dragonflyfurnace_blueprint", 1)
			--table.insert(GLOBAL.LOOT_TABLES["dragonfly"], {"lavae_egg", 100}) -- 50% chance to drop charcoal
		end
	end)

	--end
		
	AddComponentPostInit("container", function(Container)

		function Container:DestroyContents(onpredestroyitemcallbackfn)
			for k = 1, self.numslots do
				local item = self:RemoveItemBySlot(k)
				if item ~= nil then
					if onpredestroyitemcallbackfn ~= nil then
						onpredestroyitemcallbackfn(self.inst, item)
					end
					if item:IsValid() then
						item:Remove()
					end
				end
			end
		end

		function Container:DestroyContentsConditionally(filterfn, onpredestroyitemcallbackfn)
			if filterfn == nil then
				-- NOTES(JBK): Revert to unconditionally.
				self:DestroyContents(onpredestroyitemcallbackfn)
				return
			end

			for k = 1, self.numslots do
				local testitem = self.slots[k]
				if testitem and filterfn(self.inst, testitem) then
					local item = self:RemoveItemBySlot(k)
					if item ~= nil then
						if onpredestroyitemcallbackfn ~= nil then
							onpredestroyitemcallbackfn(self.inst, item)
						end
						if item:IsValid() then
							item:Remove()
						end
					end
				end
			end
		end

	end)
end
-------------------------------- END PRE A New REIGN

--------------------------------- A Little Fixer Upper

local shadow_content = GetModConfigData("shadow_content")
local moon_content = GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) and GetModConfigData("moon_content")
local meteor_shower_rate = GetModConfigData("meteor_shower_rate")
local meteor_shower_activated = meteor_shower_rate ~= 100

if shadow_content then
    table.insert(PrefabFiles, "sculptures")
    table.insert(PrefabFiles, "sculpture_pieces")
    table.insert(PrefabFiles, "statue_marble")
end

if moon_content then
    table.insert(PrefabFiles, "new_rocks")
    table.insert(PrefabFiles, "moonrocknugget")
    table.insert(PrefabFiles, "new_walls")
    table.insert(PrefabFiles, "moonrockcrater")
    table.insert(PrefabFiles, "mooneye")
    table.insert(PrefabFiles, "new_staff")
    table.insert(PrefabFiles, "new_stafflight")
    table.insert(PrefabFiles, "moonbase")
    table.insert(PrefabFiles, "positronbeam")
    table.insert(PrefabFiles, "moonrock_pieces")
    table.insert(PrefabFiles, "gargoyles")
    table.insert(PrefabFiles, "new_hound")
    table.insert(PrefabFiles, "moonpig")
end

if meteor_shower_activated then
    table.insert(PrefabFiles, "shadowmeteor")
    table.insert(PrefabFiles, "meteorwarning")
    table.insert(PrefabFiles, "burntground")
end
        GLOBAL.TUNING.MOON_CONTENT = moon_content

		--Meteor Shower
        GLOBAL.TUNING.METEOR_DAMAGE = 50
        GLOBAL.TUNING.METEOR_RADIUS = 3.5
        GLOBAL.TUNING.METEOR_SMASH_INVITEM_CHANCE = .75

        GLOBAL.TUNING.METEOR_MEDIUM_CHANCE = .4
        GLOBAL.TUNING.METEOR_LARGE_CHANCE = .2

        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_ALWAYS = 1
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_OFTEN = .6
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_SOMETIMES = .4
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_OCCASIONAL = .3
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_RARE = .2
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_VERYRARE = .12
        GLOBAL.TUNING.METEOR_CHANCE_INVITEM_SUPERRARE = .05

        GLOBAL.TUNING.METEOR_CHANCE_BOULDERROCK = 1
        GLOBAL.TUNING.METEOR_CHANCE_BOULDERFLINTLESS = .3
        GLOBAL.TUNING.METEOR_CHANCE_BOULDERMOON = .15

        GLOBAL.TUNING.METEOR_SHOWER_SPAWN_RADIUS = 60
        GLOBAL.TUNING.METEOR_SHOWER_CLEANUP_BUFFER = 10

        GLOBAL.TUNING.METEOR_SHOWER_OFFSCREEN_MOD = .5

        --GLOBAL.TUNING.METEOR_SHOWER_LVL1_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*6
        --GLOBAL.TUNING.METEOR_SHOWER_LVL1_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME*4
        --GLOBAL.TUNING.METEOR_SHOWER_LVL2_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*9
        --GLOBAL.TUNING.METEOR_SHOWER_LVL2_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME*6
        --GLOBAL.TUNING.METEOR_SHOWER_LVL3_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*12
        --GLOBAL.TUNING.METEOR_SHOWER_LVL3_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME*8
		
        --GLOBAL.TUNING.METEOR_SHOWER_LVL1_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*0.1
        --GLOBAL.TUNING.METEOR_SHOWER_LVL1_VARTIME = 0
        --GLOBAL.TUNING.METEOR_SHOWER_LVL2_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*0.1
        --GLOBAL.TUNING.METEOR_SHOWER_LVL2_VARTIME = 0
        --GLOBAL.TUNING.METEOR_SHOWER_LVL3_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME*0.1
        --GLOBAL.TUNING.METEOR_SHOWER_LVL3_VARTIME = 0

        GLOBAL.TUNING.METEOR_SHOWER_LVL1_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 6/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 4/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 9/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 6/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_BASETIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 12/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_VARTIME = GLOBAL.TUNING.TOTAL_DAY_TIME* 8/2 * meteor_shower_rate + 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_DURATION_BASE = 5
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_DURATIONVAR_MIN = 5
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_DURATIONVAR_MAX = 10
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_METEORSPERSEC_MIN = 2
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_METEORSPERSEC_MAX = 4
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_MEDMETEORS_MIN = 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_MEDMETEORS_MAX = 3
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_LRGMETEORS_MIN = 1
        GLOBAL.TUNING.METEOR_SHOWER_LVL1_LRGMETEORS_MAX = 4

        GLOBAL.TUNING.METEOR_SHOWER_LVL2_DURATION_BASE = 5
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_DURATIONVAR_MIN = 10
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_DURATIONVAR_MAX = 20
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_METEORSPERSEC_MIN = 3
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_METEORSPERSEC_MAX = 7
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_MEDMETEORS_MIN = 2
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_MEDMETEORS_MAX = 4
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_LRGMETEORS_MIN = 2
        GLOBAL.TUNING.METEOR_SHOWER_LVL2_LRGMETEORS_MAX = 7

        GLOBAL.TUNING.METEOR_SHOWER_LVL3_DURATION_BASE = 5
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_DURATIONVAR_MIN = 15
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_DURATIONVAR_MAX = 30
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_METEORSPERSEC_MIN = 4
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_METEORSPERSEC_MAX = 10
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_MEDMETEORS_MIN = 3
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_MEDMETEORS_MAX = 6
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_LRGMETEORS_MIN = 3
        GLOBAL.TUNING.METEOR_SHOWER_LVL3_LRGMETEORS_MAX = 10

		GLOBAL.TUNING.MOONROCKSHELL_CHANCE = 0.35 -- NOTES(JBK): This needs to be slightly bigger than 1 / 3 and I have it set so that 0.3 + CHANCE * 2 = 1.0.

		GLOBAL.TUNING.TWOPI = 2 * math.pi
		
		--Moon lens
        GLOBAL.TUNING.REPAIR_MOONROCK_CRATER_HEALTH = 80
        GLOBAL.TUNING.REPAIR_MOONROCK_CRATER_WORK = 4

		--Moon rock nuget
        GLOBAL.TUNING.REPAIR_MOONROCK_NUGGET_HEALTH = 80/2
        GLOBAL.TUNING.REPAIR_MOONROCK_NUGGET_WORK = 2
		
		--Moon caller Staff
        GLOBAL.TUNING.OPALSTAFF_USES = 50
        GLOBAL.TUNING.OPALSTAFF_STAR_DURATION = GLOBAL.TUNING.TOTAL_DAY_TIME * 2
		
		--Moon base
		GLOBAL.TUNING.MOONBASE_CHARGE_DELAY = 10 --so it won't start right away as it fades to night
        GLOBAL.TUNING.MOONBASE_CHARGE_DURATION = GLOBAL.TUNING.SEG_TIME * 2 - 15.1 --tiny error to make sure it fits within a 2 seg night
        GLOBAL.TUNING.MOONBASE_CHARGE_DURATION1 = 18.7 --18.6, --first stage, to match music length
        GLOBAL.TUNING.MOONBASE_COMPLETE_WORK = 6
        GLOBAL.TUNING.MOONBASE_DAMAGED_WORK = 4
		
		--Gargoyle
		GLOBAL.TUNING.GARGOYLE_MINE = 4
        GLOBAL.TUNING.GARGOYLE_MINE_LOW = 2
        GLOBAL.TUNING.GARGOYLE_REANIMATE_DELAY = .2--6 * FRAMES--FRAMES is not declared at worldgen YO
		
		--Moonhound
		GLOBAL.TUNING.MOONHOUND_HEALTH = 150
        GLOBAL.TUNING.MOONHOUND_DAMAGE = 20
        GLOBAL.TUNING.MOONHOUND_ATTACK_PERIOD = 2
        GLOBAL.TUNING.MOONHOUND_SPEED = 10
        GLOBAL.TUNING.MOONHOUND_AGGRO_DIST = 15
        GLOBAL.TUNING.MOONHOUND_RETURN_DIST = 30
        GLOBAL.TUNING.MOONHOUND_FREEZE_WEAR_OFF_TIME = 3
		
		--Moonpig
        GLOBAL.TUNING.MOONPIG_AGGRO_DIST = 15
        GLOBAL.TUNING.MOONPIG_RETURN_DIST = 30
        GLOBAL.TUNING.MOONPIG_FREEZE_WEAR_OFF_TIME = 3
		
		--Marble Structure
        GLOBAL.TUNING.SCULPTURE_COMPLETE_WORK = 10
        GLOBAL.TUNING.SCULPTURE_COVERED_WORK = 6
        GLOBAL.TUNING.HEAVY_SPEED_MULT = 0.15



local easing = GLOBAL.require("easing")


	AddComponentPostInit("workable", function(self)
		if self.inst then
			self.inst:AddTag("workable")
		end
	end)
	AddComponentPostInit("combat", function(self)
		if self.inst then
			self.inst:AddTag("_combat")
		end
	end)
	
if meteor_shower_activated then
	local MeteorShower = GLOBAL.require("meteorshower")
	local function IsInMosaicBiome(player)
		if player and player.components.area_aware then
			local biome = player.components.area_aware.current_area
			local story = biome.story
			return story == "Dig that rock"
		end
		return false
	end

	local function MyEventFunction(inst)
		--if IsInMosaicBiome(inst) then 
			if inst and not inst:HasTag("meteor_shower") then
				local meteorShower = MeteorShower(inst)
				inst.meteorShower = meteorShower
				--meteorShower:StartShower()
				meteorShower:StartFirstCooldown()
				inst:AddTag("meteor_shower")
			end
		--end
	end

	local event_interval = 5  -- Time in seconds for the event to happen

	local function StartEventTimer(inst)
		GLOBAL.GetPlayer():DoPeriodicTask(event_interval, MyEventFunction, nil, inst)
	end

	local function OnSave(inst, data)
		if inst.meteorShower then
			data.meteor_shower_active = true

			-- Call MeteorShower's OnSave
			if inst.meteorShower.OnSave then
				data.meteor_shower_data = inst.meteorShower:OnSave()
			end
		end

		-- Call old OnSave if it exists
		if inst.oldOnSave then
			inst.oldOnSave(inst, data)
		end
	end

	local function OnLoad(inst, data)
		if data then
			if data.meteor_shower_active then
				inst:AddTag("meteor_shower")

				-- Restore MeteorShower instance
				local meteorShower = MeteorShower(inst)
				inst.meteorShower = meteorShower

				-- Call MeteorShower's OnLoad if data exists
				if data.meteor_shower_data and meteorShower.OnLoad then
					meteorShower:OnLoad(data.meteor_shower_data)
				end
			end
			if inst.oldOnLoad then
				inst.oldOnLoad(inst, data)
			end
		end
	end

	local function ModifyPlayer(inst)
		-- Preserve existing OnSave function
		if inst.OnSave then
			inst.oldOnSave = inst.OnSave
		end
		if inst.OnLoad then
			inst.oldOnLoad = inst.OnLoad
		end
		inst.OnSave = OnSave
		inst.OnLoad = OnLoad
		inst:DoTaskInTime(1, function()
							MyEventFunction(inst)
						end)
		--MyEventFunction(inst)
		--StartEventTimer(inst)
	end

	AddPlayerPostInit(ModifyPlayer)
end

AddPrefabPostInit("yellowstaff", function(inst)
	if inst then
		inst:AddComponent("tradable")
	end
end)

AddComponentPostInit("combat", function(self)
		-- Store the original OnUpdate function
		self.lastwasattackedtime = 0
		local OldGetAttacked = self.GetAttacked
		function self:GetAttacked(attacker, damage, weapon, stimuli, spdamage)
			if OldGetAttacked then
				OldGetAttacked(self, attacker, damage, weapon, stimuli, spdamage)
			end
			self.lastwasattackedtime = GLOBAL.GetTime()
		end
		
		function self:GetLastAttackedTime()
			return self.lastwasattackedtime
		end
	end)
	
	AddComponentPostInit("playeractionpicker", function(self)
    local _GetRightClickActions = self.GetRightClickActions

    function self:GetRightClickActions(target_ent, position)
        local actions = _GetRightClickActions(self, target_ent, position)

        local chestItem = self.inst.components.inventory:GetEquippedItem(GLOBAL.EQUIPSLOTS.BODY)

        if chestItem and chestItem:IsValid() and chestItem.prefab and string.find(chestItem.prefab, "sculpture") and target_ent then
            -- Match the sculpture part with the correct sculpture
            local valid = false

            if chestItem.prefab == "sculpture_rooknose" and string.find(target_ent.prefab, "sculpture_rook") then
                valid = true
            elseif chestItem.prefab == "sculpture_bishophead" and string.find(target_ent.prefab, "sculpture_bishop") then
                valid = true
            elseif chestItem.prefab == "sculpture_knighthead" and string.find(target_ent.prefab,"sculpture_knight") then
                valid = true
            end

            if valid then
                local extraActions = self:GetUseItemActions(target_ent, chestItem, true)
                if extraActions then
                    for _, act in ipairs(extraActions) do
                        table.insert(actions, 1, act)
                    end
                end
            end
        end

        return actions
    end
end)

AddComponentPostInit("inventory", function(self)
    local _Equip = self.Equip

    function self:Equip(item, old_to_active)
        if item and item.components.equippable then
            local slot = item.components.equippable.equipslot

            if slot == GLOBAL.EQUIPSLOTS.HANDS then
                -- Check if the body slot contains a sculpture piece
                local bodyItem = self:GetEquippedItem(GLOBAL.EQUIPSLOTS.BODY)
                if bodyItem and bodyItem:HasTag("sculpture_piece") then
                    -- Drop the sculpture item
                    self:DropItem(bodyItem)
                end
            end
        end

        return _Equip(self, item, old_to_active)
    end
end)

--[UTILITARY]
function SpawnPrefabOnPlayer(player)
	local x, y, z = player.Transform:GetWorldPosition()
	local creature = GLOBAL.SpawnPrefab("twiggy_normal")
	creature.Transform:SetPosition( x, y, z )	
end

--AddSimPostInit(SpawnPrefabOnPlayer)

----------------------------------------------- Varglet Update

local warglet_health = GetModConfigData("warglet_health")
local warglet_activated = warglet_health ~= 0

if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) and warglet_activated then 
	--Need Warg
    table.insert(PrefabFiles, "warglet")
end
GLOBAL.TUNING.WARGLET_HEALTH = warglet_health or 400
GLOBAL.TUNING.WARGLET_BASE_HOUND_AMOUNT = 1
GLOBAL.TUNING.WARGLET_MAX_HOUND_AMOUNT = 3
GLOBAL.TUNING.HOUND_FIND_CARCASS_DELAY = 10
GLOBAL.TUNING.WARG_NEARBY_PLAYERS_DIST = 30

if warglet_activated then 
	local function ShouldUpgrade(amount, wave_pre_upgraded)
		if amount >= 8 then
			return math.random() < 0.7
		elseif amount == 7 then
			return math.random() < 0.3
		elseif amount == 6 then
			return math.random() < 0.15
		elseif amount == 5 then
			return math.random() < 0.05
		end
		return false
	end

	AddComponentPostInit("hounded", function(self)
		
		local OldPlanNextHoundAttack = self.PlanNextHoundAttack
		
		function self:PlanNextHoundAttack() 
			if OldPlanNextHoundAttack then
				OldPlanNextHoundAttack(self)
			end
			self.totalhoundstorelease = self.houndstorelease
		end
		

		if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) then
			function self:ReleaseHoundWarglet(dt)
				local pt = GLOBAL.Vector3(GLOBAL.GetPlayer().Transform:GetWorldPosition())
				
				local spawn_pt = self:GetSpawnPoint(pt)
				
				if spawn_pt then
					local prefab = "hound"
					local day = GLOBAL.GetClock().numcycles
					local special_hound_chance = self:GetSpecialHoundChance()
					if GLOBAL.GetSeasonManager() and GLOBAL.GetSeasonManager():IsSummer() then
						special_hound_chance = special_hound_chance * 1.5
					end
					
					if math.random() < special_hound_chance then
						if GLOBAL.GetSeasonManager():IsWinter() or GLOBAL.GetSeasonManager():IsSpring() then
							prefab = "icehound"
						else
							prefab = "firehound"
						end
					end	
					
					local hound = GLOBAL.SpawnPrefab(prefab)
					if hound then
						hound.Physics:Teleport(spawn_pt:Get())
						hound:FacePoint(pt)
						hound.components.combat:SuggestTarget(GLOBAL.GetPlayer())
					end
				end
			end
			function self:ReleaseHound(dt)
				local pt = GLOBAL.Vector3(GLOBAL.GetPlayer().Transform:GetWorldPosition())
				
				local spawn_pt = self:GetSpawnPoint(pt)
				
				if spawn_pt then
					self.houndstorelease = self.houndstorelease - 1
					
					local prefab = "hound"
					local day = GLOBAL.GetClock().numcycles
					local special_hound_chance = self:GetSpecialHoundChance()
					if GLOBAL.GetSeasonManager() and GLOBAL.GetSeasonManager():IsSummer() then
						special_hound_chance = special_hound_chance * 1.5
					end
					
					local should_spawn_varglet = ShouldUpgrade(self.houndstorelease + 1, self.totalhoundstorelease)
					
					if should_spawn_varglet then
						self.houndstorelease = self.houndstorelease - 4
						prefab = "warglet"
					else
						if math.random() < special_hound_chance then
							if GLOBAL.GetSeasonManager():IsWinter() or GLOBAL.GetSeasonManager():IsSpring() then
								prefab = "icehound"
							else
								prefab = "firehound"
							end
						end	
					end
					
					local hound = GLOBAL.SpawnPrefab(prefab)
					if hound then
						hound.Physics:Teleport(spawn_pt:Get())
						hound:FacePoint(pt)
						hound.components.combat:SuggestTarget(GLOBAL.GetPlayer())
					end
				end
			end
		elseif GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) then
			
			local function getHoundPrefab(inst, canUpgrade)
				local sm = GLOBAL.GetSeasonManager()
				local ambibious = false
				local prefab = "hound"	

				if sm:IsTropical() then
					prefab = "crocodog"       
					ambibious = true
				end

				local special_hound_chance = inst:GetSpecialHoundChance()
				if sm:IsTropical() then
					if math.random() < special_hound_chance then	
						if GLOBAL.GetWorld().components.flooding and GLOBAL.GetWorld().components.flooding.mode == "flood" then
							prefab = "watercrocodog"				
							ambibious = true
						elseif sm:IsDrySeason() then
							prefab = "poisoncrocodog"
							ambibious = true
						end			
					end
				else
					if GLOBAL.GetSeasonManager() and GLOBAL.GetSeasonManager():IsSummer() then
						special_hound_chance = special_hound_chance * 1.5
					end
					
					local should_spawn_varglet = canUpgrade and ShouldUpgrade(self.houndstorelease + 1, self.totalhoundstorelease)
					
					if should_spawn_varglet then
						self.houndstorelease = self.houndstorelease - 4
						prefab = "warglet"
					else
						if math.random() < special_hound_chance then
							if sm:IsWinter() or sm:IsSpring() then
								prefab = "icehound"
							else
								prefab = "firehound"
							end
						end
					end
				end
				return prefab, ambibious
			end
			
			local function SpawnHoundPrefab(inst, canUpgrade)
				local prefab = getHoundPrefab(inst, canUpgrade)
				return GLOBAL.SpawnPrefab(prefab)
			end
			
			function self:ReleaseHound(dt)
				local pt = GLOBAL.Vector3(GLOBAL.GetPlayer().Transform:GetWorldPosition())
				local spawn_pt = self:GetHoundSpawnPoint(pt)

				if spawn_pt then
					self.houndstorelease = self.houndstorelease - 1
					local hound = SpawnHoundPrefab(self, true)
					if hound then
						hound.Physics:Teleport(spawn_pt:Get())
						hound:FacePoint(pt)
						hound.components.combat:SuggestTarget(GLOBAL.GetPlayer())
					end
				end
			end 
			
			function self:ReleaseHoundWarglet(dt)
				local pt = GLOBAL.Vector3(GLOBAL.GetPlayer().Transform:GetWorldPosition())
				local spawn_pt = self:GetHoundSpawnPoint(pt)

				if spawn_pt then
					local hound = SpawnHoundPrefab(self, false)
					if hound then
						hound.Physics:Teleport(spawn_pt:Get())
						hound:FacePoint(pt)
						hound.components.combat:SuggestTarget(GLOBAL.GetPlayer())
					end
				end
			end 
		end
	end)
end

--------------------WartAndAll

local toadstool_health = GetModConfigData("toadstool_health")
local toadstool_tree_amount = GetModConfigData("toadstool_tree_amount")
local toadstool_content = GetModConfigData("toadstool_content")
--local toadstool_content_ROG_PLUS = GetModConfigData("toadstool_content") and (GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC))
	
if toadstool_content then
    table.insert(PrefabFiles, "toadstool_cap")
    table.insert(PrefabFiles, "toadstool")
    table.insert(PrefabFiles, "mushroombomb")
    table.insert(PrefabFiles, "sporebomb")
    table.insert(PrefabFiles, "sporecloud")
    table.insert(PrefabFiles, "mushroomsprout")
    table.insert(PrefabFiles, "shroom_skin")
    table.insert(PrefabFiles, "mushtree_spores")
    table.insert(PrefabFiles, "new_hats")
    table.insert(PrefabFiles, "mushroom_light")
    table.insert(PrefabFiles, "new_blueprint")
    table.insert(PrefabFiles, "scarecrow")
    table.insert(PrefabFiles, "new_birds")
    table.insert(PrefabFiles, "new_blowdart") 
    table.insert(PrefabFiles, "electrichitsparks")
    table.insert(PrefabFiles, "new_feathers")
end

if heat_content then
    table.insert(PrefabFiles, "dragonfurnace")
end

--GLOBAL.TUNING.TOADSTOOL_HEALTH = 52500
GLOBAL.TUNING.TOADSTOOL_HEALTH = toadstool_health or 7500
GLOBAL.TUNING.TOADSTOOL_ATTACK_RANGE = 7
GLOBAL.TUNING.TOADSTOOL_EPICSCARE_RANGE = 10
GLOBAL.TUNING.TOADSTOOL_DEAGGRO_DIST = 25
GLOBAL.TUNING.TOADSTOOL_AGGRO_DIST = 15
GLOBAL.TUNING.TOADSTOOL_RESPAWN_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 20
GLOBAL.TUNING.TOADSTOOL_SPAWN_TIME = 10
GLOBAL.TUNING.SPAWN_TOADSTOOL = true

--TOADSTOOL stats are scaled by level [0..3] and phase [1..3]
GLOBAL.TUNING.TOADSTOOL_SPEED_LVL =
{
	[0] = .6,
	[1] = .8,
	[2] = 1.2,
	[3] = 3.2,
}
GLOBAL.TUNING.TOADSTOOL_DAMAGE_LVL =
{
	[0] = 100,
	[1] = 120,
	[2] = 150,
	[3] = 250,
}
GLOBAL.TUNING.TOADSTOOL_ATTACK_PERIOD_LVL =
{
	[0] = 3.5,
	[1] = 3,
	[2] = 2.5,
	[3] = 2,
}
GLOBAL.TUNING.TOADSTOOL_ABSORPTION_LVL =
{
	[0] = 0,
	[1] = .2,
	[2] = .4,
	[3] = .8,
}
GLOBAL.TUNING.TOADSTOOL_HIT_RECOVERY_LVL =
{
	[0] = 1,
	[1] = 1.5,
	[2] = 2,
	[3] = 3,
}

GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_MIN_RANGE = 4
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_MAX_RANGE = 8.75
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_RADIUS = 3.5
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_CD = 5
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_COUNT_PHASE =
{
	[1] = 4,
	[2] = 5,
	[3] = 6,
}
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_VAR_LVL =
{
	[0] = 0,
	[1] = 1,
	[2] = 2,
	[3] = 3,
}
GLOBAL.TUNING.TOADSTOOL_MUSHROOMBOMB_CHAIN_LVL =
{
	[0] = 1,
	[1] = 2,
	[2] = 3,
	[3] = 5,
}

GLOBAL.TUNING.TOADSTOOL_SPOREBOMB_ATTACK_RANGE = 10
GLOBAL.TUNING.TOADSTOOL_SPOREBOMB_HIT_RANGE = 14
GLOBAL.TUNING.TOADSTOOL_SPOREBOMB_TIMER = 3.5
GLOBAL.TUNING.TOADSTOOL_SPOREBOMB_TARGETS_PHASE =
{
	[1] = 1,
	[2] = 2,
	[3] = 2,
}
GLOBAL.TUNING.TOADSTOOL_SPOREBOMB_CD_PHASE =
{
	[1] = 14,
	[2] = 10,
	[3] = 10,
}

GLOBAL.TUNING.TOADSTOOL_SPORECLOUD_DAMAGE = 20
GLOBAL.TUNING.TOADSTOOL_SPORECLOUD_ROT = .07
GLOBAL.TUNING.TOADSTOOL_SPORECLOUD_RADIUS = 3.5
GLOBAL.TUNING.TOADSTOOL_SPORECLOUD_TICK = 1
GLOBAL.TUNING.TOADSTOOL_SPORECLOUD_LIFETIME = 60

--GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_NUM = 8
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_NUM = toadstool_tree_amount or 4
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_MIN_RANGE = 6
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_MAX_RANGE = 10
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_TICK = 2
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_DURATION = 15
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_CD = 45
GLOBAL.TUNING.TOADSTOOL_MUSHROOMSPROUT_CHOPS = 10

GLOBAL.TUNING.TOADSTOOL_POUND_CD = 20
GLOBAL.TUNING.TOADSTOOL_ABILITY_INTRO_CD = 10

GLOBAL.TUNING.TOADSTOOL_DARK_HEALTH = 99999
GLOBAL.TUNING.TOADSTOOL_DARK_MUSHROOMSPROUT_CHOPS = 14
GLOBAL.TUNING.TOADSTOOL_DARK_DAMAGE_LVL =
{
	[0] = 150,
	[1] = 175,
	[2] = 225,
	[3] = 300,
}
GLOBAL.TUNING.TOADSTOOL_DARK_ABSORPTION_LVL =
{
	[0] = 0,
	[1] = .25,
	[2] = .5,
	[3] = .99,
}

GLOBAL.TUNING.DEPLOYSPACING =
{
    DEFAULT = 0,
    MEDIUM = 1,
    LESS = 2,
    NONE = 3,
	PLACER_DEFAULT = 4,
    LARGE = 5,
}

--V2C: Deploy spacing is a legacy system where this is actually the distance
--     between our center point and other objects' center points.
--     For newer things, half of DEPLOYSPACING_RADIUS is used to indicate our
--     actual footprint radius, combined with nearby objects that have called
--     SetDeploySmartRadius (or physics size for inventoryitems) to determine
--     required deploy spacing.
GLOBAL.TUNING.DEPLOYSPACING_RADIUS =
{
    [GLOBAL.TUNING.DEPLOYSPACING.DEFAULT] = 2,
    [GLOBAL.TUNING.DEPLOYSPACING.MEDIUM] = 1,
    [GLOBAL.TUNING.DEPLOYSPACING.LESS] = .75,
    [GLOBAL.TUNING.DEPLOYSPACING.NONE] = 0,
	[GLOBAL.TUNING.DEPLOYSPACING.PLACER_DEFAULT] = 3.2,
    [GLOBAL.TUNING.DEPLOYSPACING.LARGE] = 4.0,
}

GLOBAL.TUNING.MUSHSPORE_PERISH_TIME = GLOBAL.TUNING.SEG_TIME * 3
GLOBAL.TUNING.MUSHSPORE_MAX_DENSITY = 10
GLOBAL.TUNING.MUSHSPORE_MAX_DENSITY_RAD = 20
GLOBAL.TUNING.MUSHSPORE_DENSITY_CHECK_TIME = 15
GLOBAL.TUNING.MUSHSPORE_DENSITY_CHECK_VAR = 15

GLOBAL.TUNING.MUSHROOMHAT_SPORE_TIME = GLOBAL.TUNING.SEG_TIME * 2
GLOBAL.TUNING.MUSHROOMHAT_SLOW_HUNGER = 0.75
GLOBAL.TUNING.MUSHROOMHAT_MOONSPORE_TIME = 1.5
GLOBAL.TUNING.MUSHROOMHAT_MOONSPORE_TIME_VARIANCE = 0.25
GLOBAL.TUNING.MUSHROOMHAT_MOONSPORE_RETALIATION_SPORE_COUNT = 3
GLOBAL.TUNING.MUSHROOMHAT_MOONSPORE_RETALIATION_SPORE_DELAY = 0.25

GLOBAL.TUNING.PERISH_MUSHROOM_LIGHT_MULT = .25

GLOBAL.TUNING.BIRD_CANARY_LURE_DISTANCE = 12

GLOBAL.TUNING.BIRD_PERISH_TIME = GLOBAL.TUNING.TOTAL_DAY_TIME * 5
GLOBAL.TUNING.YELLOW_DART_DAMAGE = 60
GLOBAL.TUNING.YELLOW_DART_DAMAGE_DS = 120

GLOBAL.TUNING.EXPLOSIVE_MAX_RESIST_DAMAGE = 8000
GLOBAL.TUNING.EXPLOSIVE_RESIST_DECAY_TIME = 8
GLOBAL.TUNING.EXPLOSIVE_RESIST_DECAY_DELAY = 2
GLOBAL.TUNING.EXPLOSIVE_MAX_WORKABLE_INVENTORYITEMS = 20


if toadstool_content then

	AddComponentPostInit("health", function(self)
		if self.inst then
			self.inst:AddTag("_health")
		end
	end)

	AddComponentPostInit("perishable", function(self)
		if self.inst then
			self.inst:AddTag("_perishable")
		end
	end)

	local function AddDebuffable(inst)
		inst:AddComponent("debuffable")
	end
	AddPlayerPostInit(AddDebuffable)

	AddComponentPostInit("locomotor", function(self)
			if self.inst then
				self.inst:AddTag("locomotor")
			end
	end)

	AddComponentPostInit("combat", function(self)
		function self:EnableAreaDamage(enable)
			self.areahitdisabled = enable == false
		end
		--local OldDoAttack = self.DoAttack
		--function self:DoAttack(target_override, weapon, projectile, stimuli, instancemult)
			--if not self.areahitdisabled then
				--if OldDoAttack then
					--OldDoAttack(self, target_override, weapon, projectile, stimuli, instancemult)
				--end
			--end
		--end
	end)

	local SEASON_BLOOMING = {
		mushtree_tall   = "winter",  -- Blue
		mushtree_medium = "summer",  -- Red
		mushtree_small  = "spring", -- Green
	}

	local PHASE_BLOOMING = {
		mushtree_tall   = "night",  -- Blue (Winter blooms at night)
		mushtree_medium = "day",    -- Red (Summer blooms during the day)
		mushtree_small  = "dusk",   -- Green (Spring blooms at dusk)
	}

	local SPORE_PREFAB = {
		mushtree_tall   = "spore_tall",
		mushtree_medium = "spore_medium",
		mushtree_small  = "spore_small",
	}

	local BUILD = {
		mushtree_tall   = "mushroom_tree_tall",
		mushtree_medium = "mushroom_tree_med",
		mushtree_small  = "mushroom_tree_small",
	}

	local function onsporespawn(inst, spore)
		if spore and spore:IsValid() then
			spore.Transform:SetPosition(inst.Transform:GetWorldPosition())
		end
	end

	local function swapbuild(inst, treestate, build)
		inst._changetask = nil
		if not inst:HasTag("stump") then
			inst.AnimState:SetBuild(build)
			inst.treestate = treestate
			--if treestate == "BLOOMING" then
				--StartSpores(inst)
			--else
				--StopSpores(inst)
			--end
		end
	end

	local function UpdateBloomingState(inst)
		local TheWorld = GLOBAL.GetWorld()
		local currentSeason = GLOBAL.GetSeasonManager():GetSeasonString()
		local currentPhase = GLOBAL.GetClock():GetPhase()
		local prefab = inst.prefab
		local bloomSeason = SEASON_BLOOMING[prefab]
		local bloomPhase = PHASE_BLOOMING[prefab]
		-- Check for the right season and phase for blooming
		local right_bloom_season = currentSeason == bloomSeason or not (GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC))
		if right_bloom_season and currentPhase == bloomPhase then
			if not inst._blooming and not inst:HasTag("stump") then
				inst._blooming = true
				inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
				local build = BUILD[prefab] .. "_bloom"
				swapbuild(inst, "BLOOMING", build)
				--inst.Light:Enable(true)
				if inst.components.periodicspawner then
					inst.components.periodicspawner:Start()
				end
			end
		else
			if inst._blooming then
				inst._blooming = false
				inst.AnimState:ClearBloomEffectHandle()
				swapbuild(inst, "NON_BLOOMING", BUILD[prefab])
				--inst.Light:Enable(false)
				if inst.components.periodicspawner then
					inst.components.periodicspawner:Stop()
				end
			end
		end
	end

	local function OnPhaseChange(inst)
		-- Optional behavior for phase change (like adjusting intensity or animations)
		UpdateBloomingState(inst)
	end

	local function AddBloomingBehavior(prefabName)
		AddPrefabPostInit(prefabName, function(inst)
			local oldWorkCallback = inst.components.workable.onwork

			-- Define a new wrapped callback
			local function newWorkCallback(inst, worker, workleft)
				-- Call the original work callback first
				if oldWorkCallback then
					oldWorkCallback(inst, worker, workleft)
				end

				-- Custom behavior: If the tree becomes a stump, stop the spores
				if workleft <= 0 then
					if inst._blooming then
						inst._blooming = false
						inst.AnimState:ClearBloomEffectHandle()
						if inst.components.periodicspawner then
							inst.components.periodicspawner:Stop()
						end
					end
				end
			end
			--if not TheWorld.ismastersim then return end
			--local TheWorld = GLOBAL.GetWorld()
			inst._blooming = false

			local sporeprefab = SPORE_PREFAB[prefabName]
			if sporeprefab then
				inst:AddComponent("periodicspawner")
				inst.components.periodicspawner:SetPrefab(sporeprefab)
				inst.components.periodicspawner:SetOnSpawnFn(onsporespawn)
				inst.components.periodicspawner:SetDensityInRange(TUNING.MUSHSPORE_MAX_DENSITY_RAD, TUNING.MUSHSPORE_MAX_DENSITY)
				inst.components.periodicspawner:SetMinimumSpacing(2)
				inst.components.periodicspawner:SetRandomTimes(10, 20)
				inst.components.periodicspawner:Stop()
			end

			--inst:ListenForEvent("seasonChange", function() UpdateBloomingState(inst) end, GLOBAL.GetWorld())
			inst:ListenForEvent("daytime", function() OnPhaseChange(inst) end, GLOBAL.GetWorld())
			inst:ListenForEvent("nighttime", function() OnPhaseChange(inst) end, GLOBAL.GetWorld())
			inst:ListenForEvent("dusktime", function() OnPhaseChange(inst) end, GLOBAL.GetWorld())
			
			-- Set your new wrapped callback
			inst.components.workable:SetOnWorkCallback(newWorkCallback)

			inst:DoTaskInTime(0, function()
				UpdateBloomingState(inst)
				OnPhaseChange(inst)
			end)
		end)
	end

	AddBloomingBehavior("mushtree_tall")
	AddBloomingBehavior("mushtree_medium")
	AddBloomingBehavior("mushtree_small")

	AddPrefabPostInit("lightbulb", function(inst)
		if inst then
			inst:AddTag("lightbattery")
		end
	end)

	AddPrefabPostInit("wormlight", function(inst)
		if inst then
			inst:AddTag("lightbattery")
		end
	end)

	--Assets = 
	--{
		--Asset("ATLAS", "images/inventoryimages/alwaysontikitorch.xml"),
		--Asset( "IMAGE", "minimap/alwaysontikitorch.tex" ),
		--Asset( "ATLAS", "minimap/alwaysontikitorch.xml" ),
		--Asset("ATLAS", "images/inventoryimages/tikitorch.xml"),
	   -- Asset( "IMAGE", "minimap/tikitorch.tex" ),
		--Asset( "ATLAS", "minimap/tikitorch.xml" ),
	--}
	 
	   -- AddMinimapAtlas("minimap/alwaysontikitorch.xml")
		--AddMinimapAtlas("minimap/tikitorch.xml")

	STRINGS = GLOBAL.STRINGS
	RECIPETABS = GLOBAL.RECIPETABS
	Recipe = GLOBAL.Recipe
	Ingredient = GLOBAL.Ingredient
	TECH = GLOBAL.TECH


	--GLOBAL.STRINGS.NAMES.ALWAYSONTIKITORCH = "Always On Tikitorch"
	--STRINGS.RECIPE_DESC.ALWAYSONTIKITORCH = "Light My Way Baby!"
	--GLOBAL.STRINGS.CHARACTERS.GENERIC.DESCRIBE.ALWAYSONTIKITORCH = "The Island Gods Have Blessed Me."
	--GLOBAL.STRINGS.NAMES.TIKITORCH = "Cold Always On Tikitorch"
	--STRINGS.RECIPE_DESC.TIKITORCH = "Light My Cool Way Baby!"
	--GLOBAL.STRINGS.CHARACTERS.GENERIC.DESCRIBE.TIKITORCH = "The Island Gods Have Blessed Me, again!"

	--local repice_musroom_light2 = Recipe("mushroom_light2", {Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"), Ingredient("fertilizer", 1), Ingredient("boards", 1)}, RECIPETABS.LIGHT, TECH.LOST, "mushroom_light2_placer", "mushroom_light2_placer", 0.5)

	--repice_musroom_light2.atlas = "images/inventoryimages/mushroom_light2.xml"
		if GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) 
		or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) 
		then
		local mushroom_light2 = Recipe("mushroom_light2",
	{ 
		Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
		Ingredient("fertilizer", 1),
		Ingredient("boards", 1)
	},
		RECIPETABS.LIGHT, TECH.LOST, GLOBAL.RECIPE_GAME_TYPE.COMMON, "mushroom_light2_placer", 0.5) 
		mushroom_light2.atlas = "images/inventoryimages/mushroom_light2.xml"
		mushroom_light2.image = "mushroom_light2.tex"
		
		local mushroom_light = Recipe("mushroom_light",
	{ 
		Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
		Ingredient("fertilizer", 1),
	},
		RECIPETABS.LIGHT, TECH.LOST, GLOBAL.RECIPE_GAME_TYPE.COMMON, "mushroom_light_placer", 0.5) 
		mushroom_light.atlas = "images/inventoryimages/mushroom_light.xml"
		mushroom_light.image = "mushroom_light.tex"
		
		local scarecrow = Recipe("scarecrow",
	{ 
		Ingredient("pumpkin", 1),
		Ingredient("boards", 3),
		Ingredient("cutgrass", 3)
	},
		RECIPETABS.TOWN, TECH.SCIENCE_ONE, GLOBAL.RECIPE_GAME_TYPE.COMMON, "scarecrow_placer", 1.5) 
		scarecrow.atlas = "images/inventoryimages/scarecrow.xml"
		scarecrow.image = "scarecrow.tex"
		
		local dragonflyfurnace = Recipe("dragonflyfurnace",
	{ 
		Ingredient("redgem", 2),
		Ingredient("charcoal", 10),
		Ingredient("dragon_scales", 1)
	},
		RECIPETABS.LIGHT, TECH.LOST, GLOBAL.RECIPE_GAME_TYPE.COMMON, "dragonflyfurnace_placer", 1.25) 
		dragonflyfurnace.atlas = "images/inventoryimages/dragonfly_furnace.xml"
		dragonflyfurnace.image = "dragonfly_furnace.tex"
	--Recipe2("scarecrow",						{Ingredient("pumpkin", 1), Ingredient("boards", 3), Ingredient("cutgrass", 3)},							TECH.SCIENCE_ONE,			{placer="scarecrow_placer", min_spacing=1.5})
		--local tikitorch = Recipe("tikitorch",
	--{ 
		--Ingredient("log", 3),
		--Ingredient("nitre", 1)
	--},
		--RECIPETABS.LIGHT, TECH.NONE, GLOBAL.RECIPE_GAME_TYPE.COMMON, "tikitorch_placer", 1) 
		--tikitorch.atlas = "images/inventoryimages/tikitorch.xml"
		--tikitorch.sortkey = -1

	else
		if  GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) then
		
			local mushroom_light2 = Recipe("mushroom_light2",
		{ 
			Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
			Ingredient("fertilizer", 1),
			Ingredient("boards", 1)
		},
			RECIPETABS.LIGHT, TECH.LOST, "mushroom_light2_placer", 0.5) 
			mushroom_light2.atlas = "images/inventoryimages/mushroom_light2.xml"
			mushroom_light2.image = "mushroom_light2.tex"
			
			local mushroom_light = Recipe("mushroom_light",
		{ 
			Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
			Ingredient("fertilizer", 1),
		},
			RECIPETABS.LIGHT, TECH.LOST, "mushroom_light_placer", 0.5) 
			mushroom_light.atlas = "images/inventoryimages/mushroom_light.xml"
			mushroom_light.image = "mushroom_light.tex"
		
			local dragonflyfurnace = Recipe("dragonflyfurnace",
		{ 
			Ingredient("redgem", 2),
			Ingredient("charcoal", 10),
			Ingredient("dragon_scales", 1)
		},
			RECIPETABS.LIGHT, TECH.LOST, "dragonflyfurnace_placer", 1.25) 
			dragonflyfurnace.atlas = "images/inventoryimages/dragonfly_furnace.xml"
			dragonflyfurnace.image = "dragonfly_furnace.tex"
		else
		
			local mushroom_light2 = Recipe("mushroom_light2",
		{ 
			Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
			Ingredient("poop", 5),
			Ingredient("boards", 1)
		},
			RECIPETABS.LIGHT, TECH.LOST, "mushroom_light2_placer", 0.5) 
			mushroom_light2.atlas = "images/inventoryimages/mushroom_light2.xml"
			mushroom_light2.image = "mushroom_light2.tex"
			
			local mushroom_light = Recipe("mushroom_light",
		{ 
			Ingredient("shroom_skin", 1, "images/inventoryimages/shroom_skin.xml"),
			Ingredient("poop", 5),
			Ingredient("log", 4),
		},
			RECIPETABS.LIGHT, TECH.LOST, "mushroom_light_placer", 0.5) 
			mushroom_light.atlas = "images/inventoryimages/mushroom_light.xml"
			mushroom_light.image = "mushroom_light.tex"
			
		end
		local scarecrow = Recipe("scarecrow",
		{ 
			Ingredient("pumpkin", 1),
			Ingredient("boards", 3),
			Ingredient("cutgrass", 3)
		},
			RECIPETABS.TOWN, TECH.SCIENCE_ONE, "scarecrow_placer", 1.5) 
			scarecrow.atlas = "images/inventoryimages/scarecrow.xml"
			scarecrow.image = "scarecrow.tex"
	end

	local SCARECROW_TAGS = { "scarecrow" }

	AddComponentPostInit("birdspawner", function(self)
		-- Save original method
		local _OldPickBird = self.PickBird

		-- Replace with wrapper
		self.PickBird = function(self, spawn_point)

			local bird = _OldPickBird(self, spawn_point)

			-- Replace crow with canary if near scarecrow
			if bird == "crow" and spawn_point then
				local x, y, z = spawn_point:Get()
				local targets = GLOBAL.TheSim:FindEntities(x, y, z, GLOBAL.TUNING.BIRD_CANARY_LURE_DISTANCE, SCARECROW_TAGS)

				if #targets > 0 then
					bird = "canary"
				end
			end

			return bird
		end
	end)

end







---------------------------