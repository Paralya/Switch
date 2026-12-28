
#> switch:maps/survival/sheepwars_dirigeables/release_camera
#
# @within	switch:maps/survival/sheepwars_dirigeables/intro_spread 195t [ scheduled ]
#

execute if score #rg_sheepwars_dirigeables switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9920,y=-64,z=-7952,dx=15,dy=384,dz=15] run forceload remove -9920 -7952

