-- Tier 3 modules use processing units. Advanced processing units aren't needed until tier 4
for _, tech_name in pairs({
  "speed-module-3",
  "efficiency-module-3",
  "productivity-module-3",
  mods["quality"] and "quality-module-3" or nil,
}) do
  bobmods.lib.tech.remove_prerequisite(tech_name, "bob-advanced-processing-unit")
end

if mods["IndustrialRevolution"] then
  for _, recipe_name in pairs({
    "bob-module-case",
    "bob-module-circuit-board",
    "bob-module-contact",
    "bob-speed-processor",
    "bob-efficiency-processor",
    "bob-productivity-processor",
    "bob-pollution-clean-processor",
    "bob-pollution-create-processor",
  }) do
    bobmods.lib.tech.add_recipe_unlock("ir2-modules-1", recipe_name)
  end
  for _, recipe_name in pairs({
    "bob-module-processor-board",
  }) do
    bobmods.lib.tech.add_recipe_unlock("ir2-modules-2", recipe_name)
  end
  for _, recipe_name in pairs({
    "bob-module-processor-board-2",
    "bob-module-processor-board-3",
    "bob-speed-processor-2",
    "bob-productivity-processor-2",
    "bob-efficiency-processor-2",
  }) do
    bobmods.lib.tech.add_recipe_unlock("ir2-modules-3", recipe_name)
  end
end
