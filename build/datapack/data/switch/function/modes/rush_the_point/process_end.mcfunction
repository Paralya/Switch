
#> switch:modes/rush_the_point/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/rush_the_point/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached,sort=random] run gamemode spectator @s
execute if score #process_end switch.data matches 1 run function switch:modes/_common/recap/show
function switch:modes/rush_the_point/translations/process_end
execute if score #process_end switch.data matches 1 if score #red_points switch.data > #blue_points switch.data as @a[tag=!detached,team=switch.rush_the_point.red] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 if score #red_points switch.data < #blue_points switch.data as @a[tag=!detached,team=switch.rush_the_point.blue] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 unless score #test_mode switch.data matches 1 if score #red_points switch.data matches 7500.. run advancement grant @a[tag=!detached,team=switch.rush_the_point.red] only switch:visible/55
execute if score #process_end switch.data matches 1 unless score #test_mode switch.data matches 1 if score #blue_points switch.data matches 7500.. run advancement grant @a[tag=!detached,team=switch.rush_the_point.blue] only switch:visible/55
execute if score #process_end switch.data matches 1 as @a[tag=!detached] at @s run playsound item.totem.use ambient @s
execute if score #process_end switch.data matches 1 run tag @a remove switch.to_tp
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

