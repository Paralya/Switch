
#> switch:modes/race/give_items
#
# @within	switch:modes/race/start 1s [ scheduled ]
#

# Place the players on the start line again, and the checkpoints with #is_race, which another mode on this map must not see
scoreboard players set #is_race switch.data 1
function switch:maps/load_gamemode
scoreboard players set #is_race switch.data 0

# Summon vehicles or give items depending on the map type
scoreboard players set #lock_model shopping_kart.data 1
execute if score #map_type switch.data matches 0 as @a[tag=!detached,tag=!switch.watcher] at @s run function switch:modes/race/summon_kart
execute if score #map_type switch.data matches 0 run tag @e[tag=shopping_kart.kart] add switch.vehicle
execute if score #map_type switch.data matches 1 as @a[tag=!detached,tag=!switch.watcher] at @s run function switch:modes/race/summon_boat
execute if score #map_type switch.data matches 1 as @a[tag=!detached,tag=!switch.watcher] at @s run tp @n[tag=switch.vehicle] ~ ~ ~ ~ ~


# Set up hotbar inventory
execute as @a[tag=!detached,tag=!switch.watcher] at @s run function switch:modes/race/advancements/inventory_changed_confirm

