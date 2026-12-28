
#> switch:maps/survival/block_party/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/block_party/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"block_party",area:"4093 -9985 4157 -9921",camera:"4036 -9922"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4036 -9922

execute if score #preload switch.data matches 0 in switch:game run forceload add 4125 -9953
execute if score #preload switch.data matches 1 in switch:game run forceload add 4093 -9985
execute if score #preload switch.data matches 1 in switch:game run forceload add 4093 -9921
execute if score #preload switch.data matches 1 in switch:game run forceload add 4157 -9985
execute if score #preload switch.data matches 1 in switch:game run forceload add 4157 -9921

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/block_party/preload 3t

