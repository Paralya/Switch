
#> switch:maps/survival/remelta_cluedo/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/remelta_cluedo/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"remelta_cluedo",area:"10012 -5999 10076 -5935",camera:"10027 -5974"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10027 -5974

execute if score #preload switch.data matches 0 in switch:game run forceload add 10044 -5967
execute if score #preload switch.data matches 1 in switch:game run forceload add 10012 -5999
execute if score #preload switch.data matches 1 in switch:game run forceload add 10012 -5935
execute if score #preload switch.data matches 1 in switch:game run forceload add 10076 -5999
execute if score #preload switch.data matches 1 in switch:game run forceload add 10076 -5935

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/remelta_cluedo/preload 3t

