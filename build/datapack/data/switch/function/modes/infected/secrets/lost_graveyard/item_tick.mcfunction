
#> switch:modes/infected/secrets/lost_graveyard/item_tick
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/lost_graveyard/_tick [ at @s ]
#

execute if entity @s[tag=switch.infected.shovel] run function switch:modes/infected/secrets/item_set_owner {item:"stone_shovel"}
execute if entity @s[tag=switch.infected.iron_ingot] run function switch:modes/infected/secrets/item_set_owner {item:"iron_ingot"}

# Add switch.checked tag
tag @s add switch.checked

