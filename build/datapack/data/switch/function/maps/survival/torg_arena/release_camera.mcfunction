
#> switch:maps/survival/torg_arena/release_camera
#
# @within	switch:maps/survival/torg_arena/intro_spread 195t [ scheduled ]
#

execute if score #rg_torg_arena switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8000,y=-64,z=8032,dx=15,dy=384,dz=15] run forceload remove 8000 8032

