
#> switch:maps/survival/rush_the_point_1/release_camera
#
# @within	switch:maps/survival/rush_the_point_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_rush_the_point_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1872,y=-64,z=4048,dx=15,dy=384,dz=15] run forceload remove -1872 4048

