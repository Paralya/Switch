
#> switch:maps/survival/trackmania_stadium_1/main
#
# @within	switch:maps/load_survival
#

summon marker 0 0 0 {Tags:["switch.selected_map"]}
execute as @e[type=marker,tag=switch.selected_map] run data modify entity @s Pos set value [-3650.5d, 159.5d, -5901.5d]

execute as @e[type=marker,tag=switch.selected_map] at @s in switch:game run tp @s ~ ~ ~
scoreboard players set #count switch.data 0
execute as @a[tag=!detached,tag=!switch.watcher,sort=random] run function switch:maps/survival/trackmania_stadium_1/teleport_players

execute if score #is_race switch.data matches 1 in switch:game run function switch:maps/survival/trackmania_stadium_1/if_race

