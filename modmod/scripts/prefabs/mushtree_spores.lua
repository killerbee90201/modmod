
MUSHTREE_SPORE_BLUE = "spore_tall"
MUSHTREE_SPORE_RED = "spore_medium"
MUSHTREE_SPORE_GREEN = "spore_small"

local assets =
{
    Asset("ANIM", "anim/mushroom_spore.zip"),
    Asset("ANIM", "anim/mushroom_spore_red.zip"),
    Asset("ANIM", "anim/mushroom_spore_blue.zip"),
}

local data =
{
    small =
    { --Green
        build = "mushroom_spore",
		inventoryimage = MUSHTREE_SPORE_GREEN,
        lightcolour = {146/255, 225/255, 146/255},
    },
    medium =
    { --Red
        build = "mushroom_spore_red",
		inventoryimage = MUSHTREE_SPORE_RED,
        lightcolour = {197/255, 126/255, 126/255},
    },
    tall =
    { --Blue
        build = "mushroom_spore_blue",
		inventoryimage = MUSHTREE_SPORE_BLUE,
        lightcolour = {111/255, 111/255, 227/255},
    },
}

local brain = require "brains/sporebrain"

local function depleted(inst)
    if inst:IsInLimbo() then
        inst:Remove()
    else
		if IsDLCEnabled(REIGN_OF_GIANTS) or IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
			inst.components.workable:SetWorkable(false)
		end
        inst:PushEvent("death")
        inst:RemoveTag("spore") -- so crowding no longer detects it
        inst.persists = false
        -- clean up when offscreen, because the death event is handled by the SG
        inst:DoTaskInTime(3, inst.Remove)
    end
end

