
#> switch:maps/survival/ancienne_egypte_2013/release_camera
#
# @within	switch:maps/survival/ancienne_egypte_2013/intro_spread 195t [ scheduled ]
#

execute if score #rg_ancienne_egypte_2013 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6016,y=-64,z=10016,dx=15,dy=384,dz=15] run forceload remove 6016 10016

