
#> switch:maps/survival/jayl_dark_forest/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/jayl_dark_forest/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"jayl_dark_forest",area:"6061 4031 6125 4095",camera:"6158 4106"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 6158 4106

execute if score #preload switch.data matches 0 in switch:game run forceload add 6093 4063
execute if score #preload switch.data matches 1 in switch:game run forceload add 6061 4031
execute if score #preload switch.data matches 1 in switch:game run forceload add 6061 4095
execute if score #preload switch.data matches 1 in switch:game run forceload add 6125 4031
execute if score #preload switch.data matches 1 in switch:game run forceload add 6125 4095

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/jayl_dark_forest/preload 3t

