
#> switch:maps/survival/nether_storm/release_camera
#
# @within	switch:maps/survival/nether_storm/intro_spread 195t [ scheduled ]
#

execute if score #rg_nether_storm switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10016,y=-64,z=4016,dx=15,dy=384,dz=15] run forceload remove 10016 4016

