
#> switch:maps/survival/paralya_uhc_lobbies/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/paralya_uhc_lobbies/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"paralya_uhc_lobbies",area:"-9987 -3987 -9923 -3923",camera:"-9973 -3940"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -9973 -3940

execute if score #preload switch.data matches 0 in switch:game run forceload add -9955 -3955
execute if score #preload switch.data matches 1 in switch:game run forceload add -9987 -3987
execute if score #preload switch.data matches 1 in switch:game run forceload add -9987 -3923
execute if score #preload switch.data matches 1 in switch:game run forceload add -9923 -3987
execute if score #preload switch.data matches 1 in switch:game run forceload add -9923 -3923

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..1 run schedule function switch:maps/survival/paralya_uhc_lobbies/preload 3t

