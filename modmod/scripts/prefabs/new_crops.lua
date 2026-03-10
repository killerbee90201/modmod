local function MakeVegStats(seedweight, hunger, health, perish_time, sanity, cooked_hunger, cooked_health, cooked_perish_time, cooked_sanity, id, true_name)
	return 
	{
		health = health,
		hunger = hunger,
		cooked_health = cooked_health,
		cooked_hunger = cooked_hunger,
		seed_weight = seedweight,
		perishtime = perish_time,
		cooked_perishtime = cooked_perish_time,
		sanity = sanity,
		cooked_sanity = cooked_sanity,
		id = id,
		true_name = true_name,
	}
end

local COMMON = 2
local UNCOMMON = 1
local RARE = .5

EXTRA_VEGGIES = {
    tomato = MakeVegStats(
        UNCOMMON,
        12.5,   -- hunger
        3,      -- health
        6 * 480,     -- perish_time (days)
        0,      -- sanity
        12.5,   -- cooked_hunger
        20,      -- cooked_health
        10 * 480,     -- cooked_perish_time (days)
        0,      -- cooked_sanity
        3,      -- id
        "tomato"
    ),
    potato = MakeVegStats(
        UNCOMMON,
        12.5,     -- hunger
        -3,      -- health
        10 * 480,     -- perish_time (days)
        -5,      -- sanity
        25,     -- cooked_hunger
        20,      -- cooked_health
        6 * 480,     -- cooked_perish_time (days)
        0,      -- cooked_sanity
        2,      -- id
        "potato"
    ),
    garlic = MakeVegStats(
        RARE,
        9.375,   -- hunger
        0,      -- health
        15 * 480,     -- perish_time (days)
        -10,      -- sanity
        9.375,   -- cooked_hunger
        1,      -- cooked_health
        10 * 480,     -- cooked_perish_time (days)
        -5,      -- cooked_sanity
        7,      -- id
        "garlic"
    ),
    onion = MakeVegStats(
        RARE,
        9.375,   -- hunger
        0,      -- health
        10 * 480,     -- perish_time (days)
        -10,      -- sanity
        9.375,   -- cooked_hunger
        1,      -- cooked_health
        10 * 480,     -- cooked_perish_time (days)
        -5,      -- cooked_sanity
        4,      -- id
        "onion"
    ),
	pepper = MakeVegStats(
        RARE,
        9.375,   -- hunger
        -20,      -- health
        15 * 480,     -- perish_time (days)
        -15,      -- sanity
        9.375,   -- cooked_hunger
        -3,      -- cooked_health
        15 * 480,     -- cooked_perish_time (days)
        -10,      -- cooked_sanity
        21,      -- id
        "pepper"
    ),
}


