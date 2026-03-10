local function MakeCrockPotFood(name, anim, atlas, tex, health, hunger, sanity, foodtype, perish_time, max_stack, on_eaten_fn)
    local assets = {
        Asset("ANIM", "anim/" .. anim .. ".zip"),
        Asset("ATLAS", "images/inventoryimages/" .. atlas .. ".xml"),
        Asset("IMAGE", "images/inventoryimages/" .. tex .. ".tex"),
    }
    
    local prefabs = { "spoiled_food" }
    
    local function fn()
        local inst = CreateEntity()
        
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        
        MakeInventoryPhysics(inst)
        
        inst.AnimState:SetBank(anim)
        inst.AnimState:SetBuild(anim)
        inst.AnimState:PlayAnimation("idle")
        
        inst:AddTag("preparedfood")
        
		if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then 
			MakeInventoryFloatable(inst)
		end
        
        inst:AddComponent("edible")
        inst.components.edible.healthvalue = health
        inst.components.edible.hungervalue = hunger
        inst.components.edible.sanityvalue = sanity
        inst.components.edible.foodtype = foodtype
        inst.components.edible.foodstate = "PREPARED"
        
        if on_eaten_fn then
            inst.components.edible:SetOnEatenFn(on_eaten_fn)
        end
        
        inst:AddComponent("inspectable")
        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.atlasname = "images/inventoryimages/" .. atlas .. ".xml"
        
        inst:AddComponent("perishable")
        inst.components.perishable:SetPerishTime(perish_time)
        inst.components.perishable:StartPerishing()
        inst.components.perishable.onperishreplacement = "spoiled_food"
        
        inst:AddComponent("stackable")
        inst.components.stackable.maxsize = max_stack
        
        return inst
    end
    
    --STRINGS.NAMES[string.upper(name)] = name:gsub("%l", string.upper, 1)
    --STRINGS.CHARACTERS.GENERIC.DESCRIBE[string.upper(name)] = "A delicious meal!"
    
    return Prefab("common/inventory/" .. name, fn, assets, prefabs)
end

-- Example usage for Bunny Stew
local function PepperPopperOnEaten(inst, eater)
    if eater and eater.components.temperature then
        for i = 1, 15 do
            eater:DoTaskInTime(i, function()
                if eater.components.temperature then
					if IsDLCEnabled(REIGN_OF_GIANTS) or IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
						eater.components.temperature:DoDelta(1) -- Increases by 1°C per second
					else
						local new_temp = eater.components.temperature:GetCurrent() + 1
						eater.components.temperature:SetTemperature(new_temp)
					end
				end
            end)
        end
    end
end

STRINGS.NAMES.MASHEDPOTATOES = "Creamy Potato Purée"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MASHEDPOTATOES = "I've heard cooking is basically chemistry. I should try it."

STRINGS.NAMES.POTATOTORNADO = "Fancy Spiralled Tubers"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POTATOTORNADO = "Potato, scientifically infused with the power of a tornado!"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.SALSA = "So... hot...!"
STRINGS.NAMES.SALSA = "Salsa Fresca"

STRINGS.NAMES.PEPPERPOPPER = "Stuffed Pepper Poppers"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PEPPERPOPPER =  "What a mouthful!"


return MakeCrockPotFood(
    "mashedpotatoes", -- name
    "mashedpotatoes", -- anim
    "mashedpotatoes", -- atlas
    "mashedpotatoes", -- tex
    20, -- health
    37.5, -- hunger
    33, -- sanity
    "VEGGIE", -- foodtype
    15 * 480, -- perish_time
    40, -- max_stack
    nil -- on_eaten_fn
),
MakeCrockPotFood(
    "potatotornado", -- name
    "potatotornado", -- anim
    "potatotornado", -- atlas
    "potatotornado", -- tex
    3, -- health
    37.5, -- hunger
    15, -- sanity
    "VEGGIE", -- foodtype
    10 * 480, -- perish_time
    40, -- max_stack
    nil -- on_eaten_fn
),MakeCrockPotFood(
    "salsa", -- name
    "salsa", -- anim
    "salsa", -- atlas
    "salsa", -- tex
    3, -- health
    25, -- hunger
    33, -- sanity
    "VEGGIE", -- foodtype
    15 * 480, -- perish_time
    40, -- max_stack
    nil -- on_eaten_fn
),MakeCrockPotFood(
    "pepperpopper", -- name
    "pepperpopper", -- anim
    "pepperpopper", -- atlas
    "pepperpopper", -- tex
    30, -- health
    25, -- hunger
    -5, -- sanity
    "VEGGIE", -- foodtype
    15 * 480, -- perish_time
    40, -- max_stack
    PepperPopperOnEaten -- on_eaten_fn
)
