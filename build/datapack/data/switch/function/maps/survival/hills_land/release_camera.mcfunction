
#> switch:maps/survival/hills_land/release_camera
#
# @within	switch:maps/survival/hills_land/intro_spread 195t [ scheduled ]
#

execute if score #rg_hills_land switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6960,y=-64,z=-5312,dx=15,dy=384,dz=15] run forceload remove 6960 -5312

