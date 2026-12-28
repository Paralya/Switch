
#> switch:maps/survival/sky_island_tower/release_camera
#
# @within	switch:maps/survival/sky_island_tower/intro_spread 195t [ scheduled ]
#

execute if score #rg_sky_island_tower switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7984,y=-64,z=8096,dx=15,dy=384,dz=15] run forceload remove -7984 8096

