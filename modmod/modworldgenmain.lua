--[NEW] These lua files are required to setup a new room.
GLOBAL.require("constants")
GLOBAL.require("map/tasks")
GLOBAL.require("map/terrain")

local cave_content = GetModConfigData("cave_content")
local heat_content = GetModConfigData("heat_content")
local ressources_content = GetModConfigData("ressources_content")
local food_content = GetModConfigData("food_content")

if ressources_content then
	--Juicy Berry Bush
	for r, room_data in pairs(GLOBAL.terrain.rooms) do
		
		if type(room_data) == "table" and room_data.contents and room_data.contents.distributeprefabs then
			local dist_prefabs = room_data.contents.distributeprefabs
			if dist_prefabs and dist_prefabs["berrybush"] and dist_prefabs["berrybush"] > 0 then
				local configMultiplier = GetModConfigData("juicyberrybush_amount")
				if configMultiplier ~= 100 then 
					local oldValue = dist_prefabs["berrybush"]
					local berrybush_juicy_value = oldValue / configMultiplier 
					local new_berrybush_value =   oldValue - berrybush_juicy_value
					
					dist_prefabs["berrybush"] = new_berrybush_value
					dist_prefabs["berrybush_juicy"] = berrybush_juicy_value 
				end 
			elseif dist_prefabs and dist_prefabs["berrybush2"] and dist_prefabs["berrybush2"] > 0 then
				local configMultiplier = GetModConfigData("juicyberrybush_amount")
				if configMultiplier ~= 100 then 
					local oldValue = dist_prefabs["berrybush2"]
					local berrybush_juicy_value = oldValue / configMultiplier 
					local new_berrybush_value =   oldValue - berrybush_juicy_value
					
					dist_prefabs["berrybush2"] = new_berrybush_value
					dist_prefabs["berrybush_juicy"] = berrybush_juicy_value 
				end 
			end
		end
	end

	if GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) then
		GLOBAL.terrain.filter.berrybush_juicy =	{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.MARSH, GLOBAL.GROUND.OCEAN_SHALLOW, GLOBAL.GROUND.OCEAN_MEDIUM, GLOBAL.GROUND.OCEAN_DEEP, GLOBAL.GROUND.OCEAN_SHORE, GLOBAL.GROUND.OCEAN_CORAL_SHORE, GLOBAL.GROUND.MANGROVE, GLOBAL.GROUND.MANGROVE_SHORE}
	else
		GLOBAL.terrain.filter.berrybush_juicy =	{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.MARSH, GLOBAL.GROUND.DIRT}
	end
	--Twiggy tree
	for r, room_data in pairs(GLOBAL.terrain.rooms) do
		
		if type(room_data) == "table" and room_data.contents and room_data.contents.distributeprefabs then
			local dist_prefabs = room_data.contents.distributeprefabs
			if dist_prefabs and dist_prefabs["sapling"] and dist_prefabs["sapling"] > 0 then
				local configMultiplier = GetModConfigData("twiggytree_amount")
				if configMultiplier ~= 100 then 
				
					local oldValue = dist_prefabs["sapling"]
					local berrybush_juicy_value = oldValue / configMultiplier 
					local new_berrybush_value =   oldValue - berrybush_juicy_value
					dist_prefabs["sapling"] = new_berrybush_value
					dist_prefabs["twiggytree"] = berrybush_juicy_value 
				end
			end
		end
	end

	GLOBAL.terrain.filter.twiggytree = --	{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK },
		{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, 
	--WORLD_TILES.SCALE, 
	GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.DIRT
	--, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK 
	}--,
	GLOBAL.terrain.filter.twiggy_normal =  --	{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK },
		{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, 
	--WORLD_TILES.SCALE, 
	GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.DIRT
	--, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK 
	}--,
	GLOBAL.terrain.filter.twiggy_short = 	--	{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK },
		{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, 
	--WORLD_TILES.SCALE, 
	GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.DIRT
	--, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK 
	}--,
	GLOBAL.terrain.filter.twiggy_tall = 	--	{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK },
		{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, 
	--WORLD_TILES.SCALE, 
	GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.DIRT
	--, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK 
	}--,

	--Gekkos
	local task = GLOBAL.tasks.GetTaskByName("Dig that rock", GLOBAL.tasks.sampletasks)
	if task then 
		local configMultiplier = GetModConfigData("gekko_amount")
		AddRoom("Rocky_Gekko", {
		colour={r=.55,g=.75,b=.75,a=.50},
		value = GLOBAL.GROUND.DIRT,
		tags = {"ExitPiece", "Chester_Eyebone"},
		contents =  {
			countprefabs= 
			{
				grassgekko = 8 * configMultiplier,
			},
			distributepercent = .1,
			distributeprefabs=
			{
				rock1 = 2,
				rock2 = 2,
				tallbirdnest=.1,
				spiderden=.01,
				blue_mushroom = .002,
			},
		}
		})
		
		task.room_choices["Rocky_Gekko"] = 1
	end

