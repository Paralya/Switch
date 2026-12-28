
#> switch:maps/survival/nature_house/release_camera
#
# @within	switch:maps/survival/nature_house/intro_spread 195t [ scheduled ]
#

execute if score #rg_nature_house switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7984,y=-64,z=4048,dx=15,dy=384,dz=15] run forceload remove -7984 4048

