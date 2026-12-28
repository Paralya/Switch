
#> switch:maps/survival/zonweeb_main/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/zonweeb_main/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"zonweeb_main",area:"6018 18 6082 82",camera:"6056 31"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6056 31

execute if score #preload switch.data matches 0 in switch:game run forceload add 6050 50
execute if score #preload switch.data matches 1 in switch:game run forceload add 6018 18
execute if score #preload switch.data matches 1 in switch:game run forceload add 6018 82
execute if score #preload switch.data matches 1 in switch:game run forceload add 6082 18
execute if score #preload switch.data matches 1 in switch:game run forceload add 6082 82

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/zonweeb_main/preload 3t

