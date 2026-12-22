-- Scale stock bucket recipes for both vanilla and Project Cook. This runs on
-- each side at boot before players can open either cooking interface.
local bucketToPotRatio = 10 / 1.5
local bucketRecipes = {
    SoupBucket = "Soup",
    SoupBucket2 = "Soup",
    StewBucket = "Stew",
    StewBucket2 = "Stew",
}

local stockBucketResults = { ["Base.BucketOfSoup"] = true, ["Base.BucketOfStew"] = true }
local updatedRecipes = {}

local function scaleBucket(recipe, potRecipe, scripts)
    local recipeItems = recipe:getItemsList()
    local ingredients = recipe:getPossibleItems()
    local replacements = {}

    for index = 0, ingredients:size() - 1 do
        local ingredient = ingredients:get(index)
        local scriptItem = scripts:getItem(ingredient:getFullType())
        local use = ingredient:getUse()

        -- Meat and vegetables keep normal per-addition amounts. Players can
        -- add pot-sized portions repeatedly, including small pieces. A spice
        -- can only be added once, so its single addition is scaled instead.
        if scriptItem and scriptItem:isSpice() and use and use > 0 then
            -- New ItemRecipe entries default to no cooking requirement. Keep
            -- any cooked-only seasoning supplied by another mod intact. In
            -- B42.21 needToBeCooked returns true when the state is accepted.
            local sample = instanceItem(scriptItem)
            if sample and not sample:isCooked() and recipe:needToBeCooked(sample) then
                local scaledUse = math.floor(use * bucketToPotRatio + 0.5)
                replacements[ingredient:getName()] =
                    ItemRecipe.new(ingredient:getName(), ingredient:getModule(), scaledUse)
            end
        end
    end

    -- Use the cooking pot's current limit, including compatible load-order
    -- changes, and keep any higher limit already set on the bucket.
    local scaledLimit = math.max(recipe:getMaxItems(), math.floor(potRecipe:getMaxItems() * bucketToPotRatio + 0.5))
    -- The stock loader overlays only the keys present in this block. The
    -- existing base item, result, ingredient map and water rule stay in use.
    recipe:Load(recipe:getOriginalname(), "evolvedrecipe BucketCookIt { MaxItems = " .. scaledLimit .. ", }")
    for name, replacement in pairs(replacements) do
        recipeItems:put(name, replacement)
    end
end

local function configureBatchSize()
    local scripts = getScriptManager()
    for bucketName, potName in pairs(bucketRecipes) do
        local recipe = scripts:getEvolvedRecipe(bucketName)
        local potRecipe = scripts:getEvolvedRecipe(potName)
        if recipe and potRecipe and stockBucketResults[recipe:getFullResultItem()] and not updatedRecipes[recipe] then
            local success, message = pcall(scaleBucket, recipe, potRecipe, scripts)
            if success then
                updatedRecipes[recipe] = true
            else
                print("[BucketCookIt] Could not scale " .. bucketName .. ": " .. tostring(message))
            end
        end
    end
end

Events.OnGameBoot.Add(configureBatchSize)
