
#> switch:maps/survival/stardust_spawn/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/stardust_spawn/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"stardust_spawn",area:"-9972 -9972 -9908 -9908",camera:"-9960 -9974"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9960 -9974

execute if score #preload switch.data matches 0 in switch:game run forceload add -9940 -9940
execute if score #preload switch.data matches 1 in switch:game run forceload add -9972 -9972
execute if score #preload switch.data matches 1 in switch:game run forceload add -9972 -9908
execute if score #preload switch.data matches 1 in switch:game run forceload add -9908 -9972
execute if score #preload switch.data matches 1 in switch:game run forceload add -9908 -9908

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/stardust_spawn/preload 3t

