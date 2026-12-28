
#> switch:maps/survival/abandoned_city_spawn_circle/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/abandoned_city_spawn_circle/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"abandoned_city_spawn_circle",area:"-5991 4009 -5927 4073",camera:"-5931 4063"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -5931 4063

execute if score #preload switch.data matches 0 in switch:game run forceload add -5959 4041
execute if score #preload switch.data matches 1 in switch:game run forceload add -5991 4009
execute if score #preload switch.data matches 1 in switch:game run forceload add -5991 4073
execute if score #preload switch.data matches 1 in switch:game run forceload add -5927 4009
execute if score #preload switch.data matches 1 in switch:game run forceload add -5927 4073

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/abandoned_city_spawn_circle/preload 3t

