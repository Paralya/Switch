
#> switch:maps/survival/jayl_dark_forest/release_camera
#
# @within	switch:maps/survival/jayl_dark_forest/intro_spread 195t [ scheduled ]
#

execute if score #rg_jayl_dark_forest switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6144,y=-64,z=4096,dx=15,dy=384,dz=15] run forceload remove 6144 4096

