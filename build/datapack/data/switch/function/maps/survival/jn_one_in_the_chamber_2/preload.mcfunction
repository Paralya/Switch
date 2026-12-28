
#> switch:maps/survival/jn_one_in_the_chamber_2/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jn_one_in_the_chamber_2/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jn_one_in_the_chamber_2",area:"-9962 8018 -9898 8082",camera:"-9946 8012"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9946 8012

execute if score #preload switch.data matches 0 in switch:game run forceload add -9930 8050
execute if score #preload switch.data matches 1 in switch:game run forceload add -9962 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add -9962 8082
execute if score #preload switch.data matches 1 in switch:game run forceload add -9898 8018
execute if score #preload switch.data matches 1 in switch:game run forceload add -9898 8082

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jn_one_in_the_chamber_2/preload 3t

