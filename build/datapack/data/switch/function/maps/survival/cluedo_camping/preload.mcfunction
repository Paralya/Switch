
#> switch:maps/survival/cluedo_camping/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/cluedo_camping/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"cluedo_camping",area:"-3976 -7985 -3912 -7921",camera:"-3984 -7984"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -3984 -7984

execute if score #preload switch.data matches 0 in switch:game run forceload add -3944 -7953
execute if score #preload switch.data matches 1 in switch:game run forceload add -3976 -7985
execute if score #preload switch.data matches 1 in switch:game run forceload add -3976 -7921
execute if score #preload switch.data matches 1 in switch:game run forceload add -3912 -7985
execute if score #preload switch.data matches 1 in switch:game run forceload add -3912 -7921

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/cluedo_camping/preload 3t

