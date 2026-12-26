
#> switch:modes/infected/secrets/area_51/item_tick
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/area_51/_tick [ at @s ]
#

execute if entity @s[tag=switch.infected.stick] run function switch:modes/infected/secrets/item_set_owner {item:"stick"}
execute if entity @s[tag=switch.infected.redstone] run function switch:modes/infected/secrets/item_set_owner {item:"redstone"}
execute if entity @s[tag=switch.infected.bottle] run function switch:modes/infected/secrets/item_set_owner {item:"glass_bottle"}

# Add switch.checked tag
tag @s add switch.checked

