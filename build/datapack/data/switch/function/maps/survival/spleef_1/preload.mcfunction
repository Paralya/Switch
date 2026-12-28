
#> switch:maps/survival/spleef_1/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/spleef_1/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"spleef_1",area:"2008 -5992 2072 -5928",camera:"2065 -5932"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2065 -5932

execute if score #preload switch.data matches 0 in switch:game run forceload add 2040 -5960
execute if score #preload switch.data matches 1 in switch:game run forceload add 2008 -5992
execute if score #preload switch.data matches 1 in switch:game run forceload add 2008 -5928
execute if score #preload switch.data matches 1 in switch:game run forceload add 2072 -5992
execute if score #preload switch.data matches 1 in switch:game run forceload add 2072 -5928

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/spleef_1/preload 3t

