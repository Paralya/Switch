
#> switch:maps/survival/de_a_coudre_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/de_a_coudre_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"de_a_coudre_1",area:"4041 -5975 4041 -5975",camera:"4043 -5965"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4043 -5965

execute if score #preload switch.data matches 0 in switch:game run forceload add 4041 -5975

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/de_a_coudre_1/preload 3t