end

if cave_content then
	--Wormlight_plant
	for r, room_data in pairs(GLOBAL.terrain.rooms) do
		if room_data.value == GLOBAL.GROUND.MUD then
			if type(room_data) == "table" and room_data.contents and room_data.contents.distributeprefabs then
				local dist_prefabs = room_data.contents.distributeprefabs
					local configMultiplier = GetModConfigData("wormlight_plant_amount")
					dist_prefabs["wormlight_plant"] = 0.1 * configMultiplier
			end
		end
	end
	
	
	--New Bat Cave
	if GLOBAL.terrain.rooms.BatCaveRoom then
		local configMultiplier = GetModConfigData("batcave_amount")
		GLOBAL.terrain.rooms.BatCaveRoom.contents.distributeprefabs.new_batcave = 0.10 * configMultiplier
	end
	
	--New Cave Entrance
	if GLOBAL.terrain.rooms.Sinkhole then
		GLOBAL.terrain.rooms.Sinkhole.contents.countprefabs.cave_entrance = 0
		GLOBAL.terrain.rooms.Sinkhole.contents.countprefabs.new_cave_entrance = 1
	end
	
	if GLOBAL.terrain.rooms.GrassySinkhole then
		GLOBAL.terrain.rooms.GrassySinkhole.contents.countprefabs.cave_entrance = 0
		GLOBAL.terrain.rooms.GrassySinkhole.contents.countprefabs.new_cave_entrance = 1
	end
	
	--New Cave Exit
	local Layouts = GLOBAL.require("map/layouts").Layouts
	local StaticLayout = GLOBAL.require("map/static_layout")
	local cave_start = Layouts["CaveStart"]
	
	--if Layouts and Layouts["CaveStart"] then
	if cave_start then
		local layout = cave_start.layout
		local cave_exit = layout.cave_exit
		layout.cave_exit = nil
		layout.new_cave_exit = cave_exit
	end

	--Hutch 
	local task = GLOBAL.tasks.GetTaskByName("FungalPlain", GLOBAL.tasks.sampletasks)
	if task then 
		AddRoom("HutchRoom", {
		colour={r=0.3,g=0.2,b=0.1,a=0.3},
		value = GLOBAL.GROUND.FUNGUS, 
		--tags = {"ForceConnected"},
		contents =  {
						countprefabs= 
						{
							hutch_fishbowl = 1,
						},
						distributepercent = .175,
						distributeprefabs=
						{
							slurtlehole = 0.05,
							worm = 0.05,
							
							cave_fern=0.5,
							flower_cave = 0.5,
							flower_cave_triple = 0.15,
							flower_cave_double = 0.1,

							blue_mushroom = 0.9,					                	
							mushtree_tall = 0.5,

						}
					}
		})
		
		task.room_choices["HutchRoom"] = 1
	end
end

if heat_content then
	--Dragonfly turf
	--if GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) then 
		GLOBAL.require("map/terrain")
		GLOBAL.require("map/tasks")
		GLOBAL.require("constants")
		modimport 'scripts/tile.lua'

		local LOCKS = GLOBAL.LOCKS
		local KEYS = GLOBAL.KEYS
		local GROUND = GLOBAL.GROUND
		local Layouts = GLOBAL.require("map/layouts").Layouts
		local StaticLayout = GLOBAL.require("map/static_layout")

		AddTile("SCALE", 82, "cave",
		{noise_texture = "levels/textures/Ground_noise_dragonfly.tex"},
		{noise_texture = "levels/textures/mini_dragonfly_noise.tex"},
		{runsound = "dontstarve/movement/run_marble"},
		{walksound="dontstarve/movement/run_marble"},
		{snowsound="dontstarve/movement/run_ice"},
		{mudsound = "dontstarve/movement/run_mud"}
		)
	--end
end


--A little Fixer Upper Update
--GLOBAL.require("map/tasks")
local shadow_content = GetModConfigData("shadow_content")
local moon_content = GLOBAL.IsDLCEnabled(GLOBAL.REIGN_OF_GIANTS) or GLOBAL.IsDLCEnabled(GLOBAL.CAPY_DLC) or GLOBAL.IsDLCEnabled(GLOBAL.PORKLAND_DLC) and GetModConfigData("moon_content")
	-- For SW spawn the setpiece. (adapted from lagoon setpiece mod)	
	
	local Layouts = GLOBAL.require("map/layouts").Layouts
	local StaticLayout = GLOBAL.require("map/static_layout")
