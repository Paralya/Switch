
#> switch:maps/survival/abandoned_city_spawn_circle/release_camera
#
# @within	switch:maps/survival/abandoned_city_spawn_circle/intro_spread 195t [ scheduled ]
#

execute if score #rg_abandoned_city_spawn_circle switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5936,y=-64,z=4048,dx=15,dy=384,dz=15] run forceload remove -5936 4048