local SPORE_TAGS = {"spore"}
local function checkforcrowding(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local spores = TheSim:FindEntities(x,y,z, TUNING.MUSHSPORE_MAX_DENSITY_RAD, SPORE_TAGS)
    if #spores > TUNING.MUSHSPORE_MAX_DENSITY then
        inst.components.perishable:SetPercent(0)
    else
        inst.crowdingtask = inst:DoTaskInTime(TUNING.MUSHSPORE_DENSITY_CHECK_TIME + math.random()*TUNING.MUSHSPORE_DENSITY_CHECK_VAR, checkforcrowding)
    end
end

-- Simulate DST's SetLocalMultiplier in DS
-- Local helper to simulate DST's SetLocalMultiplier in DS (singleplayer)

local function SetLocalMultiplier(inst, multiplier)
    if not (inst and inst.components and inst.components.perishable) then
        return
    end

    if not inst._base_perish_time then
        inst._base_perish_time = inst.components.perishable.perishtime
    end

    local perish = inst.components.perishable

    local old_perishtime = perish.perishtime
    local old_percent = perish:GetPercent()  -- Get the current perish percentage

    -- ✅ Corrected logic: lower multiplier = slower decay = longer perish time
    local new_perishtime = inst._base_perish_time / multiplier

    perish:SetPerishTime(new_perishtime)
    perish:SetPercent(old_percent)  -- Set the remaining percent to keep the same progress
    perish:StartPerishing()
end

local function onpickup(inst)
    --These last longer when held
    --inst.components.perishable:SetLocalMultiplier( TUNING.SEG_TIME * 3/ TUNING.PERISH_SLOW )
    SetLocalMultiplier(inst, TUNING.SEG_TIME * 3/ TUNING.PERISH_SLOW )
    if inst.crowdingtask ~= nil then
        inst.crowdingtask:Cancel()
        inst.crowdingtask = nil
    end
end

local function ondropped(inst)
    --Disappears faster when floating
    --inst.components.perishable:SetLocalMultiplier(1)
    SetLocalMultiplier(inst, 1)
    if inst.components.workable ~= nil then
        inst.components.workable:SetWorkLeft(1)
    end

    if inst.components.stackable ~= nil then
        while inst.components.stackable:StackSize() > 1 do
            local item = inst.components.stackable:Get()
            if item ~= nil then
                if item.components.inventoryitem ~= nil then
                    item.components.inventoryitem:OnDropped()
                end
                item.Physics:Teleport(inst.Transform:GetWorldPosition())
            end
        end
    end

    if inst.crowdingtask == nil then
        inst.crowdingtask = inst:DoTaskInTime(TUNING.MUSHSPORE_DENSITY_CHECK_TIME + math.random()*TUNING.MUSHSPORE_DENSITY_CHECK_VAR, checkforcrowding)
    end
end

local function onload(inst)
    -- If we loaded, then just turn the light on
    inst.Light:Enable(true)
    inst.DynamicShadow:Enable(true)
end

local function makespore(data)

    local function onworked(inst, worker)
        if worker.components.inventory ~= nil then
			SetLocalMultiplier(inst, TUNING.SEG_TIME * 3/ TUNING.PERISH_SLOW )
            worker.components.inventory:GiveItem(inst, nil, inst:GetPosition())
            worker.SoundEmitter:PlaySound("dontstarve/common/butterfly_trap")
        end
    end

	local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
    	inst.entity:AddDynamicShadow()
        inst.entity:AddLight()
        --inst.entity:AddNetwork()

    	MakeCharacterPhysics(inst, 1, .5)

        inst.AnimState:SetBuild(data.build)
        inst.AnimState:SetBank("mushroom_spore")
        inst.AnimState:PlayAnimation("flight_cycle", true)

        inst.DynamicShadow:Enable(false)

	    inst.Light:SetColour(unpack(data.lightcolour))
	    inst.Light:SetIntensity(0.75)
	    inst.Light:SetFalloff(0.5)
	    inst.Light:SetRadius(2)
	    inst.Light:Enable(false)

	    inst.DynamicShadow:SetSize(.8, .5)

        inst:AddTag("show_spoilage")
        inst:AddTag("spore")

        --inst.entity:SetPristine()

        --if not TheWorld.ismastersim then
            --return inst
        --end

        --inst.scrapbook_anim = "flight_cycle"
        --inst.scrapbook_animoffsety = 65
        --inst.scrapbook_animpercent = 0.36

        inst:AddComponent("inspectable")

        inst:AddComponent("knownlocations")
		inst:AddComponent("tradable")

	    inst:AddComponent("locomotor") -- locomotor must be constructed before the stategraph
	    inst.components.locomotor:EnableGroundSpeedMultiplier(false)
	    inst.components.locomotor:SetTriggersCreep(false)
	    inst.components.locomotor.walkspeed = 2

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.canbepickedup = false
		inst.components.inventoryitem.imagename = data.inventoryimage
		inst.components.inventoryitem.atlasname = "images/inventoryimages/"..data.inventoryimage..".xml"

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.NET)
        inst.components.workable:SetWorkLeft(1)
        inst.components.workable:SetOnFinishCallback(onworked)

        inst:AddComponent("perishable")
		inst._base_perish_time = TUNING.SEG_TIME * 3
        inst.components.perishable:SetPerishTime(inst._base_perish_time)
        inst.components.perishable:StartPerishing()
        inst.components.perishable:SetPercent(1)
        inst.components.perishable:SetOnPerishFn(depleted)

        inst:AddComponent("stackable")

        inst:AddComponent("burnable")
        inst.components.burnable:SetFXLevel(1)
        inst.components.burnable:SetBurnTime(1)
        inst.components.burnable:AddBurnFX("fire", Vector3(0, 0, 0), "spore")
        inst.components.burnable:SetOnIgniteFn(DefaultBurnFn)
        inst.components.burnable:SetOnBurntFn(DefaultBurntFn)
        inst.components.burnable:SetOnExtinguishFn(DefaultExtinguishFn)

        inst:AddComponent("propagator")
        inst.components.propagator.acceptsheat = true
        inst.components.propagator:SetOnFlashPoint(DefaultIgniteFn)
        inst.components.propagator.flashpoint = 1
        inst.components.propagator.decayrate = 0.5
        inst.components.propagator.damages = false

        --MakeHauntablePerish(inst, .5)

        inst:ListenForEvent("onputininventory", onpickup)
        inst:ListenForEvent("ondropped", ondropped)

	    inst:SetStateGraph("SGspore")
	    inst:SetBrain(brain)

        -- note: the first check is faster, because this might be from dropping a stack
        inst.crowdingtask = inst:DoTaskInTime(1 + math.random()*TUNING.MUSHSPORE_DENSITY_CHECK_VAR, checkforcrowding)

        inst.OnLoad = onload

        return inst
	end

	return fn
end

STRINGS.NAMES.SPORE_MEDIUM = "Red Spore"
STRINGS.NAMES.SPORE_SMALL = "Green Spore"
STRINGS.NAMES.SPORE_TALL = "Blue Spore"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_MEDIUM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_MEDIUM.GENERIC = "Hasn't a care in the world."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_MEDIUM.HELD = "I'll keep a little light in my pocket."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_SMALL = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_SMALL.GENERIC = "That's a sight for spore eyes."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_SMALL.HELD = "I'll keep a little light in my pocket."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_TALL = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_TALL.GENERIC = "It's just drifting around."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SPORE_TALL.HELD = "I'll keep a little light in my pocket."

return Prefab(MUSHTREE_SPORE_BLUE, makespore(data.tall), assets),
    Prefab(MUSHTREE_SPORE_RED, makespore(data.medium), assets),
    Prefab(MUSHTREE_SPORE_GREEN, makespore(data.small), assets)
