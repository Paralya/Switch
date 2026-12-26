
#> switch:modes/infected/secrets/ancienne_egypte/item_tick
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/ancienne_egypte/_tick [ at @s ]
#

execute if entity @s[tag=switch.infected.stick] run function switch:modes/infected/secrets/item_set_owner {item:"stick"}
execute if entity @s[tag=switch.infected.redstone] run function switch:modes/infected/secrets/item_set_owner {item:"redstone"}

# Add switch.checked tag
tag @s add switch.checked

