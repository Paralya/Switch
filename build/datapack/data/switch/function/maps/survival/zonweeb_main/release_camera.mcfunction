
#> switch:maps/survival/zonweeb_main/release_camera
#
# @within	switch:maps/survival/zonweeb_main/intro_spread 195t [ scheduled ]
#

execute if score #rg_zonweeb_main switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6048,y=-64,z=16,dx=15,dy=384,dz=15] run forceload remove 6048 16

