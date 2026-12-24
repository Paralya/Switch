
#> switch:modes/thunder_spear/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/thunder_spear/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 run tag @a remove switch.winner
execute if score #process_end switch.data matches 1 run scoreboard players set #max switch.data 0
execute if score #process_end switch.data matches 1 run scoreboard players operation #max switch.data > @a[tag=!detached] switch.temp.kills
execute if score #process_end switch.data matches 1 as @a[tag=!detached] if score #max switch.data = @s switch.temp.kills run tag @s add switch.winner
execute if score #process_end switch.data matches 1 as @a[tag=!detached,tag=switch.winner] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 store result score #remaining_players switch.data if entity @a[tag=!detached,tag=switch.winner]
execute unless score #squads switch.competitive matches 1 run function switch:modes/thunder_spear/translations/process_end
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:utils/classic_death
execute if score #process_end switch.data matches 1 run tag @a remove switch.winner
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

execute if score #process_end switch.data matches 200 run function switch:engine/restart

