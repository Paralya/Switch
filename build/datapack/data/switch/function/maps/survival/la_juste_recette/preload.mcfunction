
#> switch:maps/survival/la_juste_recette/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/la_juste_recette/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"la_juste_recette",area:"30 -7970 94 -7906",camera:"28 -7988"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 28 -7988

execute if score #preload switch.data matches 0 in switch:game run forceload add 62 -7938
execute if score #preload switch.data matches 1 in switch:game run forceload add 30 -7970
execute if score #preload switch.data matches 1 in switch:game run forceload add 30 -7906
execute if score #preload switch.data matches 1 in switch:game run forceload add 94 -7970
execute if score #preload switch.data matches 1 in switch:game run forceload add 94 -7906

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/la_juste_recette/preload 3t

