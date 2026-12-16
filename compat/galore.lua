if not mods["space_age_galore"] then return end

local function add_categories(recipe_name, categories)
    local recipe = data.raw.recipe[recipe_name]
    if not recipe then return end
    recipe.categories = recipe.categories or {"crafting"}
    for _, category in ipairs(categories) do
        local found = false
        for _, existing in ipairs(recipe.categories) do
            if existing == category then found = true; break end
        end
        if not found then table.insert(recipe.categories, category) end
    end
end

local exclusions = {
    ["vgal-big-mining-drill-calcite-metallurgic-science-pack"] = true,
    ["vgal-ammonia-agricultural-science-pack"] = true,
    ["vgal-sulfur-petroleum-gas-agricultural-science-pack"] = true,
    ["vgal-electronic-circuit-agricultural-science-pack"] = true,
}

for _, recipe in pairs(data.raw.recipe) do
    if recipe.name:find("^vgal-.*%-science%-pack$") and not exclusions[recipe.name] then
        add_categories(recipe.name, {"quantum-assembling"})
    end
end

add_categories("vgal-ammonia-thruster-oxidizer", {"hydraulics"})
add_categories("vgal-ammonia-water-crude-oil", {"petrochemistry"})
add_categories("vgal-bulk-inserter-chemical-science-pack", {"quantum-assembling", "crafting-with-fluid"})
add_categories("vgal-calcite-stone-holmium-solution", {"hydraulics"})
add_categories("vgal-calcite-sulfuric-acid-ammonia", {"hydraulics"})
add_categories("vgal-carbon-lubricant", {"hydraulics", "chemistry"})
add_categories("vgal-carbon-sulfur-lubricant", {"hydraulics", "chemistry"})
add_categories("vgal-coal-uranium-235-nuclear-fuel", {"advanced-centrifuging"})
add_categories("vgal-crude-oil-thruster-fuel", {"hydraulics"})
add_categories("vgal-explosives-grenade", {"ammunition", "crafting"})
add_categories("vgal-holmium-plate-railgun-ammo", {"ammunition", "crafting-with-fluid"})
add_categories("vgal-ice-solid-fuel-ammonia", {"hydraulics"})
add_categories("vgal-jelly-sulfur-lubricant", {"hydraulics"})
add_categories("vgal-low-density-structure-uranium-fuel-cell", {"advanced-centrifuging", "crafting-with-fluid"})
add_categories("vgal-pentapod-egg-bioflux-stone", {"biochemistry", "organic"})
add_categories("vgal-pentapod-egg-construction-robot", {"organic", "electromechanics"})
add_categories("vgal-pentapod-egg-logistic-robot", {"organic", "electromechanics"})
add_categories("vgal-petroleum-gas-coal-heavy-oil", {"petrochemistry"})
add_categories("vgal-petroleum-gas-rocket-fuel", {"petrochemistry", "organic"})
add_categories("vgal-plastic-bar-lubricant", {"hydraulics", "chemistry"})
add_categories("vgal-plastic-bar-railgun-ammo", {"ammunition"})
add_categories("vgal-processing-unit-centrifuge", {"advanced-centrifuging", "crafting"})
add_categories("vgal-processing-unit-nuclear-reactor", {"advanced-centrifuging", "crafting"})
add_categories("vgal-scrap-sulfuric-acid-holmium-solution", {"hydraulics"})
add_categories("vgal-solid-fuel-carbon", {"petrochemistry", "chemistry", "cryogenics"})
add_categories("vgal-solid-fuel-sulfuric-acid-carbon", {"petrochemistry", "chemistry", "cryogenics"})
add_categories("vgal-steam-advanced-oil-processing", {"petrochemistry"})
add_categories("vgal-steam-crude-oil-sulfur", {"petrochemistry"})
add_categories("vgal-steam-heavy-oil-light-oil", {"petrochemistry"})
add_categories("vgal-steam-light-oil-petroleum-gas", {"petrochemistry"})
add_categories("vgal-steel-plate-uranium-fuel-cell", {"advanced-centrifuging", "crafting-with-fluid"})
add_categories("vgal-sulfuric-acid-sulfur", {"hydraulics", "chemistry", "cryogenics"})
add_categories("vgal-superconductor-railgun-ammo", {"ammunition"})
add_categories("vgal-thruster-oxidizer-thruster-fuel-steam", {"hydraulics"})
add_categories("vgal-tungsten-plate-cannon-shell", {"ammunition", "crafting"})
add_categories("vgal-tungsten-plate-explosive-cannon-shell", {"ammunition", "crafting"})
add_categories("vgal-tungsten-plate-piercing-rounds-magazine", {"ammunition", "crafting"})
add_categories("vgal-tungsten-plate-piercing-shotgun-shell", {"ammunition", "crafting"})
add_categories("vgal-uranium-238-low-density-structure", {"advanced-centrifuging", "crafting"})
add_categories("vgal-water-coal-ammonia", {"hydraulics"})
add_categories("vgal-wood-carbon", {"woodworking", "organic"})
add_categories("vgal-wood-electronic-circuit", {"woodworking"})
add_categories("vgal-wood-heavy-oil-electronic-circuit", {"woodworking"})

local function move_recipe_unlock(recipe_name, from, to)
    local source = data.raw.technology[from]
    local target = data.raw.technology[to]
    if not data.raw.recipe[recipe_name] or not target then return end

    if source and source.effects then
        for i = #source.effects, 1, -1 do
            local effect = source.effects[i]
            if effect.type == "unlock-recipe" and effect.recipe == recipe_name then
                table.remove(source.effects, i)
            end
        end
    end

    target.effects = target.effects or {}
    for _, effect in ipairs(target.effects) do
        if effect.type == "unlock-recipe" and effect.recipe == recipe_name then return end
    end
    table.insert(target.effects, {type = "unlock-recipe", recipe = recipe_name})
end

move_recipe_unlock("vgal-wood-electronic-circuit", "electronics", "aop-woodworking")
move_recipe_unlock("vgal-wood-heavy-oil-electronic-circuit", "advanced-oil-processing", "aop-woodworking")
move_recipe_unlock("vgal-steam-crude-oil-sulfur", "advanced-oil-processing", "aop-petrochemistry")
move_recipe_unlock("vgal-steam-advanced-oil-processing", "advanced-oil-processing", "aop-petrochemistry")
move_recipe_unlock("vgal-steam-heavy-oil-light-oil", "advanced-oil-processing", "aop-petrochemistry")
move_recipe_unlock("vgal-steam-light-oil-petroleum-gas", "advanced-oil-processing", "aop-petrochemistry")
move_recipe_unlock("vgal-coal-uranium-235-nuclear-fuel", "kovarex-enrichment-process", "aop-atomic-enricher")

local hydraulics_tech = mods["maraxsis"] and data.raw.technology["maraxsis-hydro-plant"]
    and "maraxsis-hydro-plant" or "aop-hydraulics"
move_recipe_unlock("vgal-crude-oil-thruster-fuel", "cryogenic-plant", hydraulics_tech)
move_recipe_unlock("vgal-ammonia-thruster-oxidizer", "cryogenic-plant", hydraulics_tech)
