
#> switch:custom_blocks/legendarium_block/destroy
#
# @executed	as @e[type=item_display,tag=...,predicate=!switch:check_vanilla_blocks] & at @s
#
# @within	switch:custom_blocks/_groups/minecraft_lime_concrete
#

# Replace the item with the custom one
function switch:custom_blocks/_drop/find {host:"minecraft:lime_concrete"}
execute as @e[type=item,tag=switch.drop,distance=..16] run function switch:custom_blocks/legendarium_block/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks switch.data 1
scoreboard players remove #total_vanilla_lime_concrete switch.data 1
scoreboard players remove #total_legendarium_block switch.data 1

# Kill the custom block entity
kill @s

