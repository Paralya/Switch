
#> switch:maps/survival/nuketown/release_camera
#
# @within	switch:maps/survival/nuketown/intro_spread 195t [ scheduled ]
#

execute if score #rg_nuketown switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3920,y=-64,z=8096,dx=15,dy=384,dz=15] run forceload remove -3920 8096

