
#> switch:maps/survival/shoot_da_sheep/release_camera
#
# @within	switch:maps/survival/shoot_da_sheep/intro_spread 195t [ scheduled ]
#

execute if score #rg_shoot_da_sheep switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10000,y=-64,z=6000,dx=15,dy=384,dz=15] run forceload remove 10000 6000

