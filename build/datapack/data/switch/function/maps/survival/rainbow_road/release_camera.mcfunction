
#> switch:maps/survival/rainbow_road/release_camera
#
# @within	switch:maps/survival/rainbow_road/intro_spread 195t [ scheduled ]
#

execute if score #rg_rainbow_road switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5920,y=-64,z=-5904,dx=15,dy=384,dz=15] run forceload remove -5920 -5904

