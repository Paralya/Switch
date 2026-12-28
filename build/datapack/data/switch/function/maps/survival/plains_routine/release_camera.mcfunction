
#> switch:maps/survival/plains_routine/release_camera
#
# @within	switch:maps/survival/plains_routine/intro_spread 195t [ scheduled ]
#

execute if score #rg_plains_routine switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6704,y=-64,z=-5504,dx=15,dy=384,dz=15] run forceload remove 6704 -5504

