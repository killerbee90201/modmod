local GroupTargeter = Class(function(self, inst)
    self.inst = inst
    self.targets = {}
    self.total_weight = 1
    self.weight_change = 0.1
    self.num_targets = 0

    self.min_chance = 0
    self.max_chance = 0.7
    self.chance_delta = 0.1
    self.current_chance = 0

    self._ontargetremoved = function(target)
        self:RemoveTarget(target)
    end
end)

function GroupTargeter:OnRemoveFromEntity()
    for k, v in pairs(self.targets) do
        self:StopTracking(k)
    end
end

function GroupTargeter:StartTracking(target)
    self.inst:ListenForEvent("onremove", self._ontargetremoved, target)
end

function GroupTargeter:StopTracking(target)
    self.inst:RemoveEventCallback("onremove", self._ontargetremoved, target)
end

function GroupTargeter:GetTotalWeight() --For debug. This should only ever return 1.
    local totalWeight = 0
    for k, v in pairs(self.targets) do
        totalWeight = totalWeight + v
    end
end

function GroupTargeter:OnPickTarget(target)

    if self.num_targets <= 1 then
        return
    end

    for k, v in pairs(self.targets) do
        if k == target then
            self.targets[k] = v - self.weight_change
        else
            self.targets[k] = v + (self.weight_change / (self.num_targets - 1))
        end
    end
end

function GroupTargeter:AddTarget(target)
    if self.targets[target] ~= nil then
        return
    end

    self:StartTracking(target)

    if self.num_targets <= 0 then
        self.num_targets = 1
        self.targets[target] = 1
    else
        self.num_targets = self.num_targets + 1
        local loss = (self.num_targets - 1) / self.num_targets
        local weighting = 0
        for k, v in pairs(self.targets) do
            self.targets[k] = v * loss
            weighting = weighting + v - self.targets[k]
        end
        self.targets[target] = weighting
    end
end

function GroupTargeter:RemoveTarget(target)
    if self.targets[target] == nil then
        return
    end

    self:StopTracking(target)

    if self.num_targets <= 1 then
        self.num_targets = 0
        for k, v in pairs(self.targets) do
            self.targets[k] = nil
        end
    else
        self.num_targets = self.num_targets - 1
        local targetThreat = self.targets[target]
        self.targets[target] = nil
        for k, v in pairs(self.targets) do
            self.targets[k] = v + (targetThreat / self.num_targets)
        end
    end
end

function GroupTargeter:GetTargets()
    return self.targets
end

function GroupTargeter:IsTargeting(target)
    return target ~= nil and self.targets[target] ~= nil
end

function GroupTargeter:TryGetNewTarget()
    if math.random() < self.current_chance then
        self.current_chance = self.min_chance
        local target = self:SelectTarget()
        self:OnPickTarget(target)
        return target
    else
        self.current_chance = math.clamp(self.current_chance + self.chance_delta, self.min_chance, self.max_chance)
        return nil
    end
end

function GroupTargeter:SelectTarget()
    local selection_weight = math.random()

    local selected_target = nil
    local weight = 0

    for target, target_weight in pairs(self.targets) do
        if selection_weight <= weight + target_weight and
            selection_weight > weight then
            return target
        else
            weight = weight + target_weight
        end
    end
end

return GroupTargeter
