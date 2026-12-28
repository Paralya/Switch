
#> switch:maps/survival/gg_desert_1/release_camera
#
# @within	switch:maps/survival/gg_desert_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_gg_desert_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10144,y=-64,z=8048,dx=15,dy=384,dz=15] run forceload remove 10144 8048