if moon_content then
	Layouts["MoonbaseOne"] = StaticLayout.Get("map/static_layouts/moonbaseone")

	--[NEW] Here we define a new room containing one 'ganjabush_setpiece'.  Ignore the colour and value parameters.
	AddRoom("MoonbaseOne", {
					colour={r=.8,g=0.5,b=.6,a=.50},
					value = GLOBAL.GROUND.FOREST,
					tags = { "RoadPoison" },
					contents =  {
									countprefabs = {

    									},
									countstaticlayouts={["MoonbaseOne"]=1},

					                distributepercent = .8,
					                distributeprefabs=
					                {
										evergreen=6,
                                        fireflies = .5,
					                    blue_mushroom = .05,
					                    green_mushroom = .05,
					                    grass = .1,
					                    sapling=.8,
										twiggytree = 0.8,
										ground_twigs = 0.06,
					                    berrybush_juicy = 0.05,
					                },
					            }
					})
	
	--local isle_task = GLOBAL.tasks.GetTaskByName("IslandCasino", GLOBAL.tasks.sampletasks)
	
	local task = GLOBAL.tasks.GetTaskByName("Forest hunters", GLOBAL.tasks.sampletasks)
	if task then
		task.room_choices["MoonbaseOne"] = 1
	end

	GLOBAL.terrain.filter.moonbase = --	{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK },
			{GLOBAL.GROUND.ROAD, GLOBAL.GROUND.WOODFLOOR, 
		--WORLD_TILES.SCALE, 
		--{WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.MARSH, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.SAVANNA },
		--WORLD_TILES.SCALE, 
		GLOBAL.GROUND.CARPET, GLOBAL.GROUND.CHECKER, GLOBAL.GROUND.ROCKY, GLOBAL.GROUND.DIRT
		--, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK 
		}--,
end
	
if shadow_content then
	Layouts["Sculptures_1"] = StaticLayout.Get("map/static_layouts/sculptures_1")

	-- Inject set_pieces into all SURVIVAL levels directly
	local levels = GLOBAL.require("map/levels")

	for _, level in ipairs(levels.sandbox_levels) do
		level.set_pieces = level.set_pieces or {}

		-- Add or merge a ResurrectionStone entry
		--level.set_pieces["ResurrectionStone"] = level.set_pieces["ResurrectionStone"] or {
			--count = 0,
			--tasks = {},
		--}
		--level.set_pieces["ResurrectionStone"].count = level.set_pieces["ResurrectionStone"].count + 2
		--for _, task in ipairs({
			--"Make a pick", "Dig that rock", "Great Plains", "Squeltch",
			--"Beeeees!", "Speak to the king", "Forest hunters"
		--}) do
		   -- table.insert(level.set_pieces["ResurrectionStone"].tasks, task)
		--end

		-- Add or merge a WormholeGrass entry
		--level.set_pieces["WormholeGrass"] = level.set_pieces["WormholeGrass"] or {
			--count = 0,
			--tasks = {},
		--}
		--level.set_pieces["WormholeGrass"].count = level.set_pieces["WormholeGrass"].count + 8
		--for _, task in ipairs({
			--"Make a pick", "Dig that rock", "Great Plains", "Squeltch",
		   -- "Beeeees!", "Speak to the king", "Forest hunters", "Befriend the pigs",
			--"For a nice walk", "Kill the spiders", "Killer bees!",
		   -- "Make a Beehat", "The hunters", "Magic meadow", "Frogs and bugs"
		--}) do
			--table.insert(level.set_pieces["WormholeGrass"].tasks, task)
		--end

		-- Example: Add your own custom set piece too
		level.set_pieces["Sculptures_1"] = {
			count = 1,
			tasks = {
					"Make a pick",
					"Dig that rock",
					"Great Plains",
					"Squeltch",
					"Beeeees!",
					"Speak to the king",
					"Forest hunters"
					}
		}
	end
end


local toadstool_content = GetModConfigData("toadstool_content")

if toadstool_content then
	Layouts["Toadstool_Arena"] = StaticLayout.Get("map/static_layouts/toadstool_arena")
	AddRoom("ToadstoolArena", {
						colour={r=0.3,g=0.2,b=0.1,a=0.3},
						value = GLOBAL.GROUND.MUD,
						contents =  {
										countstaticlayouts={["Toadstool_Arena"]=1},

										--distributepercent = 0.15,
										--distributeprefabs= 
										--{
											--blue_mushroom = .15,
											--cave_fern = .1,
											--pillar_algae = .01,
											--pond_cave = .1,
											--fissure_lower = 0.05,

										--}
									}
						})
		
		--local isle_task = GLOBAL.tasks.GetTaskByName("IslandCasino", GLOBAL.tasks.sampletasks)
		
		local taskRS = GLOBAL.tasks.GetTaskByName("RuinsStart", GLOBAL.tasks.sampletasks)
		if taskRS then
			taskRS.room_choices["ToadstoolArena"] = 1
		end
end

