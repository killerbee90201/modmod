local assets =
{
    Asset("ANIM", "anim/berries_juicy.zip"), -- Food animation
    Asset("ATLAS", "images/inventoryimages/berries_juicy.xml"),
    Asset("IMAGE", "images/inventoryimages/berries_juicy.tex"),
}

local prefabs = { "spoiled_food", "berries_juicy_cooked" }

-- Function to create the berry prefab
local function fn()
    local inst = CreateEntity()

    -- Basic setup
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    MakeInventoryPhysics(inst)

    --inst:AddTag("cookable")
	inst:AddComponent("cookable")
	inst.components.cookable.product = "berries_juicy_cooked"
	
    -- Animations
    inst.AnimState:SetBank("berries_juicy")
    inst.AnimState:SetBuild("berries_juicy")
    inst.AnimState:PlayAnimation("idle")

    -- Tags
    --inst:AddTag("preparedfood")

    -- Edible Component
    inst:AddComponent("edible")
    inst.components.edible.healthvalue = 1
    inst.components.edible.hungervalue = 12.5
    inst.components.edible.sanityvalue = 0
    inst.components.edible.foodtype = "VEGGIE"

    -- Perishable Component
    inst:AddComponent("perishable")
    inst.components.perishable:SetPerishTime(960) -- 16 minutes
    inst.components.perishable:StartPerishing()
    inst.components.perishable.onperishreplacement = "spoiled_food"

    -- Stackable
    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = 40

    -- Lure functionality for fishing
    inst:AddComponent("bait")
    inst.components.bait.lurecharm = 0.3
    inst.components.bait.luredist = 1
    inst.components.bait.lureradius = 3

    -- Burnable functionality
    if inst.components.burnable then
        inst.components.burnable:SetBurnTime(5) -- Adjust burn time if needed
    end

    -- Snowman decoration
    --inst:AddComponent("snowmandecor")

    -- Inspectable Component
    inst:AddComponent("inspectable")

    -- Inventory item setup
    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/berries_juicy.xml"

    return inst
end

-- Strings for localization
STRINGS.NAMES.BERRIES_JUICY = "Juicy Berries"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BERRIES_JUICY = "Extra tasty, though they won't last long."

-- Recipe for "berries_juicy" (e.g., found in crafting menu)
--local berries_juicy_recipe = {
    --name = "berries_juicy",
    --test = function(cooker, names, tags)
        --return names.berry and tags.veggie -- Requires berries and vegetable-like tags
    --end,
   --priority = 10,
   --weight = 1,
    --foodtype = "VEGGIE",
   -- perishtime = 960,
   -- cooktime = 0.5,
--}
--AddCookerRecipe("cookpot", berries_juicy_recipe)

return Prefab("berries_juicy", fn, assets, prefabs)
