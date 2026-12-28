
#> switch:maps/survival/arti_tnt_run_tower/preload
#
# @within	switch:maps/preload/start
#			switch:maps/survival/arti_tnt_run_tower/preload 3t [ scheduled ]
#

data modify storage switch:main preloaded set value {map:"arti_tnt_run_tower",area:"-7990 -11990 -7990 -11990",camera:"-7968 -11944"}

execute if score #preload switch.data matches 0 in switch:game run forceload add -7968 -11944

execute if score #preload switch.data matches 0 in switch:game run forceload add -7990 -11990

scoreboard players add #preload switch.data 1
execute if score #preload switch.data matches ..0 run schedule function switch:maps/survival/arti_tnt_run_tower/preload 3t