local function MakeVeggie(name, has_seeds)

	local assets =
	{	
		Asset("ANIM", "anim/"..name..".zip"),
		Asset("IMAGE", "images/inventoryimages/tomato.tex"),
		Asset("ATLAS", "images/inventoryimages/tomato.xml"),
		Asset("IMAGE", "images/inventoryimages/tomato_cooked.tex"),
		Asset("ATLAS", "images/inventoryimages/tomato_cooked.xml"),
		Asset("IMAGE", "images/inventoryimages/tomato_seeds.tex"),
		Asset("ATLAS", "images/inventoryimages/tomato_seeds.xml"),
		Asset("IMAGE", "images/inventoryimages/pepper.tex"),
		Asset("ATLAS", "images/inventoryimages/pepper.xml"),
		Asset("IMAGE", "images/inventoryimages/pepper_cooked.tex"),
		Asset("ATLAS", "images/inventoryimages/pepper_cooked.xml"),
		Asset("IMAGE", "images/inventoryimages/pepper_seeds.tex"),
		Asset("ATLAS", "images/inventoryimages/pepper_seeds.xml"),
		Asset("IMAGE", "images/inventoryimages/potato.tex"),
		Asset("ATLAS", "images/inventoryimages/potato.xml"),
		Asset("IMAGE", "images/inventoryimages/potato_cooked.tex"),
		Asset("ATLAS", "images/inventoryimages/potato_cooked.xml"),
		Asset("IMAGE", "images/inventoryimages/potato_seeds.tex"),
		Asset("ATLAS", "images/inventoryimages/potato_seeds.xml"),
		Asset("IMAGE", "images/inventoryimages/garlic.tex"),
		Asset("ATLAS", "images/inventoryimages/garlic.xml"),
		Asset("IMAGE", "images/inventoryimages/garlic_cooked.tex"),
		Asset("ATLAS", "images/inventoryimages/garlic_cooked.xml"),
		Asset("IMAGE", "images/inventoryimages/garlic_seeds.tex"),
		Asset("ATLAS", "images/inventoryimages/garlic_seeds.xml"),
		Asset("IMAGE", "images/inventoryimages/onion.tex"),
		Asset("ATLAS", "images/inventoryimages/onion.xml"),
		Asset("IMAGE", "images/inventoryimages/onion_cooked.tex"),
		Asset("ATLAS", "images/inventoryimages/onion_cooked.xml"),
		Asset("IMAGE", "images/inventoryimages/onion_seeds.tex"),
		Asset("ATLAS", "images/inventoryimages/onion_seeds.xml"),
	}

	local assets_cooked = {}

	local assets_seeds = {}
		
	local prefabs =
	{	
		name.."_cooked",
		"spoiled_food",
	}
	
	if has_seeds then
		table.insert(prefabs, name.."_seeds")
	end

	local function fn_seeds()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()
	    
		MakeInventoryPhysics(inst)

        inst.AnimState:SetBank("seeds")
        inst.AnimState:SetBuild("seeds")
        inst.AnimState:SetRayTestOnBB(true)
		inst.AnimState:PlayAnimation("idle")
		
		if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
			MakeInventoryFloatable(inst)
		end

		inst:AddComponent("edible")
		inst.components.edible.healthvalue 	= TUNING.HEALING_TINY/2
		inst.components.edible.hungervalue 	= TUNING.CALORIES_TINY
		inst.components.edible.foodtype 	= "SEEDS"

        inst:AddComponent("stackable")
		inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

		inst:AddComponent("tradable")
		inst:AddComponent("inspectable")
		inst:AddComponent("inventoryitem")
	    inst.components.inventoryitem.imagename = name.."_seeds"
	    inst.components.inventoryitem.atlasname = "images/inventoryimages/"..name.."_seeds.xml"

		inst:AddComponent("perishable")
		inst.components.perishable:SetPerishTime(TUNING.PERISH_SUPERSLOW)
		inst.components.perishable:StartPerishing()
		inst.components.perishable.onperishreplacement = "spoiled_food"

		inst:AddComponent("cookable")
		inst.components.cookable.product = "seeds_cooked"

		inst:AddComponent("bait")

		inst:AddComponent("plantable")
		inst.components.plantable.growtime = TUNING.SEEDS_GROW_TIME
		inst.components.plantable.product = name

		return inst
	end

	local function fn()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()

		MakeInventoryPhysics(inst)

		inst.AnimState:SetBank(name)
		inst.AnimState:SetBuild(name)
		inst.AnimState:PlayAnimation("idle")
		
		if IsDLCEnabled(CAPY_DLC) then
			MakeInventoryFloatable(inst,"idle","idle")
		end

		inst:AddComponent("edible")
		inst.components.edible.healthvalue 	= EXTRA_VEGGIES[name].health
		inst.components.edible.hungervalue 	= EXTRA_VEGGIES[name].hunger
		inst.components.edible.sanityvalue 	= EXTRA_VEGGIES[name].sanity or 0		
		inst.components.edible.foodtype 	= "VEGGIE"

        inst:AddComponent("stackable")
		inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

		inst:AddComponent("tradable")
		inst:AddComponent("inspectable")
		inst:AddComponent("inventoryitem")
	    inst.components.inventoryitem.imagename = name
	    inst.components.inventoryitem.atlasname = "images/inventoryimages/"..name..".xml"

		inst:AddComponent("perishable")
		inst.components.perishable:SetPerishTime(EXTRA_VEGGIES[name].perishtime)
		inst.components.perishable:StartPerishing()
		inst.components.perishable.onperishreplacement = "spoiled_food"   

		inst:AddComponent("bait")

		inst:AddComponent("cookable")
		inst.components.cookable.product = name.."_cooked"

	    MakeSmallBurnable(inst)
		MakeSmallPropagator(inst) 

		return inst
	end
	
	local function fn_cooked()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()

		MakeInventoryPhysics(inst)
		
		inst.AnimState:SetBank(name)
		inst.AnimState:SetBuild(name)
		inst.AnimState:PlayAnimation("cooked")
		
		if IsDLCEnabled(CAPY_DLC) then
			MakeInventoryFloatable(inst,"cooked","cooked")
		end

		inst:AddComponent("edible")
		inst.components.edible.healthvalue = EXTRA_VEGGIES[name].cooked_health
		inst.components.edible.hungervalue = EXTRA_VEGGIES[name].cooked_hunger
		inst.components.edible.sanityvalue = EXTRA_VEGGIES[name].cooked_sanity or 0
		inst.components.edible.foodtype = "VEGGIE"

        inst:AddComponent("stackable")
		inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

		inst:AddComponent("tradable")
		inst:AddComponent("inspectable")
		inst:AddComponent("inventoryitem")
	    inst.components.inventoryitem.imagename = name.."_cooked"
	    inst.components.inventoryitem.atlasname = "images/inventoryimages/"..name.."_cooked.xml"

		inst:AddComponent("perishable")
		inst.components.perishable:SetPerishTime(EXTRA_VEGGIES[name].cooked_perishtime)
		inst.components.perishable:StartPerishing()
		inst.components.perishable.onperishreplacement = "spoiled_food"

		inst:AddComponent("bait")

	    MakeSmallBurnable(inst)
		MakeSmallPropagator(inst)

		return inst
	end

	local base = Prefab( "common/inventory/"..name, fn, assets, prefabs)
	local cooked = Prefab( "common/inventory/"..name.."_cooked", fn_cooked, assets)
	local seeds = has_seeds and Prefab( "common/inventory/"..name.."_seeds", fn_seeds, assets) or nil
	
		
	return base, cooked, seeds
