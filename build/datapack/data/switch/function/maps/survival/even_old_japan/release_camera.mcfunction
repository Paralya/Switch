
#> switch:maps/survival/even_old_japan/release_camera
#
# @within	switch:maps/survival/even_old_japan/intro_spread 195t [ scheduled ]
#

execute if score #rg_even_old_japan switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=12048,y=-64,z=-11984,dx=15,dy=384,dz=15] run forceload remove 12048 -11984

