local assets =
{
	Asset("ANIM", "anim/minifan.zip"),
    Asset("ANIM", "anim/swap_minifan.zip"),
    Asset("SOUND", "sound/common.fsb"),
}
 
local prefabs =
{
    "fan_wheel",
}    

local function onequip(inst, owner) 
    --owner.components.combat.damage = TUNING.PICK_DAMAGE 
    --inst.components.burnable:Ignite()
    owner.AnimState:OverrideSymbol("swap_object", "swap_minifan", "swap_minifan")
    owner.AnimState:Show("ARM_carry") 
    owner.AnimState:Hide("ARM_normal") 
	
    if inst._wheel ~= nil then
        inst._wheel:Remove()
    end
    --inst.SoundEmitter:PlaySound("dontstarve/wilson/torch_LP", "torch")
    --inst.SoundEmitter:PlaySound("dontstarve/wilson/torch_swing")
    --inst.SoundEmitter:SetParameter( "torch", "intensity", 1 )

    inst._wheel = SpawnPrefab( "fan_wheel" )
    local follower = inst._wheel.entity:AddFollower()
    follower:FollowSymbol( owner.GUID, "swap_object", 0, -114, 1 )
	inst._wheel.parent = owner
	
	if inst._owner ~= nil then
        inst:RemoveEventCallback("locomote", inst._onlocomote, inst._owner)
    end
    inst._owner = owner
    inst:ListenForEvent("locomote", inst._onlocomote, owner)
    
    --take a percent of fuel next frame instead of this one, so we can remove the torch properly if it runs out at that point
	--inst:DoTaskInTime(0, function()
 	    --if inst.components.fueled.currentfuel < inst.components.fueled.maxfuel then
		    --inst.components.fueled:DoDelta(-inst.components.fueled.maxfuel*.01)
	    --end
	--end)
end

local function onunequip(inst,owner) 

	inst._wheel:Remove()
    inst._wheel = nil
	
	if inst._owner ~= nil then
        inst:RemoveEventCallback("locomote", inst._onlocomote, inst._owner)
        inst._owner = nil
    end
	
	if inst.components.fueled ~= nil then
        inst.components.fueled:StopConsuming()
        inst.components.insulator:SetInsulation(0)
		--inst.components.heater.iscooler = false
    end
    
    --inst.components.burnable:Extinguish()
    --owner.components.combat.damage = owner.components.combat.defaultdamage 
    owner.AnimState:Hide("ARM_carry") 
    owner.AnimState:Show("ARM_normal")
    --inst.SoundEmitter:KillSound("torch")
    --inst.SoundEmitter:PlaySound("dontstarve/common/fireOut")        
end

local function ondepleted(inst)
    if inst.components.inventoryitem ~= nil and inst.components.inventoryitem:IsHeld() then
        inst.components.inventoryitem.owner:PushEvent("itemranout", {
            prefab = inst.prefab,
            equipslot = inst.components.equippable.equipslot,
            announce = "ANNOUNCE_FAN_OUT",
        })
    end

    inst:Remove()
end
local function GetHeatFn(inst)
	local currentPlayerTemp = GetPlayer().components.temperature:GetCurrent()
	if inst.components.fueled.consuming then
		if currentPlayerTemp > 55 then 
			return 55
		end
	end
	return GetPlayer().components.temperature:GetCurrent()
end

