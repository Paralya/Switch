
#> switch:maps/survival/boat_race_1/release_camera
#
# @within	switch:maps/survival/boat_race_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_boat_race_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=240,y=-64,z=-3952,dx=15,dy=384,dz=15] run forceload remove 240 -3952

