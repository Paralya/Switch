
#> switch:maps/survival/scartmania/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/scartmania/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"scartmania",area:"2016 -7970 2144 -7842",camera:"2103 -7957"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 2103 -7957

execute if score #preload switch.data matches 0 in switch:game run forceload add 2080 -7906
execute if score #preload switch.data matches 1 in switch:game run forceload add 2048 -7938
execute if score #preload switch.data matches 1 in switch:game run forceload add 2048 -7874
execute if score #preload switch.data matches 1 in switch:game run forceload add 2112 -7938
execute if score #preload switch.data matches 1 in switch:game run forceload add 2112 -7874
execute if score #preload switch.data matches 2 in switch:game run forceload add 2016 -7970
execute if score #preload switch.data matches 2 in switch:game run forceload add 2016 -7906
execute if score #preload switch.data matches 2 in switch:game run forceload add 2016 -7842
execute if score #preload switch.data matches 2 in switch:game run forceload add 2080 -7970
execute if score #preload switch.data matches 2 in switch:game run forceload add 2080 -7842
execute if score #preload switch.data matches 2 in switch:game run forceload add 2144 -7970
execute if score #preload switch.data matches 2 in switch:game run forceload add 2144 -7906
execute if score #preload switch.data matches 2 in switch:game run forceload add 2144 -7842

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..2 run schedule function switch:maps/survival/scartmania/preload 3t

