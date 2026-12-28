
#> switch:maps/survival/new_grounds/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/new_grounds/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"new_grounds",area:"-5985 14 -5921 78",camera:"-5935 62"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5935 62

execute if score #preload switch.data matches 0 in switch:game run forceload add -5953 46
execute if score #preload switch.data matches 1 in switch:game run forceload add -5985 14
execute if score #preload switch.data matches 1 in switch:game run forceload add -5985 78
execute if score #preload switch.data matches 1 in switch:game run forceload add -5921 14
execute if score #preload switch.data matches 1 in switch:game run forceload add -5921 78

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/new_grounds/preload 3t

