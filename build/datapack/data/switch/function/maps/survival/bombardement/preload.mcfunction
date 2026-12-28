
#> switch:maps/survival/bombardement/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/bombardement/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"bombardement",area:"10025 2011 10089 2075",camera:"10042 2079"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10042 2079

execute if score #preload switch.data matches 0 in switch:game run forceload add 10057 2043
execute if score #preload switch.data matches 1 in switch:game run forceload add 10025 2011
execute if score #preload switch.data matches 1 in switch:game run forceload add 10025 2075
execute if score #preload switch.data matches 1 in switch:game run forceload add 10089 2011
execute if score #preload switch.data matches 1 in switch:game run forceload add 10089 2075

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/bombardement/preload 3t

