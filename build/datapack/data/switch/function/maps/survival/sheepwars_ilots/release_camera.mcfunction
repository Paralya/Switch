
#> switch:maps/survival/sheepwars_ilots/release_camera
#
# @within	switch:maps/survival/sheepwars_ilots/intro_spread 195t [ scheduled ]
#

execute if score #rg_sheepwars_ilots switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11936,y=-64,z=-1936,dx=15,dy=384,dz=15] run forceload remove -11936 -1936

