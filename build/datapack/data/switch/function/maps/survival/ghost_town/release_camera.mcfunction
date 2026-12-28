
#> switch:maps/survival/ghost_town/release_camera
#
# @within	switch:maps/survival/ghost_town/intro_spread 195t [ scheduled ]
#

execute if score #rg_ghost_town switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-6000,y=-64,z=6032,dx=15,dy=384,dz=15] run forceload remove -6000 6032