end

--Tomato
STRINGS.NAMES.TOMATO = "Toma Root"
STRINGS.NAMES.TOMATO_COOKED = "Roasted Toma Roots"
STRINGS.NAMES.TOMATO_SEEDS = "Toma Root Seeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TOMATO = "It's red because it's full of science."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TOMATO_COOKED = "Cooking's easy if you understand chemistry."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TOMATO_SEEDS = "A handful of odd seeds."

--Onion
STRINGS.NAMES.ONION = "Onion"
STRINGS.NAMES.ONION_COOKED = "Roasted Onion"
STRINGS.NAMES.ONION_SEEDS = "Onion Seeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ONION = "Looks crunchy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ONION_COOKED = "A successful chemical reaction."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ONION_SEEDS = "A handful of odd seeds."

--Potato
STRINGS.NAMES.POTATO = "Potato"
STRINGS.NAMES.POTATO_COOKED = "Roasted Potato"
STRINGS.NAMES.POTATO_SEEDS = "Potato Seeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POTATO = "The apples of the earth."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POTATO_COOKED = "A successful temperature experiment."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POTATO_SEEDS = "A handful of odd seeds."

--Garlic
STRINGS.NAMES.GARLIC = "Garlic"
STRINGS.NAMES.GARLIC_COOKED = "Roasted Garlic"
STRINGS.NAMES.GARLIC_SEEDS = "Garlic Seeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GARLIC = "The number one breath enhancer."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GARLIC_COOKED = "Perfectly browned."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GARLIC_SEEDS = "A handful of odd seeds."

--Pepper
STRINGS.NAMES.PEPPER = "Pepper"
STRINGS.NAMES.PEPPER_COOKED = "Roasted Pepper"
STRINGS.NAMES.PEPPER_SEEDS = "Pepper Seeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PEPPER = "Nice and spicy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PEPPER_COOKED = "It was already hot to begin with."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PEPPER_SEEDS = "A handful of seeds."

local prefs = {}
for veggiename,veggiedata in pairs(EXTRA_VEGGIES) do
	local veg, cooked, seeds

	veg, cooked, seeds = MakeVeggie(veggiename, true)

	table.insert(prefs, veg)
	table.insert(prefs, cooked)
	if seeds then
		table.insert(prefs, seeds)
		VEGGIES[veggiename] = veggiedata
	end
end

return unpack(prefs)