
#> switch:maps/survival/octogone_nether_ice/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/octogone_nether_ice/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"octogone_nether_ice",area:"8008 -11992 8072 -11928",camera:"8031 -11957"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 8031 -11957

execute if score #preload switch.data matches 0 in switch:game run forceload add 8040 -11960
execute if score #preload switch.data matches 1 in switch:game run forceload add 8008 -11992
execute if score #preload switch.data matches 1 in switch:game run forceload add 8008 -11928
execute if score #preload switch.data matches 1 in switch:game run forceload add 8072 -11992
execute if score #preload switch.data matches 1 in switch:game run forceload add 8072 -11928

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/octogone_nether_ice/preload 3t

