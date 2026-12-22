-- The inventory menu opens normal handcrafting. The game still checks the
-- ingredients and runs the same recipe on the server in multiplayer.
require "Entity/ISEntityUI"
require "ISUI/ISInventoryPane"

local bucketMeals = { ["Base.BucketOfSoup"] = true, ["Base.BucketOfStew"] = true }
local servingRecipes = { "BucketCookItServeFull", "BucketCookItServeSmall" }

local function addServingOptions(playerIndex, context, items)
    local selected = ISInventoryPane.getActualItems(items)
    if #selected ~= 1 then return end

    local meal = selected[1]
    if not bucketMeals[meal:getFullType()] or not meal:isCooked() then return end

    local player = getSpecificPlayer(playerIndex)
    for _, recipeName in ipairs(servingRecipes) do
        local recipe = getScriptManager():getCraftRecipe(recipeName)
        if recipe then
            context:addOption(Translator.getRecipeName(recipeName), player,
                ISEntityUI.OpenHandcraftWindow, nil, "*", false, recipe)
        end
    end
end

Events.OnFillInventoryObjectContextMenu.Add(addServingOptions)
