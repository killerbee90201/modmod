require "prefabutil"

local prefabs =
{
    "collapse_big",
}

local assets =
{
    Asset("ANIM", "anim/dragonfly_furnace.zip"),
    Asset("ANIM", "anim/ui_dragonflyfurnace_2x2.zip"),
    --Asset("MINIMAP_IMAGE", "dragonfly_furnace"),
}

local function getstatus(inst)
    return "HIGH"
end

local function onworkfinished(inst)
    inst.components.lootdropper:DropLoot()
    local fx = SpawnPrefab("collapse_big")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("metal")
    inst:Remove()
end

local function onworked(inst)
    if inst._task2 ~= nil then
        inst._task2:Cancel()
        inst._task2 = nil

		if not inst:IsAsleep() then
			inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/fire_LP", "loop")
		end

        if inst._task1 ~= nil then
            inst._task1:Cancel()
            inst._task1 = nil
        end
    end
    inst.AnimState:PlayAnimation("hi_hit")
    inst.AnimState:PushAnimation("hi")

    if inst.components.container ~= nil then
        inst.components.container:DropEverything()
        inst.components.container:Close()
    end
end

local function BuiltTimeLine1(inst)
    inst._task1 = nil
    inst.SoundEmitter:PlaySound("dontstarve/common/fireAddFuel")
end

local function BuiltTimeLine2(inst)
    inst._task2 = nil
    inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/light")
	if not inst:IsAsleep() then
		inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/fire_LP", "loop")
	end
end

local function onbuilt(inst)
    inst.AnimState:PlayAnimation("place")
    inst.AnimState:PushAnimation("hi_pre", false)
    inst.AnimState:PushAnimation("hi")
    inst.SoundEmitter:KillSound("loop")
    inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/place")
    if inst._task2 ~= nil then
        inst._task2:Cancel()
        if inst._task1 ~= nil then
            inst._task1:Cancel()
        end
    end
    inst._task1 = inst:DoTaskInTime(30 * FRAMES, BuiltTimeLine1)
    inst._task2 = inst:DoTaskInTime(40 * FRAMES, BuiltTimeLine2)
end

local function onsavesalad(inst, data)
    data.salad = true
end

local function makesalad(inst)
    inst.AnimState:SetMultColour(.1, 1, .1, 1)

    inst:AddComponent("named")
    inst.components.named:SetName("Salad Furnace")

    inst.OnSave = onsavesalad
end

local function onload(inst, data)
    if data ~= nil and data.salad then
        makesalad(inst)
    end
end

local function OnEntitySleep(inst)
	inst.SoundEmitter:KillSound("loop")
end

local function OnEntityWake(inst)
	if inst._task2 == nil then
		inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/fire_LP", "loop")
	end
end

local function _CanBeOpened(inst)
    inst.components.container.canbeopened = true
end

local function OnIncinerateItems(inst)
    local hasItems = false

    if inst.components.container then
        for k = 1, inst.components.container.numslots do
            if inst.components.container.slots[k] ~= nil then
                hasItems = true
                break
            end
        end
    end

    if hasItems then
        inst.AnimState:PlayAnimation("incinerate")
        inst.AnimState:PushAnimation("hi", true)

        inst.SoundEmitter:PlaySound("qol1/dragonfly_furnace/incinerate")

        inst.components.container:Close()
        inst.components.container.canbeopened = false

        local time = 15 * FRAMES
        inst:DoTaskInTime(time, _CanBeOpened)
    end
end


