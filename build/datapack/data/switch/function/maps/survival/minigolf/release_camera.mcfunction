
#> switch:maps/survival/minigolf/release_camera
#
# @within	switch:maps/survival/minigolf/intro_spread 195t [ scheduled ]
#

execute if score #rg_minigolf switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10080,y=-64,z=8064,dx=15,dy=384,dz=15] run forceload remove 10080 8064

