local assets =
{
    Asset("ANIM", "anim/berries_juicy.zip"),  -- Uses the same animation file as juicy berries
    Asset("IMAGE", "images/inventoryimages/berries_juicy_cooked.tex"),
    Asset("ATLAS", "images/inventoryimages/berries_juicy_cooked.xml"),
}

local prefabs = { "spoiled_food" }

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    --inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("berries_juicy")
    inst.AnimState:SetBuild("berries_juicy")
    inst.AnimState:PlayAnimation("cooked")  -- Cooked animation

    inst:AddTag("preparedfood")
    
    --inst.entity:SetPristine()

    --if not TheWorld.ismastersim then
        --return inst
    --end

    inst:AddComponent("edible")
    inst.components.edible.foodtype = "VEGGIE"
    inst.components.edible.healthvalue = 3
    inst.components.edible.hungervalue = 18.75
    inst.components.edible.sanityvalue = 0

    inst:AddComponent("perishable")
    inst.components.perishable:SetPerishTime(480)
    inst.components.perishable:StartPerishing()
    inst.components.perishable.onperishreplacement = "spoiled_food"

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = 40

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.imagename = "berries_juicy_cooked"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/berries_juicy_cooked.xml"

    MakeSmallBurnable(inst)
    MakeSmallPropagator(inst)

    return inst
end

-- Strings for localization
STRINGS.NAMES.BERRIES_JUICY_COOKED = "Roasted Juicy Berries"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BERRIES_JUICY_COOKED = "Better eat them before they spoil!"

return Prefab("berries_juicy_cooked", fn, assets, prefabs)
