
#> switch:maps/survival/enchanting_island/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/enchanting_island/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"enchanting_island",area:"4030 -3970 4030 -3970",camera:"4061 -3985"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4061 -3985

execute if score #preload switch.data matches 0 in switch:game run forceload add 4030 -3970

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/enchanting_island/preload 3t

