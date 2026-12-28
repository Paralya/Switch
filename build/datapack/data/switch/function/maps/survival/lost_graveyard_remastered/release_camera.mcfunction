
#> switch:maps/survival/lost_graveyard_remastered/release_camera
#
# @within	switch:maps/survival/lost_graveyard_remastered/intro_spread 195t [ scheduled ]
#

execute if score #rg_lost_graveyard_remastered switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2000,y=-64,z=10032,dx=15,dy=384,dz=15] run forceload remove 2000 10032

