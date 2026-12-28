
#> switch:maps/survival/arti_box/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/arti_box/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"arti_box",area:"10023 -3976 10023 -3976",camera:"10015 -3963"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 10015 -3963

execute if score #preload switch.data matches 0 in switch:game run forceload add 10023 -3976

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/arti_box/preload 3t

