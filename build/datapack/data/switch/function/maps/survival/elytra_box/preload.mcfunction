
#> switch:maps/survival/elytra_box/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/elytra_box/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"elytra_box",area:"2031 -3920 2031 -3920",camera:"1997 -3997"}

execute if score #preload switch.data matches 0 in switch:game run forceload add 1997 -3997

execute if score #preload switch.data matches 0 in switch:game run forceload add 2031 -3920

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/elytra_box/preload 3t

