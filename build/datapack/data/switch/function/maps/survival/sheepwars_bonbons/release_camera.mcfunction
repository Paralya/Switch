
#> switch:maps/survival/sheepwars_bonbons/release_camera
#
# @within	switch:maps/survival/sheepwars_bonbons/intro_spread 195t [ scheduled ]
#

execute if score #rg_sheepwars_bonbons switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9952,y=-64,z=2080,dx=15,dy=384,dz=15] run forceload remove -9952 2080

