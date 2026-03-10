local assets =
{
    Asset("ANIM", "anim/moonrock_nugget.zip"),
}

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    --inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetRayTestOnBB(true)
    inst.AnimState:SetBank("moonrocknugget")
    inst.AnimState:SetBuild("moonrock_nugget")
    inst.AnimState:PlayAnimation("idle")


    inst.pickupsound = "rock"

    --inst.entity:SetPristine()

    --if not TheWorld.ismastersim then
        --return inst
    --end

    inst:AddComponent("edible")
    inst.components.edible.foodtype = "ELEMENTAL"
    inst.components.edible.hungervalue = 1
    inst:AddComponent("tradable")

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_SMALLITEM

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
	inst.components.inventoryitem.imagename = "moonrocknugget"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/moonrocknugget.xml"
    --inst.components.inventoryitem:SetSinks(true)

    inst:AddComponent("repairer")
    inst.components.repairer.repairmaterial = "moonrock"
    inst.components.repairer.healthrepairvalue = TUNING.REPAIR_MOONROCK_NUGGET_HEALTH
    inst.components.repairer.workrepairvalue = TUNING.REPAIR_MOONROCK_NUGGET_WORK

	--inst:AddComponent("snowmandecor")

    --MakeHauntableLaunchAndSmash(inst)

    return inst
end

STRINGS.NAMES.MOONROCKNUGGET = "Moon Rock"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MOONROCKNUGGET = "That rock came from the moon."

return Prefab("moonrocknugget", fn, assets)