
#> switch:maps/survival/trackmania_stadium_2/release_camera
#
# @within	switch:maps/survival/trackmania_stadium_2/intro_spread 195t [ scheduled ]
#

execute if score #rg_trackmania_stadium_2 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4384,y=-64,z=6144,dx=15,dy=384,dz=15] run forceload remove 4384 6144

