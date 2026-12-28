
#> switch:maps/survival/laser_game/release_camera
#
# @within	switch:maps/survival/laser_game/intro_spread 195t [ scheduled ]
#

execute if score #rg_laser_game switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2016,y=-64,z=-1984,dx=15,dy=384,dz=15] run forceload remove 2016 -1984

