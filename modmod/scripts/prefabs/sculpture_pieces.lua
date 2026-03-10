local PHYSICS_RADIUS = .1

--local function onunequip(inst, owner)
    --owner.AnimState:ClearOverrideSymbol("swap_body")
--end

local function makepiece(name)
    local assets =
    {
        Asset("ANIM", "anim/sculpture_pieces.zip"),
        Asset("ANIM", "anim/swap_sculpture_"..name..".zip"),
	}

	local prefabs =
	{
		--"underwater_salvageable",
		--"splash_green",
	}

    local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_body", "swap_sculpture_"..name, "swap_body")

    local handItem = owner.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    if handItem then
        -- Try putting it in the inventory first
        local success = owner.components.inventory:GiveItem(handItem)

        -- If it didn't go in (inventory + backpack full), then drop it
        if not success then
            owner.components.inventory:DropItem(handItem)
        end
    end

    -- Add tag to block equipping hand slot
    --if not owner:HasTag("sculpture_hands_blocked") then
        --owner:AddTag("sculpture_hands_blocked")
    --end
end


local function onunequip(inst, owner)
    -- Restore normal visuals
    owner.AnimState:ClearOverrideSymbol("swap_body")

    -- Allow equipping hands again
    --owner:RemoveTag("sculpture_hands_blocked")
end

	
	local function MakeSmallHeavyObstaclePhysics(inst, rad, height)
		inst:AddTag("blocker")
		local phys = inst.entity:AddPhysics()
		--inventory physics
		phys:SetFriction(.1)
		phys:SetDamping(0)
		phys:SetRestitution(0)
		--obstacle physics
		phys:SetMass(0)
		phys:SetCollisionGroup(COLLISION.OBSTACLES)
		phys:ClearCollisionMask()
		phys:CollidesWith(COLLISION.ITEMS)
		phys:CollidesWith(COLLISION.CHARACTERS)
		phys:SetCapsule(rad, height or 2)
		return phys
	end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        --inst.entity:AddNetwork()
        inst.entity:AddMiniMapEntity()

        MakeSmallHeavyObstaclePhysics(inst, PHYSICS_RADIUS)
        --inst:SetPhysicsRadiusOverride(PHYSICS_RADIUS)

        inst.MiniMapEntity:SetIcon("sculpture_"..name..".tex")

        inst.AnimState:SetBank("sculpture_pieces")
        inst.AnimState:SetBuild("swap_sculpture_"..name)
        inst.AnimState:PlayAnimation("anim")

        inst:AddTag("irreplaceable")
        inst:AddTag("nonpotatable")
        inst:AddTag("heavy")
        inst:AddTag("sculpture_piece")

        --inst.scrapbook_specialinfo = "SUSPICIOUSMARBLE"

        --inst.entity:SetPristine()

        --if not TheWorld.ismastersim then
            --return inst
        --end

        --inst.scrapbook_scale = 0.85

        inst:AddComponent("heavyobstaclephysics")
        inst.components.heavyobstaclephysics:SetRadius(PHYSICS_RADIUS)
        inst.components.heavyobstaclephysics:MakeSmallObstacle()

        inst:AddComponent("inspectable")

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.cangoincontainer = false
		inst.components.inventoryitem.imagename = "sculpture_"..name
		inst.components.inventoryitem.atlasname = "minimap/sculpture_"..name..".xml"
        --inst.components.inventoryitem:SetSinks(true)

        inst:AddComponent("equippable")
        inst.components.equippable.equipslot = EQUIPSLOTS.BODY

        inst.components.equippable:SetOnEquip(onequip)
        inst.components.equippable:SetOnUnequip(onunequip)
		
		if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
			inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT - 1
		else
			inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT
		end
        inst:AddComponent("repairer")
        inst.components.repairer.repairmaterial = "sculpture"
		inst.components.repairer.workrepairvalue = TUNING.SCULPTURE_COMPLETE_WORK

		--inst:AddComponent("submersible")
		inst:AddComponent("symbolswapdata")
		inst.components.symbolswapdata:SetData("swap_sculpture_"..name, "swap_body")

        --inst:AddComponent("hauntable")
        --inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)

        return inst
    end

    return Prefab("sculpture_"..name, fn, assets, prefabs)
end


STRINGS.NAMES.SCULPTURE_ROOKNOSE = "Suspicious Marble"
STRINGS.NAMES.SCULPTURE_BISHOPHEAD = "Suspicious Marble"
STRINGS.NAMES.SCULPTURE_KNIGHTHEAD = "Suspicious Marble"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_BISHOPHEAD = "Is that a head?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_ROOKNOSE = "Where did this come from?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SCULPTURE_KNIGHTHEAD = "Where's the rest of it?"

--For searching: "sculpture_knighthead", "sculpture_bishophead", "sculpture_rooknose"
return makepiece("knighthead"),
    makepiece("bishophead"),
    makepiece("rooknose")
