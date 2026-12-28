
#> switch:maps/survival/paralya_lobby_noel/release_camera
#
# @within	switch:maps/survival/paralya_lobby_noel/intro_spread 195t [ scheduled ]
#

execute if score #rg_paralya_lobby_noel switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1856,y=-64,z=6096,dx=15,dy=384,dz=15] run forceload remove -1856 6096

