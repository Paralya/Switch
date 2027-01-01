
#> switch:modes/sheepwars/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/sheepwars/tick
#

# Mise en spectateur
scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data matches 1 run execute as @e[type=!player,type=!marker,tag=!detached,tag=!global.ignore.kill] run function switch:utils/safe_kill
execute if score #process_end switch.data matches 1 run function switch:maps/regenerate_map
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

