
#> switch:maps/survival/layers_2_teams/release_camera
#
# @within	switch:maps/survival/layers_2_teams/intro_spread 195t [ scheduled ]
#

execute if score #rg_layers_2_teams switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-16,y=-64,z=-5936,dx=15,dy=384,dz=15] run forceload remove -16 -5936

