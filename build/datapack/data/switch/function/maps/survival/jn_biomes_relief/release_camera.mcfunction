
#> switch:maps/survival/jn_biomes_relief/release_camera
#
# @within	switch:maps/survival/jn_biomes_relief/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_biomes_relief switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9856,y=-64,z=6032,dx=15,dy=384,dz=15] run forceload remove -9856 6032

