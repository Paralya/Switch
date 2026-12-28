
#> switch:maps/survival/hider_mansion/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/hider_mansion/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"hider_mansion",area:"-1979 8016 -1851 8144",camera:"-1848 8047"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -1848 8047

execute if score #preload switch.data matches 0 in switch:game run forceload add -1915 8080
execute if score #preload switch.data matches 1 in switch:game run forceload add -1947 8048
execute if score #preload switch.data matches 1 in switch:game run forceload add -1947 8112
execute if score #preload switch.data matches 1 in switch:game run forceload add -1883 8048
execute if score #preload switch.data matches 1 in switch:game run forceload add -1883 8112
execute if score #preload switch.data matches 2 in switch:game run forceload add -1979 8016
execute if score #preload switch.data matches 2 in switch:game run forceload add -1979 8080
execute if score #preload switch.data matches 2 in switch:game run forceload add -1979 8144
execute if score #preload switch.data matches 2 in switch:game run forceload add -1915 8016
execute if score #preload switch.data matches 2 in switch:game run forceload add -1915 8144
execute if score #preload switch.data matches 2 in switch:game run forceload add -1851 8016
execute if score #preload switch.data matches 2 in switch:game run forceload add -1851 8080
execute if score #preload switch.data matches 2 in switch:game run forceload add -1851 8144

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/hider_mansion/preload 3t

