
#> switch:maps/survival/luxium_spectres_remake/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/luxium_spectres_remake/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"luxium_spectres_remake",area:"-9979 4021 -9915 4085",camera:"-9903 4069"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9903 4069

execute if score #preload switch.data matches 0 in switch:game run forceload add -9947 4053
execute if score #preload switch.data matches 1 in switch:game run forceload add -9979 4021
execute if score #preload switch.data matches 1 in switch:game run forceload add -9979 4085
execute if score #preload switch.data matches 1 in switch:game run forceload add -9915 4021
execute if score #preload switch.data matches 1 in switch:game run forceload add -9915 4085

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/luxium_spectres_remake/preload 3t

