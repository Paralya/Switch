
#> switch:maps/survival/snow_hills/release_camera
#
# @within	switch:maps/survival/snow_hills/intro_spread 195t [ scheduled ]
#

execute if score #rg_snow_hills switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7936,y=-64,z=-3920,dx=15,dy=384,dz=15] run forceload remove -7936 -3920

