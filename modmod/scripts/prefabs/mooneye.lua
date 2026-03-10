local assets =
{
    Asset("ANIM", "anim/mooneyes.zip"),
}

local prefabs =
{
    --"globalmapicon",
}

local function NoRepeatSparkle(inst, colour)
    if not inst.AnimState:IsCurrentAnimation(colour.."gem_sparkle") then
        inst.AnimState:PlayAnimation(colour.."gem_sparkle")
        inst.AnimState:PushAnimation(colour.."gem_idle", false)
    end
end

local function Sparkle(inst, colour)
    if not inst.AnimState:IsCurrentAnimation(colour.."gem_sparkle") then
        inst.AnimState:PlayAnimation(colour.."gem_sparkle")
        inst.AnimState:PushAnimation(colour.."gem_idle", false)
    end
    inst:DoTaskInTime(4 + math.random(), Sparkle, colour)
end

local function topocket(inst)
    if inst.icon ~= nil then
        inst.icon:Remove()
        inst.icon = nil
    end
end

local function OnRemoveEntity(inst)
    if inst.colour then
        local gem_prefab =
            inst.colour == "red" and "redgem" or
            inst.colour == "blue" and "bluegem" or
            inst.colour == "purple" and "purplegem" or
            inst.colour == "green" and "greengem" or
            inst.colour == "yellow" and "yellowgem" or
            inst.colour == "orange" and "orangegem" or
            nil

        if gem_prefab then
            local gem = SpawnPrefab(gem_prefab)
            if gem then
                gem.Transform:SetPosition(inst.Transform:GetWorldPosition())
            end
        end
    end
end

local function toground(inst)
	--inst:DoTaskInTime(0, NoRepeatSparkle, inst.colour)
	--inst:DoTaskInTime(0.3, NoRepeatSparkle, inst.colour)
	--inst:DoTaskInTime(0.4, NoRepeatSparkle, inst.colour)
	--inst:DoTaskInTime(0.5, NoRepeatSparkle, inst.colour)
end

local function init(inst)
    if not inst.components.inventoryitem:IsHeld() then
        toground(inst)
    end
end

local function buildeye(colour)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        inst.entity:AddMiniMapEntity()
        --inst.entity:AddNetwork()
		inst.colour = colour
        inst.MiniMapEntity:SetIcon(colour.."mooneye_minimap.tex")
        --inst.MiniMapEntity:SetCanUseCache(false)
        --inst.MiniMapEntity:SetDrawOverFogOfWar(true)

        MakeInventoryPhysics(inst)

        inst.AnimState:SetBank("mooneyes")
        inst.AnimState:SetBuild("mooneyes")
        inst.AnimState:PlayAnimation(colour.."gem_idle")
        inst.scrapbook_anim = colour.."gem_idle"
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
		if IsDLCEnabled(CAPY_DLC) or IsDLCEnabled(PORKLAND_DLC) then
			MakeInventoryFloatable(inst, colour.."gem_idle", colour.."gem_idle")
		end

        inst:AddTag("donotautopick")

        --inst.scrapbook_specialinfo = "MOONEYE"
        
        --inst.entity:SetPristine()

        --if not TheWorld.ismastersim then
            --return inst
        --end

        inst:AddComponent("tradable")

        inst:AddComponent("inspectable")

        inst:AddComponent("inventoryitem")
		inst.components.inventoryitem.imagename = colour.."mooneye"
		inst.components.inventoryitem.atlasname = "images/inventoryimages/"..colour.."mooneye.xml"

        --MakeHauntableLaunch(inst)

        inst.icon = nil
        inst:ListenForEvent("onputininventory", topocket)
        inst:ListenForEvent("ondropped", toground)
        inst:DoTaskInTime(0, init)

        inst.OnRemoveEntity = OnRemoveEntity

        inst:DoTaskInTime(0, Sparkle, colour)

        return inst
    end

    return Prefab(colour.."mooneye", fn, assets, prefabs)
end

STRINGS.NAMES.BLUEMOONEYE = "Blue Moonlens"
STRINGS.NAMES.GREENMOONEYE = "Green Moonlens"
STRINGS.NAMES.REDMOONEYE = "Red Moonlens"
STRINGS.NAMES.PURPLEMOONEYE = "Purple Moonlens"
STRINGS.NAMES.ORANGEMOONEYE = "Orange Moonlens"
STRINGS.NAMES.YELLOWMOONEYE = "Yellow Moonlens"

STRINGS.CHARACTERS.GENERIC.DESCRIBE.BLUEMOONEYE = "It's always smart to keep an eye out."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GREENMOONEYE = "That'll keep a watchful eye on the place."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ORANGEMOONEYE = "No one could get lost with that thing looking out for them."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PURPLEMOONEYE = "Makes a good marker, but I wish it'd stop looking at me."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.REDMOONEYE = "It can see and be seen for miles!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.YELLOWMOONEYE = "That ought to show everyone the way."

--DeconstructRecipe("shieldofterror",	{Ingredient("gears", 2), Ingredient("nightmarefuel", 3)})

require("recipe")
DeconstructRecipe("purplemooneye",					{Ingredient("moonrockcrater", 1), Ingredient("purplegem", 1)})
DeconstructRecipe("bluemooneye",					{Ingredient("moonrockcrater", 1), Ingredient("bluegem",   1)})
DeconstructRecipe("redmooneye",						{Ingredient("moonrockcrater", 1), Ingredient("redgem",    1)})
DeconstructRecipe("orangemooneye",					{Ingredient("moonrockcrater", 1), Ingredient("orangegem", 1)})
DeconstructRecipe("yellowmooneye",					{Ingredient("moonrockcrater", 1), Ingredient("yellowgem", 1)})
DeconstructRecipe("greenmooneye",					{Ingredient("moonrockcrater", 1), Ingredient("greengem",  1)})

return buildeye("purple"),
    buildeye("blue"),
    buildeye("red"),
    buildeye("orange"),
    buildeye("yellow"),
    buildeye("green")
