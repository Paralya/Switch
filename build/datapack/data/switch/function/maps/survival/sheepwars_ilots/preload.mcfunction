
#> switch:maps/survival/sheepwars_ilots/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/sheepwars_ilots/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"sheepwars_ilots",area:"-11986 -1971 -11922 -1907",camera:"-11921 -1922"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -11921 -1922

execute if score #preload switch.data matches 0 in switch:game run forceload add -11954 -1939
execute if score #preload switch.data matches 1 in switch:game run forceload add -11986 -1971
execute if score #preload switch.data matches 1 in switch:game run forceload add -11986 -1907
execute if score #preload switch.data matches 1 in switch:game run forceload add -11922 -1971
execute if score #preload switch.data matches 1 in switch:game run forceload add -11922 -1907

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/sheepwars_ilots/preload 3t

