
#> switch:maps/survival/fireblast_pork/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/fireblast_pork/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"fireblast_pork",area:"12005 -5994 12069 -5930",camera:"12047 -5948"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 12047 -5948

execute if score #preload switch.data matches 0 in switch:game run forceload add 12037 -5962
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -5994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12005 -5930
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -5994
execute if score #preload switch.data matches 1 in switch:game run forceload add 12069 -5930

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/fireblast_pork/preload 3t

