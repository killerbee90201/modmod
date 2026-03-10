SetSharedLootTable('sculptures_loot',
{
    {'marble', 1.0},
    {'marble', 0.5},
})

SetSharedLootTable('sculptures_loot_empty',
{
})

local function onworked(inst, worker, workleft)
    if inst._task ~= nil then
        inst:Reanimate()
    elseif workleft <= TUNING.SCULPTURE_COVERED_WORK then
        inst.components.workable.workleft = 0
    end
end

local PIECE_NAME =
{
    ["sculpture_rookbody"] = "sculpture_rooknose",
    ["sculpture_bishopbody"] = "sculpture_bishophead",
    ["sculpture_knightbody"] = "sculpture_knighthead",
}

local function DoStruggle(inst, count)
    inst.AnimState:PlayAnimation("jiggle")
    inst.SoundEmitter:PlaySound("dontstarve/common/together/sculptures/shake")
    inst._task =
        count > 1 and
        inst:DoTaskInTime(inst.AnimState:GetCurrentAnimationLength(), DoStruggle, count - 1) or
        inst:DoTaskInTime(inst.AnimState:GetCurrentAnimationLength() + math.random() + .6, DoStruggle, math.max(1, math.random(3) - 1))
end

local function StartStruggle(inst)
    if inst._task == nil then
        inst._task = inst:DoTaskInTime(math.random(), DoStruggle, 1)
    end
end

local function StopStruggle(inst)
    if inst._task ~= nil then
        inst._task:Cancel()
        inst._task = nil
    end
end

local function CheckMorph(inst)
    if inst.components.repairable == nil and
        inst.components.workable.workleft > TUNING.SCULPTURE_COVERED_WORK and
        --(TheWorld.state.isfullmoon or TheWorld.state.isnewmoon) and
		GetClock():GetMoonPhase() == "full" and GetClock():IsNight() and 
        not inst:IsAsleep() and
        inst._reanimatetask == nil then
        StartStruggle(inst)
    else
        StopStruggle(inst)
    end
end

local function MakeFixed(inst)
    --inst.MiniMapEntity:SetIcon(inst.prefab.."_fixed.png")

	inst.components.workable:SetWorkAction(ACTIONS.MINE)
    inst.components.workable:SetOnWorkCallback(onworked)

    if inst.components.repairable ~= nil then
        inst:RemoveComponent("repairable")

        inst.SoundEmitter:PlaySound("dontstarve/common/together/sculptures/shake")
        inst.AnimState:PlayAnimation("jiggle")
        inst.AnimState:PushAnimation("fixed", false)
    else
        inst.AnimState:PlayAnimation("fixed")
    end

    inst.components.lootdropper:SetChanceLootTable(nil)

    CheckMorph(inst)
end

