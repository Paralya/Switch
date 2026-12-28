
#> switch:maps/survival/pillars_of_fortune/release_camera
#
# @within	switch:maps/survival/pillars_of_fortune/intro_spread 195t [ scheduled ]
#

execute if score #rg_pillars_of_fortune switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10064,y=-64,z=-12000,dx=15,dy=384,dz=15] run forceload remove 10064 -12000

