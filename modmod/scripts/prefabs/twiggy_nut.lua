require "prefabutil"

local function plant(inst, growtime)
    local sapling = SpawnPrefab(inst._spawn_prefab or "pinecone_sapling")
    sapling:StartGrowing()
    sapling.Transform:SetPosition(inst.Transform:GetWorldPosition())
    sapling.SoundEmitter:PlaySound("dontstarve/wilson/plant_tree")
    inst:Remove()
end

local notags = {'NOBLOCK', 'player', 'FX'}

local function test_ground(inst, pt)
	local tiletype = GetGroundTypeAtPosition(pt)
	local ground_OK = tiletype ~= GROUND.ROCKY and tiletype ~= GROUND.ROAD and tiletype ~= GROUND.IMPASSABLE and
						tiletype ~= GROUND.UNDERROCK and tiletype ~= GROUND.WOODFLOOR and 
						tiletype ~= GROUND.CARPET and tiletype ~= GROUND.CHECKER and tiletype < GROUND.UNDERGROUND
	
	if ground_OK then
	    local ents = TheSim:FindEntities(pt.x,pt.y,pt.z, 4, nil, notags) -- or we could include a flag to the search?
		local min_spacing = inst.components.deployable.min_spacing or 2

	    for k, v in pairs(ents) do
			if v ~= inst and v:IsValid() and v.entity:IsVisible() and not v.components.placer and v.parent == nil then
				if distsq( Vector3(v.Transform:GetWorldPosition()), pt) < min_spacing*min_spacing then
					return false
				end
			end
		end
		
		return true

	end
	return false
	
end

local LEIF_TAGS = { "leif" }
local function ondeploy(inst, pt, deployer)
    inst = inst.components.stackable:Get()
    inst.Physics:Teleport(pt:Get())
    local timeToGrow = GetRandomWithVariance(TUNING.PINECONE_GROWTIME.base, TUNING.PINECONE_GROWTIME.random)
    plant(inst, timeToGrow)

    --tell any nearby leifs to chill out
    local ents = TheSim:FindEntities(pt.x, pt.y, pt.z, TUNING.LEIF_PINECONE_CHILL_RADIUS, LEIF_TAGS)

    local played_sound = false
    for i, v in ipairs(ents) do
        local chill_chance =
            v:GetDistanceSqToPoint(pt:Get()) < TUNING.LEIF_PINECONE_CHILL_CLOSE_RADIUS * TUNING.LEIF_PINECONE_CHILL_CLOSE_RADIUS and
            TUNING.LEIF_PINECONE_CHILL_CHANCE_CLOSE or
            TUNING.LEIF_PINECONE_CHILL_CHANCE_FAR

        if math.random() < chill_chance then
            if v.components.sleeper ~= nil then
                v.components.sleeper:GoToSleep(1000)
                AwardPlayerAchievement( "pacify_forest", deployer )
            end
        elseif not played_sound then
            v.SoundEmitter:PlaySound("dontstarve/creatures/leif/taunt_VO")
            played_sound = true
        end
    end
end

local function OnLoad(inst, data)
    if data ~= nil and data.growtime ~= nil then
        plant(inst, data.growtime)
    end
end

local cones = {}

local function addcone(name, spawn_prefab, bank, build, anim, winter_tree)
    local assets =
    {
        Asset("ANIM", "anim/"..build..".zip"),
    }
    if bank ~= build then
        table.insert("ANIM", "anim/"..bank..".zip")
    end

    local prefabs =
    {
        spawn_prefab or "pinecone_sapling",
    }
    if winter_tree ~= nil then
        table.insert(prefabs, winter_tree)
    end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        --inst.entity:AddNetwork()

        MakeInventoryPhysics(inst)

        inst.AnimState:SetBank(bank)
        inst.AnimState:SetBuild(build)
        inst.AnimState:PlayAnimation("idle")

        inst:AddTag("deployedplant")
        inst:AddTag("cattoy")
        inst:AddTag("treeseed")

        --MakeInventoryFloatable(inst, "small", 0.05, 0.9)

        --inst.scrapbook_specialinfo = "PLANTABLE"

        --inst.entity:SetPristine()

        --if not TheWorld.ismastersim then
            --return inst
        --end

        inst._spawn_prefab = spawn_prefab

        inst:AddComponent("tradable")

        inst:AddComponent("stackable")
        inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

        inst:AddComponent("inspectable")

        inst:AddComponent("fuel")
        inst.components.fuel.fuelvalue = TUNING.SMALL_FUEL

        MakeSmallBurnable(inst, TUNING.SMALL_BURNTIME)
        MakeSmallPropagator(inst)

        inst:AddComponent("inventoryitem")
		inst.components.inventoryitem.imagename = "twiggytree_nut"
		inst.components.inventoryitem.atlasname = "images/inventoryimages/twiggytree_nut.xml"

        --MakeHauntableLaunchAndIgnite(inst)

        inst:AddComponent("deployable")
        --inst.components.deployable:SetDeployMode(DEPLOYMODE.PLANT)
        --inst.components.deployable.ondeploy = ondeploy
		
		
	    inst:AddComponent("deployable")
	    --inst.components.deployable.test = function() return true end
	    inst.components.deployable.ondeploy = ondeploy
	    inst.components.deployable.test = test_ground
	    inst.components.deployable.min_spacing = 2

        --inst:AddComponent("forcecompostable")
        --inst.components.forcecompostable.brown = true

        --if winter_tree ~= nil then
            -- for winters feast event to plant in winter_treestand
            --inst:AddComponent("winter_treeseed")
            --inst.components.winter_treeseed:SetTree(winter_tree)
        --end

        -- This is left in for "save file upgrading", June 3 2015. We can remove it after some time.
        inst.OnLoad = OnLoad

        return inst
    end

    table.insert(cones, Prefab(name, fn, assets, prefabs))
    table.insert(cones, MakePlacer(name.."_placer", bank, build, anim))
end

STRINGS.NAMES.TWIGGY_NUT = "Twiggy Tree Cone"
STRINGS.NAMES.TWIGGY_NUT_SAPLING = "Twiggy Sapling"



STRINGS.CHARACTERS.GENERIC.DESCRIBE.TWIGGY_NUT = "There's a stick-y tree inside it that wants to get out."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TWIGGY_NUT_SAPLING = "It doesn't need any help to grow."

--addcone("pinecone", "pinecone_sapling", "pinecone", "pinecone", "idle_planted", "winter_tree")
addcone("twiggy_nut", "twiggy_nut_sapling", "twiggy_nut", "twiggy_nut", "idle_planted", "winter_twiggytree")
--addcone("palmcone_seed", "palmcone_sapling", "palmcone_seed", "palmcone_seed", "idle_planted", "winter_palmconetree")

return unpack(cones)
