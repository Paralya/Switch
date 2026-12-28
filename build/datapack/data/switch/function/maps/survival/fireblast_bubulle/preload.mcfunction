
#> switch:maps/survival/fireblast_bubulle/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/fireblast_bubulle/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"fireblast_bubulle",area:"12005 -9994 12069 -9930",camera:"12021 -9967"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 12021 -9967

execute if score #preload switch.data matches 0 in switch:game run forceload add 12037 -9962
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -9994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -9930
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -9994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -9930

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/fireblast_bubulle/preload 3t

