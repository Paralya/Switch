
#> switch:maps/survival/nuketown_no_barrier/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/nuketown_no_barrier/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"nuketown_no_barrier",area:"6007 -9986 6199 -9794",camera:"6087 -9895"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6087 -9895

execute if score #preload switch.data matches 0 in switch:game run forceload add 6103 -9890
execute if score #preload switch.data matches 1 in switch:game run forceload add 6071 -9922
execute if score #preload switch.data matches 1 in switch:game run forceload add 6071 -9858
execute if score #preload switch.data matches 1 in switch:game run forceload add 6135 -9922
execute if score #preload switch.data matches 1 in switch:game run forceload add 6135 -9858
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 -9954
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 -9890
execute if score #preload switch.data matches 2 in switch:game run forceload add 6039 -9826
execute if score #preload switch.data matches 2 in switch:game run forceload add 6103 -9954
execute if score #preload switch.data matches 2 in switch:game run forceload add 6103 -9826
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 -9954
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 -9890
execute if score #preload switch.data matches 2 in switch:game run forceload add 6167 -9826
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 -9986
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 -9922
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 -9858
execute if score #preload switch.data matches 3 in switch:game run forceload add 6007 -9794
execute if score #preload switch.data matches 3 in switch:game run forceload add 6071 -9986
execute if score #preload switch.data matches 3 in switch:game run forceload add 6071 -9794
execute if score #preload switch.data matches 3 in switch:game run forceload add 6135 -9986
execute if score #preload switch.data matches 3 in switch:game run forceload add 6135 -9794
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 -9986
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 -9922
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 -9858
execute if score #preload switch.data matches 3 in switch:game run forceload add 6199 -9794

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..3 run schedule function switch:maps/survival/nuketown_no_barrier/preload 3t

