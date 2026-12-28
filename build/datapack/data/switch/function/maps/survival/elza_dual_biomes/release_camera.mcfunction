
#> switch:maps/survival/elza_dual_biomes/release_camera
#
# @within	switch:maps/survival/elza_dual_biomes/intro_spread 195t [ scheduled ]
#

execute if score #rg_elza_dual_biomes switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1968,y=-64,z=-11968,dx=15,dy=384,dz=15] run forceload remove -1968 -11968

