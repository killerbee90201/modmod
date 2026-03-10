--require("worldsettingsutil")

local assets =
{
	Asset("ANIM", "anim/new_batcave.zip"),
}

local prefabs =
{
	"bat"
}

local function ReturnChildren(inst)
	for k,child in pairs(inst.components.childspawner.childrenoutside) do
		if child.components.homeseeker then
			child.components.homeseeker:GoHome()
		end
		child:PushEvent("gohome")
	end
end

local function onnear(inst)
    if inst.components.childspawner.childreninside >= inst.components.childspawner.maxchildren then
        local tries = 10
        while inst.components.childspawner:CanSpawn() and tries > 0 do
            local bat = inst.components.childspawner:SpawnChild()
            if bat ~= nil then
                bat:DoTaskInTime(0, function() bat:PushEvent("panic") end)
            end
            tries = tries - 1
        end
        inst.SoundEmitter:PlaySound("dontstarve/cave/bat_cave_explosion")
        inst.SoundEmitter:PlaySound("dontstarve/creatures/bat/taunt")
    end
end

local function onaddchild( inst, count )
    if inst.components.childspawner.childreninside == inst.components.childspawner.maxchildren then
        inst.AnimState:PlayAnimation("eyes",true)
        inst.SoundEmitter:PlaySound("dontstarve/cave/bat_cave_warning", "full")
    end
end

local function onspawnchild( inst, child )
    inst.AnimState:PlayAnimation("idle",true)
    inst.SoundEmitter:KillSound("full")
    inst.SoundEmitter:PlaySound("dontstarve/cave/bat_cave_bat_spawn")
end

local function OnEntityWake(inst)
    if inst.components.childspawner.childreninside == inst.components.childspawner.maxchildren then
        inst.AnimState:PlayAnimation("eyes",true)
        inst.SoundEmitter:PlaySound("dontstarve/cave/bat_cave_warning", "full")
    end
end

local function OnEntitySleep(inst)
    inst.SoundEmitter:KillSound("full")
end

local function onisday(inst)
    if GetClock():IsDay() then
        inst.components.childspawner:StopSpawning()
    else
        inst.components.childspawner:StartSpawning()
    end
end

local function OnPreLoad(inst, data)
    --WorldSettings_ChildSpawner_PreLoad(inst, data, TUNING.BATCAVE_SPAWN_PERIOD, TUNING.BATCAVE_REGEN_PERIOD)
end

local function fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    --inst.entity:AddNetwork()

    inst.MiniMapEntity:SetIcon("new_batcave.tex")

    inst.AnimState:SetBuild("new_batcave")
    inst.AnimState:SetBank("new_batcave")
    inst.AnimState:PlayAnimation("idle")

    MakeObstaclePhysics(inst, 1.3)

    --inst.entity:SetPristine()
    --if not TheWorld.ismastersim then
        --return inst
    --end

	inst:AddComponent("childspawner")
	inst.components.childspawner:SetRegenPeriod(TUNING.BATCAVE_REGEN_PERIOD)
	inst.components.childspawner:SetSpawnPeriod(TUNING.BATCAVE_SPAWN_PERIOD)
	inst.components.childspawner:SetMaxChildren(TUNING.BATCAVE_MAX_CHILDREN)
    --WorldSettings_ChildSpawner_SpawnPeriod(inst, TUNING.BATCAVE_SPAWN_PERIOD, TUNING.BATCAVE_ENABLED)
    --WorldSettings_ChildSpawner_RegenPeriod(inst, TUNING.BATCAVE_REGEN_PERIOD, TUNING.BATCAVE_ENABLED)
    if not TUNING.BATCAVE_ENABLED then
        inst.components.childspawner.childreninside = 0
    end
	inst.components.childspawner.childname = "bat"
    inst.components.childspawner:StartSpawning()
    inst.components.childspawner:StartRegen()
	--[MISSING]
    --inst.components.childspawner:SetOnAddChildFn( onaddchild )
    inst.components.childspawner:SetSpawnedFn( onspawnchild )
    -- initialize with no children
    inst.components.childspawner.childreninside = 0

    inst:AddComponent("inspectable")

    inst:AddComponent("playerprox")
    inst.components.playerprox:SetOnPlayerNear(onnear)
    inst.components.playerprox:SetDist(6, 40)

	inst:ListenForEvent( "daytime", function(it, data) 
			onisday(inst)
        end, GetWorld())  
		inst:ListenForEvent( "dusktime", function(it, data) 
			onisday(inst)
        end, GetWorld())  
		inst:ListenForEvent( "nighttime", function(it, data) 
			onisday(inst)
        end, GetWorld())  
    onisday(inst)

    inst.OnPreLoad = OnPreLoad

	return inst
end

STRINGS.NAMES.NEW_BATCAVE = "Bat Cave"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NEW_BATCAVE = "I don't want to wake them."

return Prefab("new_batcave", fn, assets, prefabs)
