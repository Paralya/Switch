
#> switch:maps/survival/layers_4_teams/release_camera
#
# @within	switch:maps/survival/layers_4_teams/intro_spread 195t [ scheduled ]
#

execute if score #rg_layers_4_teams switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-6016,y=-64,z=8064,dx=15,dy=384,dz=15] run forceload remove -6016 8064

