
#> switch:maps/survival/spectre_original/release_camera
#
# @within	switch:maps/survival/spectre_original/intro_spread 195t [ scheduled ]
#

execute if score #rg_spectre_original switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1984,y=-64,z=2064,dx=15,dy=384,dz=15] run forceload remove -1984 2064

