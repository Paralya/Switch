
#> switch:maps/survival/warden_forest/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/warden_forest/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"warden_forest",area:"4015 2015 4143 2143",camera:"4078 2034"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4078 2034

execute if score #preload switch.data matches 0 in switch:game run forceload add 4079 2079
execute if score #preload switch.data matches 1 in switch:game run forceload add 4047 2047
execute if score #preload switch.data matches 1 in switch:game run forceload add 4047 2111
execute if score #preload switch.data matches 1 in switch:game run forceload add 4111 2047
execute if score #preload switch.data matches 1 in switch:game run forceload add 4111 2111
execute if score #preload switch.data matches 2 in switch:game run forceload add 4015 2015
execute if score #preload switch.data matches 2 in switch:game run forceload add 4015 2079
execute if score #preload switch.data matches 2 in switch:game run forceload add 4015 2143
execute if score #preload switch.data matches 2 in switch:game run forceload add 4079 2015
execute if score #preload switch.data matches 2 in switch:game run forceload add 4079 2143
execute if score #preload switch.data matches 2 in switch:game run forceload add 4143 2015
execute if score #preload switch.data matches 2 in switch:game run forceload add 4143 2079
execute if score #preload switch.data matches 2 in switch:game run forceload add 4143 2143

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/warden_forest/preload 3t

