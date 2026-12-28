
#> switch:maps/survival/snowball_painter/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/snowball_painter/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"snowball_painter",area:"8021 -9979 8021 -9979",camera:"8036 -9998"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8036 -9998

execute if score #preload switch.data matches 0 in switch:game run forceload add 8021 -9979

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/snowball_painter/preload 3t

