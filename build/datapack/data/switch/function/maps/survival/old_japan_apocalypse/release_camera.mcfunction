
#> switch:maps/survival/old_japan_apocalypse/release_camera
#
# @within	switch:maps/survival/old_japan_apocalypse/intro_spread 195t [ scheduled ]
#

execute if score #rg_old_japan_apocalypse switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4064,y=-64,z=10016,dx=15,dy=384,dz=15] run forceload remove 4064 10016

