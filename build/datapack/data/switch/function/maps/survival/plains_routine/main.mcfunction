
#> switch:maps/survival/plains_routine/main
#
# @within	switch:maps/load_survival
#

summon marker 0 0 0 {Tags:["switch.selected_map"]}
execute as @e[type=marker,tag=switch.selected_map] run data modify entity @s Pos set value [6707.5d, 119.5d, -5496.5d]

execute as @e[type=marker,tag=switch.selected_map] at @s in switch:game run tp @s ~ ~ ~
scoreboard players set #count switch.data 0
execute as @a[tag=!detached,tag=!switch.watcher,sort=random] run function switch:maps/survival/plains_routine/teleport_players

execute if score #is_race switch.data matches 1 in switch:game run function switch:maps/survival/plains_routine/if_race

