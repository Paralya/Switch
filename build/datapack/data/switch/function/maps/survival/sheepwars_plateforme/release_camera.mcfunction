
#> switch:maps/survival/sheepwars_plateforme/release_camera
#
# @within	switch:maps/survival/sheepwars_plateforme/intro_spread 195t [ scheduled ]
#

execute if score #rg_sheepwars_plateforme switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9984,y=-64,z=48,dx=15,dy=384,dz=15] run forceload remove -9984 48

