
#> switch:maps/survival/la_fromagerie/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/la_fromagerie/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"la_fromagerie",area:"4017 -7982 4081 -7918",camera:"4066 -7911"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 4066 -7911

execute if score #preload switch.data matches 0 in switch:game run forceload add 4049 -7950
execute if score #preload switch.data matches 1 in switch:game run forceload add 4017 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 4017 -7918
execute if score #preload switch.data matches 1 in switch:game run forceload add 4081 -7982
execute if score #preload switch.data matches 1 in switch:game run forceload add 4081 -7918

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/la_fromagerie/preload 3t

