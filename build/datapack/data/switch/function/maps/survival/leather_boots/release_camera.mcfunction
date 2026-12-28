
#> switch:maps/survival/leather_boots/release_camera
#
# @within	switch:maps/survival/leather_boots/intro_spread 195t [ scheduled ]
#

execute if score #rg_leather_boots switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8064,y=-64,z=4000,dx=15,dy=384,dz=15] run forceload remove 8064 4000

