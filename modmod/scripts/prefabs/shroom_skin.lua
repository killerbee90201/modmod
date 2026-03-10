local assets =
{
    Asset("ANIM", "anim/shroom_skin.zip"),
}

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    --inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("shroom_skin")
    inst.AnimState:SetBuild("shroom_skin")
    inst.AnimState:PlayAnimation("idle")

	if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
		MakeInventoryFloatable(inst)
	end

    --inst.entity:SetPristine()

    --if not TheWorld.ismastersim then
        --return inst
    --end

    inst:AddComponent("inspectable")
    inst:AddComponent("inventoryitem")
	inst.components.inventoryitem.imagename = "shroom_skin"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/shroom_skin.xml"

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_LARGEITEM

    --MakeHauntableLaunch(inst)

    return inst
end

STRINGS.NAMES.SHROOM_SKIN = "Shroom Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHROOM_SKIN = "Warts and all!"

return Prefab("shroom_skin", fn, assets)