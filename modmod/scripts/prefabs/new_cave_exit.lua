local PopupDialogScreen = require "screens/popupdialog"

local assets=
{
	Asset("ANIM", "anim/cave_exit_rope.zip"),
}


local function GetVerb(inst)
	return STRINGS.ACTIONS.ACTIVATE.CLIMB
end

local function onnear(inst)
	inst.AnimState:PlayAnimation("down")
    inst.AnimState:PushAnimation("idle_loop", true)
    inst.SoundEmitter:PlaySound("dontstarve/cave/rope_down")
end

local function onfar(inst)
    inst.AnimState:PlayAnimation("up")
    inst.SoundEmitter:PlaySound("dontstarve/cave/rope_up")
end

local function DropHushFishBowlOnCaveEnter(inst)
    if inst and inst.components.inventory then
        local eyebone = inst.components.inventory:FindItem(function(item)
            return item.prefab == "hutch_fishbowl"
        end)

        -- Check if in backpack
        local backpack = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.BACK or EQUIPSLOTS.BODY)
        if backpack and backpack.components.container then
            local inside_eyebone = backpack.components.container:FindItem(function(item)
                return item.prefab == "hutch_fishbowl"
            end)

            if inside_eyebone then
                backpack.components.container:DropItem(inside_eyebone, true, true)
            end
        end

        -- Drop from inventory
        if eyebone then
            local pos = inst:GetPosition()
            inst.components.inventory:DropItem(eyebone, true, true)
            --eyebone.Transform:SetPosition(pos.x, pos.y, pos.z)
        end
    end
end



local function OnActivate(inst)
	DropHushFishBowlOnCaveEnter(GetPlayer())
	SetPause(true)
	local level = GetWorld().topology.level_number or 1
	local function head_upwards()
		SaveGameIndex:GetSaveFollowers(GetPlayer())

		local function onsaved()
		    SetPause(false)
		    StartNextInstance({reset_action=RESET_ACTION.LOAD_SLOT, save_slot = SaveGameIndex:GetCurrentSaveSlot()}, true)
		end

		local cave_num =  SaveGameIndex:GetCurrentCaveNum()
		if level == 1 then
			SaveGameIndex:SaveCurrent(function() SaveGameIndex:EnterWorld("survival", onsaved) end, "ascend", cave_num)
		else
			-- Ascend
			local level = level - 1
			
			SaveGameIndex:SaveCurrent(function() SaveGameIndex:EnterWorld("cave", onsaved, nil, cave_num, level) end, "ascend", cave_num)
		end
	end
	GetPlayer().HUD:Hide()
	TheFrontEnd:Fade(false, 2, function()
									head_upwards()
								end)
end

local function GetStatus(inst)
	return "OPEN"
end

local function fn(Sim)
	local inst = CreateEntity()
	local trans = inst.entity:AddTransform()
	local anim = inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
     
    local minimap = inst.entity:AddMiniMapEntity()
    minimap:SetIcon( "cave_open2.png" )
    
    anim:SetBank("exitrope")
    anim:SetBuild("cave_exit_rope")

    inst:AddComponent("playerprox")
    inst.components.playerprox:SetDist(5,7)
    inst.components.playerprox:SetOnPlayerFar(onfar)
    inst.components.playerprox:SetOnPlayerNear(onnear)

    inst:AddComponent("inspectable")
	inst.components.inspectable.getstatus = GetStatus

	inst:AddComponent("activatable")
    inst.components.activatable.OnActivate = OnActivate
    inst.components.activatable.inactive = true
    inst.components.activatable.getverb = GetVerb
	inst.components.activatable.quickaction = true

    return inst
end

STRINGS.NAMES.NEW_CAVE_EXIT = "Rope"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NEW_CAVE_EXIT = "I've had enough discovery for now."
--STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAVE_EXIT.OPEN = "I've had enough discovery for now."

return Prefab( "common/new_cave_exit", fn, assets) 
