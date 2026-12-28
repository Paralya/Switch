
#> switch:maps/survival/shoot_da_sheep/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/shoot_da_sheep/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"shoot_da_sheep",area:"10020 6020 10020 6020",camera:"10012 6003"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10012 6003

execute if score #preload switch.data matches 0 in switch:game run forceload add 10020 6020

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/shoot_da_sheep/preload 3t