local function fn(Sim)
	local inst = CreateEntity()
	local trans = inst.entity:AddTransform()
	local anim = inst.entity:AddAnimState()
    local sound = inst.entity:AddSoundEmitter()
    anim:SetBank("minifan")
    anim:SetBuild("minifan")
    anim:PlayAnimation("idle")
    MakeInventoryPhysics(inst)
    if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then 
		MakeInventoryFloatable(inst)
	end
    
    inst:AddComponent("weapon")
	inst.components.weapon:SetDamage(TUNING.MINIFAN_DAMAGE)
    
	--inst.components.weapon:SetAttackCallback(
        --function(inst, attacker, target)
           -- if target.components.burnable then
                --if math.random() < TUNING.TORCH_ATTACK_IGNITE_PERCENT*target.components.burnable.flammability then
                   -- target.components.burnable:Ignite()
               -- end
           -- end
       -- end
    --)
    
    -----------------------------------
    --inst:AddComponent("lighter")
    -----------------------------------
    
    inst:AddComponent("inventoryitem")
	inst.components.inventoryitem.imagename = "minifan"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/minifan.xml"

    -----------------------------------
    
    inst:AddComponent("equippable")

    --inst.components.equippable:SetOnPocket( function(owner) inst.components.burnable:Extinguish()  end)
    
    inst.components.equippable:SetOnEquip( onequip )
     
    inst.components.equippable:SetOnUnequip( onunequip )
    

    inst:AddComponent("heater")
	inst.components.heater.iscooler = true
    inst.components.heater.equippedheatfn = GetHeatFn
	--inst.components.heater.heatfn = GetHeatFn
	
	inst:AddComponent("insulator")
    inst.components.insulator:SetInsulation(TUNING.INSULATION_SMALL)
    inst.components.insulator:SetSummer()
    -----------------------------------
    
    inst:AddComponent("inspectable")
 
    -----------------------------------
    
    --inst:AddComponent("burnable")
    --inst.components.burnable.canlight = false
    --inst.components.burnable.fxprefab = nil
    --inst.components.burnable:AddFXOffset(Vector3(0,1.5,-.01))
    ----------------------------------------
    
    -----------------------------------
    
    --inst:AddComponent("fueled")
    
    inst:AddComponent("fueled")
    inst.components.fueled:InitializeFuelLevel(TUNING.MINIFAN_FUEL)
	inst.components.fueled:SetDepletedFn(ondepleted)
	
	inst._onlocomote = function(owner)
        if owner.components.locomotor.wantstomoveforward then
            if not inst.components.fueled.consuming then
                inst.components.fueled:StartConsuming()
                inst.components.insulator:SetInsulation(TUNING.INSULATION_SMALL)
				inst.components.heater.iscooler = true
                inst._wheel:SetSpinning(true)
            end
        elseif inst.components.fueled.consuming then
            inst.components.fueled:StopConsuming()
            inst.components.insulator:SetInsulation(0)
			--inst.components.heater.iscooler = false
            inst._wheel:SetSpinning(false)
        end
    end

    --inst.components.fueled:SetUpdateFn( function()
        --if GetSeasonManager():IsRaining() and not 
          --      (inst.components.inventoryitem and inst.components.inventoryitem.owner and 
          --      inst.components.inventoryitem.owner.components.moisture and inst.components.inventoryitem.owner.components.moisture.sheltered) then
        --    inst.components.fueled.rate = 1 + TUNING.TORCH_RAIN_RATE*GetSeasonManager():GetPrecipitationRate()
        --else
           -- inst.components.fueled.rate = 1
        --end
    --end)


    --inst.components.fueled:SetSectionCallback(
       -- function(section)
           -- if section == 0 then
              --  --when we burn out
              --  if inst.components.burnable then 
				--	inst.components.burnable:Extinguish() 
			--	end
				
              --  if inst.components.inventoryitem and inst.components.inventoryitem:IsHeld() then
                  --  local owner = inst.components.inventoryitem.owner
                --    inst:Remove()
                    
                --    if owner then
                --        owner:PushEvent("torchranout", {torch = inst})
               --     end
              --  end
                
          --  end
       -- end)
   -- inst.components.fueled:InitializeFuelLevel(TUNING.TORCH_FUEL)
  --  inst.components.fueled:SetDepletedFn(function(inst) inst:Remove() end)
    
    return inst   
end   

require("recipe")
local repice_minifan = Recipe("minifan", {Ingredient("twigs", 3), Ingredient("petals",1)}, RECIPETABS.DRESS, TECH.NONE)	

repice_minifan.atlas = "images/inventoryimages/minifan.xml"
repice_minifan.image = "minifan.tex"

STRINGS.NAMES.MINIFAN = "Whirly Fan"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MINIFAN = "Somehow the breeze comes out the back twice as fast."
STRINGS.RECIPE_DESC.MINIFAN ="You have to run to create a breeze!"

return Prefab( "common/inventory/minifan", fn, assets, prefabs) 