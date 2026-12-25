
#> switch:calls/smithed_crafter/apply_recipe
#
# @within	switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_helmet"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_chestplate"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_leggings"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_boots"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_sword"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_pickaxe"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_axe"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_shovel"}
#			switch:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot switch:i/emerald_hoe"}
#
# @args		command (string)
#

# Set the consume_tools flag
data modify storage smithed.crafter:input flags set value ["consume_tools"]

# Perform the loot command
$return run $(command)

