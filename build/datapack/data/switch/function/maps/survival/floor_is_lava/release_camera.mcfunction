
#> switch:maps/survival/floor_is_lava/release_camera
#
# @within	switch:maps/survival/floor_is_lava/intro_spread 195t [ scheduled ]
#

execute if score #rg_floor_is_lava switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8064,y=-64,z=2000,dx=15,dy=384,dz=15] run forceload remove 8064 2000

