-- Apply the serving weight before handcrafting adds or synchronizes its outputs.
require "ActionManager"
require "Entity/TimedActions/ISHandcraftAction"

local servingRecipes = { BucketCookItServeFull = true, BucketCookItServeSmall = true }
local filledBowls = { ["Base.SoupBowl"] = true, ["Base.StewBowl"] = true }

local function setServingWeights(recipeData, outputs)
    local meal = recipeData:getFirstInputItemWithFlag("InheritFood")
    local portions = {}
    for index = 0, outputs:size() - 1 do
        local output = outputs:get(index)
        if filledBowls[output:getFullType()] then
            portions[#portions + 1] = output
        end
    end
    if not meal or #portions == 0 then
        print("[BucketCookIt] Could not determine serving weight for the crafted batch.")
        return
    end

    local scripts = getScriptManager()
    local emptyBucketWeight = scripts:getItem("Base.Bucket"):getActualWeight()
    local emptyBowlWeight = scripts:getItem("Base.Bowl"):getActualWeight()
    local mealWeight = math.max(0, meal:getActualWeight() - emptyBucketWeight)
    local servingWeight = emptyBowlWeight + mealWeight / #portions

    for _, bowl in ipairs(portions) do
        -- InheritFood already split nutrition. Its copied extra items still
        -- contribute their full weight, even when a custom weight is set.
        if bowl:haveExtraItems() then bowl:getExtraItems():clear() end
        bowl:setActualWeight(servingWeight)
        bowl:setWeight(servingWeight)
        bowl:setCustomWeight(true)
    end
end

local vanillaPerformRecipe = ISHandcraftAction.performRecipe

function ISHandcraftAction:performRecipe()
    if not self.craftRecipe or not servingRecipes[self.craftRecipe:getName()] then
        return vanillaPerformRecipe(self)
    end
    if not self.logic or not self.logic:performCurrentRecipe() then return end

    local recipeData = self.logic:getRecipeData()
    local outputs = ArrayList.new()
    self.logic:getCreatedOutputItems(outputs)

    -- The B42.21 action normally runs OnCreate after addOrDropItem. For these
    -- two recipes, name and weigh the bowls first so capacity checks and the
    -- initial multiplayer item packets use the final bowl data.
    recipeData:luaCallOnCreate(self.character)
    setServingWeights(recipeData, outputs)
    for index = 0, outputs:size() - 1 do
        Actions.addOrDropItem(self.character, outputs:get(index))
    end
    recipeData:processDestroyAndUsedItems(self.character)
end
