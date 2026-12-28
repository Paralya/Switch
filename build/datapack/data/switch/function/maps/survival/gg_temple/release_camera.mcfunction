
#> switch:maps/survival/gg_temple/release_camera
#
# @within	switch:maps/survival/gg_temple/intro_spread 195t [ scheduled ]
#

execute if score #rg_gg_temple switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10112,y=-64,z=8000,dx=15,dy=384,dz=15] run forceload remove 10112 8000

