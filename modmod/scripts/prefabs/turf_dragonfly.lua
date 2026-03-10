local assets =
{
    --Asset("ANIM", "anim/turf.zip"), -- Uses the general turf animation bank
    Asset("ANIM", "anim/turf_dragonfly.zip"), -- Unique animation for this turf
    Asset("IMAGE", "images/inventoryimages/turf_dragonfly.tex"),
    Asset("ATLAS", "images/inventoryimages/turf_dragonfly.xml"),
}

local prefabs =
	{
		"gridplacer",
	}

--local function OnDeploy(inst, pt, deployer)
    --local ground = TheWorld.Map
    --if ground then
        --ground:SetTileAtPoint(pt.x, 0, pt.z, WORLD_TILES.DRAGONFLY) -- Set ground texture
        --ground:RebuildLayer(WORLD_TILES.DRAGONFLY, pt.x, pt.z) -- Ensure correct layer
        --inst:Remove() -- Remove from inventory once placed
    --end
--end


local function test_ground(inst, pt)
	local tiletype = GetGroundTypeAtPosition(pt)
	return tiletype == GROUND.DIRT or inst.data.tile == "webbing"
end

local function ondeploy(inst, pt, deployer)
	if deployer and deployer.SoundEmitter then
		deployer.SoundEmitter:PlaySound("dontstarve/wilson/dig")
	end

	local ground = GetWorld()
	if ground then
		local original_tile_type = ground.Map:GetTileAtPoint(pt.x, pt.y, pt.z)
		local x, y = ground.Map:GetTileCoordsAtPoint(pt.x, pt.y, pt.z)
		if x and y then
			ground.Map:SetTile(x,y, inst.data.tile)
			ground.Map:RebuildLayer( original_tile_type, x, y )
			ground.Map:RebuildLayer( inst.data.tile, x, y )
		end

		local minimap = TheSim:FindFirstEntityWithTag("minimap")
		if minimap then
			minimap.MiniMap:RebuildLayer( original_tile_type, x, y )
			minimap.MiniMap:RebuildLayer( inst.data.tile, x, y )
		end
	end

	inst.components.stackable:Get():Remove()
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    --inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBuild("turf_dragonfly")
    inst.AnimState:SetBank("new_turf")
    inst.AnimState:PlayAnimation("dragonfly")

	inst:AddTag("groundtile")
    inst:AddTag("turf")
    inst:AddTag("molebait")

	if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
		MakeInventoryFloatable(inst)
	end
	
	inst.data = {name="scale",			anim="dragonfly",		tile=GROUND.SCALE}

    --inst.entity:SetPristine()
    
    --if not TheWorld.ismastersim then
        --return inst
    --end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/turf_dragonfly.xml"

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = 20

    inst:AddComponent("fuel")
    inst.components.fuel.fuelvalue = 7.5
    inst.components.fuel.fueltype = FUELTYPE.BURNABLE

    inst:AddComponent("deployable")
    --inst.components.deployable.ondeploy = OnDeploy
    --inst.components.deployable:SetDeployMode(DEPLOYMODE.TURF)
	
	    inst.components.deployable.ondeploy = ondeploy
	    inst.components.deployable.test = test_ground
	    inst.components.deployable.min_spacing = 0
	    inst.components.deployable.placer = "gridplacer"

    MakeMediumBurnable(inst)
    MakeSmallPropagator(inst)

    return inst
end


require("recipe")
local repice_turf_dragonfly = Recipe("turf_dragonfly", {Ingredient("dragon_scales", 1), Ingredient("cutstone", 1) }, RECIPETABS.TOWN, TECH.SCIENCE_TWO)

repice_turf_dragonfly.atlas = "images/inventoryimages/turf_dragonfly.xml"
repice_turf_dragonfly.image = "turf_dragonfly.tex"

--DeconstructRecipe("turf_dragonfly",	{Ingredient("rocks", 1)})

STRINGS.RECIPE_DESC.TURF_DRAGONFLY = "Quell the spread of fire."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TURF_DRAGONFLY = "Do you want proof that it's fireproof?"
STRINGS.NAMES.TURF_DRAGONFLY = "Scaled Flooring"

return Prefab("turf_dragonfly", fn, assets, prefabs)
