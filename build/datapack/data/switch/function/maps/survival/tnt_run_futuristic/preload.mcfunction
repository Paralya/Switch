
#> switch:maps/survival/tnt_run_futuristic/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/tnt_run_futuristic/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"tnt_run_futuristic",area:"2029 -9977 2029 -9977",camera:"1992 -9939"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 1992 -9939

execute if score #preload switch.data matches 0 in switch:game run forceload add 2029 -9977

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/tnt_run_futuristic/preload 3t

