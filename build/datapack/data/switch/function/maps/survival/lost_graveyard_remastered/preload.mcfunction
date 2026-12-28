
#> switch:maps/survival/lost_graveyard_remastered/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/lost_graveyard_remastered/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"lost_graveyard_remastered",area:"2011 10003 2139 10131",camera:"2007 10045"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2007 10045

execute if score #preload switch.data matches 0 in switch:game run forceload add 2075 10067
execute if score #preload switch.data matches 1 in switch:game run forceload add 2043 10035
execute if score #preload switch.data matches 1 in switch:game run forceload add 2043 10099
execute if score #preload switch.data matches 1 in switch:game run forceload add 2107 10035
execute if score #preload switch.data matches 1 in switch:game run forceload add 2107 10099
execute if score #preload switch.data matches 2 in switch:game run forceload add 2011 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 2011 10067
execute if score #preload switch.data matches 2 in switch:game run forceload add 2011 10131
execute if score #preload switch.data matches 2 in switch:game run forceload add 2075 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 2075 10131
execute if score #preload switch.data matches 2 in switch:game run forceload add 2139 10003
execute if score #preload switch.data matches 2 in switch:game run forceload add 2139 10067
execute if score #preload switch.data matches 2 in switch:game run forceload add 2139 10131

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/lost_graveyard_remastered/preload 3t