local function ShouldIncinerateItem(inst, item)
    local incinerate = true

    -- NOTES(JBK): Fruitcake hack. You think you can escape this so easily?
    if item.prefab == "winter_food4" then
        incinerate = false
    elseif item:HasTag("irreplaceable") then
        incinerate = false
    elseif item.components.container ~= nil and not item.components.container:IsEmpty() then
        incinerate = false
    end

    return incinerate
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddLight()
    --inst.entity:AddNetwork()

	--inst:SetDeploySmartRadius(1.25) --recipe min_spacing/2
    MakeObstaclePhysics(inst, .5)

    inst.MiniMapEntity:SetIcon("dragonfly_furnace.tex")

    inst.Light:Enable(true)
    inst.Light:SetRadius(1.0)
    inst.Light:SetFalloff(.9)
    inst.Light:SetIntensity(0.5)
    inst.Light:SetColour(235 / 255, 121 / 255, 12 / 255)

    inst.AnimState:SetBank("dragonfly_furnace")
    inst.AnimState:SetBuild("dragonfly_furnace")
    inst.AnimState:PlayAnimation("hi", true)
    inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
    inst.AnimState:SetLightOverride(0.4)

    inst:AddTag("structure")
    inst:AddTag("wildfireprotected")

    --cooker (from cooker component) added to pristine state for optimization
    inst:AddTag("cooker")

    --HASHEATER (from heater component) added to pristine state for optimization
    inst:AddTag("HASHEATER")

    --inst.entity:SetPristine()

    --if not TheWorld.ismastersim then
        --return inst
    --end

    --inst.scrapbook_anim = "hi" -- NOTES(JBK): Hey. NOTES(DiogoW): Hello :)

    -----------------------
    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetWorkLeft(6)
    inst.components.workable:SetOnFinishCallback(onworkfinished)
    inst.components.workable:SetOnWorkCallback(onworked)

    -----------------------
    inst:AddComponent("container")
    --inst.components.container:WidgetSetup("dragonflyfurnace")
	--[==[
	params.dragonflyfurnace =
{
    widget =
    {
        slotpos =
        {
            Vector3(-37.5,   32 + 4,  0),
            Vector3( 37.5,   32 + 4,  0),
            Vector3(-37.5, -(32 + 4), 0),
            Vector3( 37.5, -(32 + 4), 0),
        },
        slotbg =
        {
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
        },
        animbank = "ui_dragonflyfurnace_2x2",
        animbuild = "ui_dragonflyfurnace_2x2",
        pos = Vector3(200, 0, 0),
        side_align_tip = 120,
        buttoninfo =
        {
            text = STRINGS.ACTIONS.INCINERATE,
            position = Vector3(0, -100, 0),
        }
    },
    type = "cooker",
}]==]--

		local slotpos =
        {
			Vector3(-37.5,   32 + 4,  0),
            Vector3( 37.5,   32 + 4,  0),
            Vector3(-37.5, -(32 + 4), 0),
            Vector3( 37.5, -(32 + 4), 0),
        }
		inst.components.container:SetNumSlots(4)
		inst.components.container.widgetslotpos = slotpos
		inst.components.container.widgetanimbank = "ui_dragonflyfurnace_2x2"
		inst.components.container.widgetanimbuild = "ui_dragonflyfurnace_2x2"
		inst.components.container.widgetpos = Vector3(200,0,0)
		inst.components.container.side_align_tip = 120
		--inst.components.container.acceptsstacks = false
		--if name == "mushroom_light2" then 
			--inst.components.container.itemtestfn = mushroom_light2itemtestfn
		--else
			--inst.components.container.itemtestfn = mushroom_lightitemtestfn
		--end

    -----------------------
	
    inst:AddComponent("incinerator")
    inst.components.incinerator:SetOnIncinerateFn(OnIncinerateItems)
    inst.components.incinerator:SetShouldIncinerateItemFn(ShouldIncinerateItem)
	
	inst.components.container.onclosefn = function(inst)
    if inst.components.incinerator then
        inst.components.incinerator:Incinerate()
    end
end
    -----------------------
    inst:AddComponent("cooker")
    inst:AddComponent("lootdropper")

    -----------------------
    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = getstatus

    -----------------------
    inst:AddComponent("heater")
    inst.components.heater.heat = 115

    -----------------------
    --MakeHauntableWork(inst)

    inst:ListenForEvent("onbuilt", onbuilt)
    inst.OnLoad = onload
	inst.OnEntitySleep = OnEntitySleep
	inst.OnEntityWake = OnEntityWake

    return inst
end

local function saladfurnacefn()
    local inst = fn()

    inst:SetPrefabName("dragonflyfurnace")

    if not TheWorld.ismastersim then
        return inst
    end

    makesalad(inst)

    return inst
end

STRINGS.NAMES.DRAGONFLYFURNACE = "Scaled Furnace"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLYFURNACE = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLYFURNACE.GENERIC = "Produces a lot of heat, but not much light."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLYFURNACE.HAMMERED = "I don't think it's supposed to look like that."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLYFURNACE.HIGH = "It's scalding!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLYFURNACE.NORMAL = "Is it winking at me?"

STRINGS.RECIPE_DESC.DRAGONFLYFURNACE = "Build yourself a fly flue."
return Prefab("dragonflyfurnace", fn, assets, prefabs),
       --Prefab("saladfurnace", saladfurnacefn, assets, prefabs),
       MakePlacer("dragonflyfurnace_placer", "dragonfly_furnace", "dragonfly_furnace", "idle")
