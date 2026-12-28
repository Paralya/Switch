
#> switch:maps/survival/trackmania_stadium_1/release_camera
#
# @within	switch:maps/survival/trackmania_stadium_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_trackmania_stadium_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3664,y=-64,z=-5904,dx=15,dy=384,dz=15] run forceload remove -3664 -5904

