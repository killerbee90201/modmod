--[NEW] The name of the mod displayed in the 'mods' screen.
name = "A New Reign (DST->DS)"

--[NEW] A description of the mod.
description = "Add content that was added in A New Reign update from DST to singleplayer DS"

--[NEW] Who wrote this awesome mod?
author = "Erkador"

--[NEW] A version number so you can ask people if they are running an old version of your mod.
version = "1.2.4"

--[NEW] This lets other players know if your mod is out of date.  This typically needs to be updated every time there's a new game update.
api_version = 6

forumthread = ""
dont_starve_compatible = true
reign_of_giants_compatible = true
shipwrecked_compatible = true
hamlet_compatible = true

icon_atlas = "a_new_reign.xml"
icon = "a_new_reign.tex"

configuration_options =
{	
	{
		name = "cave_content",
		label = "Cave Content",
        hover = "Enable the new cave content",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "heat_content",
		label = "Heat Content (ROG)",
        hover = "Enable the new heat related content",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "ressources_content",
		label = "Ressources Content",
        hover = "Enable the new ressources",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "food_content",
		label = "Food Content",
        hover = "Enable the new crops and associated recipes",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "moon_content",
		label = "Moon Content (ROG)",
        hover = "Enable the new moon related content",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "shadow_content",
		label = "Shadow Content",
        hover = "Enable the new shadow related content",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},
	
	{
		name = "toadstool_content",
		label = "Toadstool Content",
        hover = "Enable the new Toadstool related content",
		options =
		{
			{description = "On", data = true},
			{description = "Off", data = false}
		},
		default = true,
	},

	{
		name = "juicyberrybush_amount",
		label = "Juicy Berry Bush Ratio",
        hover = "Set up the ratio of Berry Bush that are gonna be replaced by Juicy Berry Bush",
		options =
		{
			{description = "All", data = 1},
			{description = "1/2", data = 2},
			{description = "1/3", data = 3},
			{description = "1/5 (Default)", data = 5},
			{description = "1/8", data = 8},
			{description = "1/10", data = 10},
			{description = "None", data = 100}
		},
		default = 5,
	},
	
	{
		name = "twiggytree_amount",
		label = "Twiggy Tree Ratio",
        hover = "Set up the ratio of Sapling that are gonna be replaced by Twiggy Tree",
		options =
		{
			{description = "All", data = 1},
			{description = "1/2", data = 2},
			{description = "1/3", data = 3},
			{description = "1/5", data = 5},
			{description = "1/8", data = 8},
			{description = "1/10 (Default)", data = 10},
			{description = "1/15", data = 15},
			{description = "1/20", data = 20},
			{description = "None", data = 100}
		},
		default = 10,
	},
	
	{
		name = "wormlight_plant_amount",
		label = "Mysterious Plant Amount",
        hover = "Set up the amount of Mysterious that are gonna be present in the ruins",
		options =
		{
			{description = "None", data = 0},
			{description = "A lot less", data = 0.25},
			{description = "Less", data = 0.5},
			{description = "Normal (Default)", data = 1},
			{description = "More", data = 1.5},
			{description = "A lot more", data = 2},
		},
		default = 1,
	},
	
	{
		name = "gekko_amount",
		label = "Gekko Amount",
        hover = "Set up the amount of Gekko that are gonna be present in the rocky biome",
		options =
		{
			{description = "None", data = 0},
			{description = "A lot less", data = 0.25},
			{description = "Less", data = 0.5},
			{description = "Normal (Default)", data = 1},
			{description = "More", data = 1.5},
			{description = "A lot more", data = 2},
		},
		default = 1,
	},
	
	{
		name = "batcave_amount",
		label = "Bat Cave Amount",
        hover = "Set up the amount of batcave that are gonna be present in the cave",
		options =
		{
			{description = "None", data = 0},
			{description = "A lot less", data = 0.25},
			{description = "Less", data = 0.5},
			{description = "Normal (Default)", data = 1},
			{description = "More", data = 1.5},
			{description = "A lot more", data = 2},
		},
		default = 1,
	},
	
	{
		name = "lavae_egg_chance",
		label = "Lavae Egg Chance",
        hover = "Set the drop chance of the lavae egg on the Dragonfly",
		options =
		{
			{description = "Always Drop", data = 100},
			{description = "1/2", data = 50},
			{description = "1/3 (Default)", data = 33},
			{description = "1/4", data = 25},
			{description = "Do not drop", data = 0},
		},
		default = 33,
	},
	
	{
		name = "meteor_shower_rate",
		label = "Meteor Shower Rate",
        hover = "Set the rate at wich meteor shower can happen in the mosaic biome",
		options =
		{
			{description = "Always", data = 0},
			{description = "Way More", data = 0.25},
			{description = "More", data = 0.5},
			{description = "Normal (Default)", data = 1},
			{description = "Less", data = 2},
			{description = "Way Less", data = 4},
			{description = "Never", data = 100},
		},
		default = 1,
	},
	
	{
		name = "warglet_health",
		label = "Varglet Health",
        hover = "Set the health of the Varglet",
		options =
		{
			{description = "No Varglet", data = 0},
			{description = "200", data = 200},
			{description = "300", data = 300},
			{description = "400 (Default)", data = 400},
			{description = "600 (DST)", data = 600},
			{description = "900", data = 900},
			{description = "1200", data = 1200},
			{description = "1800", data = 1800},
		},
		default = 400,
	},
	
	{
		name = "toadstool_health",
		label = "Toadstool Health",
        hover = "Set the health of the Toadstool",
		options =
		{
			{description = "2000", data = 2000},
			{description = "3000", data = 3000},
			{description = "4000", data = 4000},
			{description = "5000", data = 5000},
			{description = "6500", data = 6500},
			{description = "7500 (Default)", data = 7500},
			{description = "10500", data = 10500},
			{description = "17500", data = 17500},
			{description = "26250", data = 26250},
			{description = "35000", data = 35000},
			{description = "42000", data = 42000},
			{description = "52500 (DST)", data = 52500},
		},
		default = 7500,
	}, 
	
	{
		name = "toadstool_tree_amount",
		label = "Number of Sporecap",
        hover = "Set the number of sporecap the Toadstool spawns",
		options =
		{
			{description = "2", data = 2},
			{description = "3", data = 3},
			{description = "4 (Default)", data = 4},
			{description = "5", data = 5},
			{description = "6", data = 6},
			{description = "7", data = 7},
			{description = "8 (DST)", data = 8},
		},
		default = 4,
	}
}
