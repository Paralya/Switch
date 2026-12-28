
#> switch:maps/survival/whity_lab/release_camera
#
# @within	switch:maps/survival/whity_lab/intro_spread 195t [ scheduled ]
#

execute if score #rg_whity_lab switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7920,y=-64,z=2000,dx=15,dy=384,dz=15] run forceload remove -7920 2000

