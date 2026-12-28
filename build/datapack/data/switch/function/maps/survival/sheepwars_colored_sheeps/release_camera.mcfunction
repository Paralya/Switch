
#> switch:maps/survival/sheepwars_colored_sheeps/release_camera
#
# @within	switch:maps/survival/sheepwars_colored_sheeps/intro_spread 195t [ scheduled ]
#

execute if score #rg_sheepwars_colored_sheeps switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3952,y=-64,z=-11984,dx=15,dy=384,dz=15] run forceload remove -3952 -11984