local function checkpiece(inst, piece)
    local basename = string.sub(inst.prefab, 1, -5) --remove "body" suffix
    if basename == string.sub(piece.prefab, 1, #basename) then
        return true
    end
    return false, "WRONGPIECE"
end

local function MakeBroken(inst)
    inst.AnimState:PlayAnimation("med")

    inst.components.workable:SetOnWorkCallback(nil)

    if inst.components.repairable == nil then
        inst:AddComponent("repairable")
        inst.components.repairable.repairmaterial = "sculpture"
        inst.components.repairable.onrepaired = MakeFixed
        inst.components.repairable.checkmaterialfn = checkpiece
        inst.components.repairable.noannounce = true
    end

	inst.components.workable:SetWorkAction(nil)
	--inst.components.lootdropper:SetChanceLootTable("sculptures_loot_empty")
    StopStruggle(inst)
end

local function getstatus(inst)
    return (inst._task ~= nil and "READY")
        or (inst.components.repairable ~= nil and "UNCOVERED")
        or (inst.components.workable.workleft > TUNING.SCULPTURE_COVERED_WORK and "FINISHED")
        or "COVERED"
end

local function IsHole(x,y,z)
    return GetGroundTypeAtPosition(Vector3(x,y,z)) == GROUND.IMPASSABLE 
end

local function IsPointNearHole(x,y,z)
    local ground = GetWorld()
    local radius = .5


    for i = -radius, radius, 1 do
        if IsHole(x - radius, y, z + i) or IsHole(x + radius, y, z + i) then
            return true
        end
    end
    for i = -(radius - 1), radius - 1, 1 do
        if IsHole(x + i, y, z -radius) or IsHole(x + i, y, z + radius) then
            return true
        end
    end
    return false
end

local function NoHoles(pt)
    return not IsPointNearHole(pt.x, pt.y, pt.z)
end

local function onworkfinished(inst, worker)
    inst.SoundEmitter:PlaySound("dontstarve/wilson/rock_break")

    MakeBroken(inst)

    if inst.components.lootdropper.chanceloottable ~= nil then
	    inst.components.lootdropper:DropLoot(inst:GetPosition())
        -- say the uncovered state description string
		if worker ~= nil and worker.components.talker ~= nil and worker:HasTag("player") then
            worker.components.talker:Say(inst.components.inspectable:GetDescription(worker, inst, "UNCOVERED"))
        end
	else
		local pos = inst:GetPosition()
        local offset = FindWalkableOffset(pos, math.random() * TUNING.TWOPI, inst:GetPhysicsRadius(1) + 0.1, 60, false, false, NoHoles) or Vector3(2, 0, 0)
		local piece = SpawnPrefab(PIECE_NAME[inst.prefab])
		piece.Transform:SetPosition((pos + offset):Get())
    end
end

local function onworkload(inst)
    if inst.components.workable.workleft > TUNING.SCULPTURE_COVERED_WORK then
        MakeFixed(inst)
    elseif inst.components.workable.workleft <= 0 then
        MakeBroken(inst)
    end
end

local function onshadowchessroar(inst)
    if inst.components.repairable == nil and inst.components.workable.workleft > TUNING.SCULPTURE_COVERED_WORK then
        inst:Reanimate(inst, true)
    end
end

local function makesculpture(name, physics_radius, scale, second_piece_name, pointofinterest_height)
    local assets =
    {
        Asset("ANIM", "anim/sculpture_"..name..".zip"),
        --Asset("MINIMAP_IMAGE", "sculpture_"..name.."body_full.png"),
        --Asset("MINIMAP_IMAGE", "sculpture_"..name.."body_fixed.png"),
    }

    local prefabs =
    {
        "marble",
        "gears",
        --"chesspiece_"..name.."_sketch",
        --"shadow_"..name,
    }

    if second_piece_name ~= nil then
        table.insert(prefabs, "sculpture_"..second_piece_name)
    end

    local function Reanimate(inst, forceshadow)
        if inst._reanimatetask == nil then
            StopStruggle(inst)

            --TheWorld:PushEvent("ms_unlockchesspiece", name)
            inst.components.lootdropper:SpawnLootPrefab("chesspiece_"..name.."_sketch")

            inst.components.workable:SetOnWorkCallback(nil)
            inst.components.workable:SetOnFinishCallback(nil)
			inst.components.workable:SetWorkAction(nil)
            --inst.components.workable:SetWorkable(false)

            inst.AnimState:PlayAnimation("transform")
            inst.SoundEmitter:PlaySound("dontstarve/wilson/rock_break")
            RemovePhysicsColliders(inst)
            inst:AddTag("NOCLICK")
            inst.persists = false
            inst._reanimatetask = inst:DoTaskInTime(2, ErodeAway)

            local creaturename = name
            --if TheWorld.state.isnewmoon or forceshadow then
                --creaturename = "shadow_"..creaturename
                --inst.components.lootdropper:SpawnLootPrefab("gears")
                --inst.components.lootdropper:SpawnLootPrefab("gears")
            --end

            local creature = SpawnPrefab(creaturename)
            creature.Transform:SetPosition(inst.Transform:GetWorldPosition())
            creature.Transform:SetRotation(inst.Transform:GetRotation())
            creature.sg:GoToState("taunt")

            local player = GetPlayer()
            if player ~= nil and creature:IsNear(player, 20) then
                creature.components.combat:SetTarget(player)
            end
        end
    end
	
	local function GetRandomPointInArea(area_x, area_y, radius, tries)
		tries = tries or 50
		local map = GetWorld().Map
		local x_min, x_max = area_x - radius, area_x + radius
		local y_min, y_max = area_y - radius, area_y + radius

		for i = 1, tries do
			local x = math.random() * (x_max - x_min) + x_min
			local y = math.random() * (y_max - y_min) + y_min
			local tile = map:GetTileAtPoint(x, 0, y)
			
			if tile ~= GROUND.IMPASSABLE and tile ~= GROUND.INVALID then
				return Vector3(x, 0, y)
			end
		end

		return nil -- couldn't find a valid point
	end


    local onloadpostpass = second_piece_name ~= nil and function(inst)
        local second_piece = SpawnPrefab("sculpture_"..second_piece_name)

        local placed = false
        while not placed do
			local TheWorld = GetWorld()
            local topology = TheWorld.topology
            local area = topology.nodes[math.random(#topology.nodes)]
			if not table.contains(area.tags, "not_mainland") then
				local point = GetRandomPointInArea(area.x, area.y, 50)
				local points_x = point.x
				local points_y = point.z
				--local points_x, points_y = TheWorld.Map:GetRandomPointsForSite(area.x, area.y, area.poly, 1)
				--if #points_x == 1 and #points_y == 1 then
					local x = points_x
					local z = points_y

					--if TheWorld.Map:CanPlantAtPoint(x, 0, z) then
						second_piece.Transform:SetPosition(x, 0, z)
						placed = true
					--end
				--end
			end
        end
    end or nil

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        inst.entity:AddMiniMapEntity()
        --inst.entity:AddNetwork()

        inst:AddTag("statue")
        inst:AddTag("sculpture")
        inst:AddTag("chess_moonevent")
        inst:AddTag("antlion_sinkhole_blocker")

        MakeObstaclePhysics(inst, physics_radius)

        inst.Transform:SetFourFaced()
        inst.Transform:SetScale(scale, scale, scale)

        inst.AnimState:SetBank(name)
        inst.AnimState:SetBuild("sculpture_"..name)
        inst.AnimState:PlayAnimation("full")
        inst.AnimState:SetFinalOffset(1)

        inst:SetPrefabName("sculpture_"..name.."body")
        inst.MiniMapEntity:SetIcon("sculpture_"..name..".tex")

        --inst.scrapbook_anim = "full"
        --inst.scrapbook_specialinfo = "SCULPTURE"

        --if not TheNet:IsDedicated() and not second_piece_name then
            --inst:AddComponent("pointofinterest")
            --inst.components.pointofinterest:SetHeight(pointofinterest_height)
        --end

        --inst.entity:SetPristine()

        --if not TheWorld.ismastersim then
            --return inst
        --end

        --inst.scrapbook_adddeps = { "sculpture_"..name.."head" }

        inst:AddComponent("lootdropper")
        inst.components.lootdropper:SetChanceLootTable("sculptures_loot")

        inst:AddComponent("inspectable")
        inst.components.inspectable.getstatus = getstatus

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.MINE)
        inst.components.workable:SetMaxWork(TUNING.SCULPTURE_COMPLETE_WORK)
        inst.components.workable:SetWorkLeft(TUNING.SCULPTURE_COVERED_WORK)
        inst.components.workable:SetOnFinishCallback(onworkfinished)
        inst.components.workable:SetOnLoadFn(onworkload)
        inst.components.workable.savestate = true

        --MakeHauntableWork(inst)

        inst.OnLoadPostPass = onloadpostpass
        inst.OnEntityWake = CheckMorph
        inst.OnEntitySleep = CheckMorph

		
        inst:ListenForEvent("fullmoon", function(world, data) CheckMorph(inst) end, GetWorld())
        --inst:WatchWorldState("isfullmoon", CheckMorph)
        --inst:WatchWorldState("isnewmoon", CheckMorph)

        inst:ListenForEvent("shadowchessroar", onshadowchessroar)

        inst.Reanimate = Reanimate

        return inst
    end

    local prefab_name = "sculpture_"..(second_piece_name ~= nil and name or (name.."body"))
    return Prefab(prefab_name, fn, assets, prefabs)
end

local ROOK_VOLUME = 1.575 --2.25 * .7
local KNIGHT_VOLUME = 0.66
local BISHOP_VOLUME = 0.70
local ROOK_SCALE = .7
local KNIGHT_SCALE = 1
local BISHOP_SCALE = 1


STRINGS.NAMES.SCULPTURE_BISHOPBODY = "Marble Sculpture"
STRINGS.NAMES.SCULPTURE_KNIGHTBODY = "Marble Sculpture"
STRINGS.NAMES.SCULPTURE_ROOKBODY = "Marble Sculpture"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPBODY = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPBODY.COVERED = "It looks old, but it feels new."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPBODY.FINISHED = "Now what?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPBODY.READY = "Something's moving inside."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPBODY.UNCOVERED = "There's a big piece missing."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTBODY = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTBODY.COVERED = "It's an odd marble statue."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTBODY.FINISHED = "At least it's back in one piece now."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTBODY.READY = "Something's moving inside."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTBODY.UNCOVERED = "I guess he cracked under the pressure."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKBODY = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKBODY.COVERED = "It's some sort of marble statue."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKBODY.FINISHED = "All patched up."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKBODY.READY = "Something's moving inside."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKBODY.UNCOVERED = "It's not in the best shape."

return makesculpture("rook",   ROOK_VOLUME,   ROOK_SCALE,   nil, -10),
       makesculpture("rook",   ROOK_VOLUME,   ROOK_SCALE,   "rooknose"),
       makesculpture("knight", KNIGHT_VOLUME, KNIGHT_SCALE, nil, 170),
       makesculpture("knight", KNIGHT_VOLUME, KNIGHT_SCALE, "knighthead"),
       makesculpture("bishop", BISHOP_VOLUME, BISHOP_SCALE, nil, 100),
       makesculpture("bishop", BISHOP_VOLUME, BISHOP_SCALE, "bishophead")
