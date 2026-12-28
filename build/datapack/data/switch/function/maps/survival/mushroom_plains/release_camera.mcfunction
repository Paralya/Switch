
#> switch:maps/survival/mushroom_plains/release_camera
#
# @within	switch:maps/survival/mushroom_plains/intro_spread 195t [ scheduled ]
#

execute if score #rg_mushroom_plains switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1968,y=-64,z=-3888,dx=15,dy=384,dz=15] run forceload remove -1968 -3888

