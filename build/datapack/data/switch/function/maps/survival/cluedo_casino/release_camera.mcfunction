
#> switch:maps/survival/cluedo_casino/release_camera
#
# @within	switch:maps/survival/cluedo_casino/intro_spread 195t [ scheduled ]
#

execute if score #rg_cluedo_casino switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6032,y=-64,z=-12000,dx=15,dy=384,dz=15] run forceload remove 6032 -12000

