
#> switch:modes/infected/secrets/old_japan_apocalypse/item_tick
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/old_japan_apocalypse/_tick [ at @s ]
#

execute if entity @s[tag=switch.infected.pickaxe] run function switch:modes/infected/secrets/item_set_owner {item:"diamond_pickaxe"}
execute if entity @s[tag=switch.infected.nether_star] run function switch:modes/infected/secrets/item_set_owner {item:"nether_star"}
execute if entity @s[tag=switch.infected.glass] run function switch:modes/infected/secrets/item_set_owner {item:"glass"}

# Add switch.checked tag
tag @s add switch.checked

