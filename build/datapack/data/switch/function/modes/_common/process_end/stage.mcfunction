
#> switch:modes/_common/process_end/stage
#
# @within	switch:engine/signals/tick with storage switch:main input
#
# @args		id (string)
#

$execute in switch:game run function switch:modes/$(id)/process_end

execute if score #process_end switch.data matches 2 if score #squads switch.competitive matches 1 run function switch:competitive/squads/winners/main
execute if score #process_end switch.data matches 2 unless score #squads switch.competitive matches 1 if score #end_winners switch.data matches 1 as @a[tag=switch.end_winner] run function switch:modes/_common/process_end/winner_title
execute if score #process_end switch.data matches 2 as @a[tag=switch.end_winner] at @s run function switch:cosmetics/victory
execute if score #process_end switch.data matches 2 run function switch:sounds/victory/main
execute if score #process_end switch.data matches 2..99 run effect give @a[tag=!detached,gamemode=!spectator] resistance 1 255 true

