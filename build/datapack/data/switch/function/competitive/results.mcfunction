
#> switch:competitive/results
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/ceremony/start
#			switch:competitive/ceremony/show_1/step_374
#			switch:competitive/ceremony/show_2/step_443
#			switch:competitive/ceremony/show_3/step_512
#

execute as @a[tag=!detached] run function switch:competitive/arrive
scoreboard players set #hidden switch.competitive 0
function switch:competitive/board/build

execute as @a[tag=!detached,scores={switch.competitive.place=1}] in switch:competitive run function switch:competitive/podium_1
execute as @a[tag=!detached,scores={switch.competitive.place=2}] in switch:competitive run function switch:competitive/podium_2
execute as @a[tag=!detached,scores={switch.competitive.place=3}] in switch:competitive run function switch:competitive/podium_3
title @a[tag=!detached] times 10 100 20
execute as @a[tag=!detached] run function switch:competitive/final_title
execute as @a[tag=!detached] at @s run playsound minecraft:ui.toast.challenge_complete ambient @s
execute in switch:competitive positioned 0 106 -30 run particle minecraft:totem_of_undying ~ ~ ~ 4 2 2 0.4 300 force

