
#> switch:maps/survival/floating_island/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/floating_island/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"floating_island",area:"-7994 6 -7930 70",camera:"-7950 65"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7950 65

execute if score #preload switch.data matches 0 in switch:game run forceload add -7962 38
execute if score #preload switch.data matches 1 in switch:game run forceload add -7994 6
execute if score #preload switch.data matches 1 in switch:game run forceload add -7994 70
execute if score #preload switch.data matches 1 in switch:game run forceload add -7930 6
execute if score #preload switch.data matches 1 in switch:game run forceload add -7930 70

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/floating_island/preload 3t

