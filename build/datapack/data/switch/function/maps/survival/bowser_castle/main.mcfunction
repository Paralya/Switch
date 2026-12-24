
#> switch:maps/survival/bowser_castle/main
#
# @within	switch:maps/load_survival
#

summon marker 0 0 0 {Tags:["switch.selected_map"]}
execute as @e[type=marker,tag=switch.selected_map] run data modify entity @s Pos set value [-5926.5d, 132.5d, -1870.5d]

execute as @e[type=marker,tag=switch.selected_map] at @s in switch:game run tp @s ~ ~ ~
scoreboard players set #count switch.data 0
execute as @a[tag=!detached,tag=!switch.watcher,sort=random] run function switch:maps/survival/bowser_castle/teleport_players

execute if score #is_race switch.data matches 1 in switch:game run function switch:maps/survival/bowser_castle/if_race

