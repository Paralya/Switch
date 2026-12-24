
#> switch:competitive/results
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/ceremony/start
#			switch:competitive/ceremony/show_1/step_374
#			switch:competitive/ceremony/show_2/step_443
#			switch:competitive/ceremony/show_3/step_512
#

function switch:competitive/gather
scoreboard players set #hidden switch.competitive 0
function switch:competitive/details/measure
function switch:competitive/board/build
function switch:competitive/details/start

execute as @a[tag=!detached,scores={switch.competitive.place=1}] in switch:game run function switch:competitive/podium_1
execute as @a[tag=!detached,scores={switch.competitive.place=2}] in switch:game run function switch:competitive/podium_2
execute as @a[tag=!detached,scores={switch.competitive.place=3}] in switch:game run function switch:competitive/podium_3
title @a[tag=!detached] times 10 100 20
execute as @a[tag=!detached] run function switch:competitive/final_title
execute as @a[tag=!detached] at @s run playsound minecraft:ui.toast.challenge_complete ambient @s
execute in switch:game positioned 0 106 -2030 run particle minecraft:totem_of_undying ~ ~ ~ 4 2 2 0.4 300 force

