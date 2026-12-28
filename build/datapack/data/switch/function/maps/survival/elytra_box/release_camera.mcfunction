
#> switch:maps/survival/elytra_box/release_camera
#
# @within	switch:maps/survival/elytra_box/intro_spread 195t [ scheduled ]
#

execute if score #rg_elytra_box switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=1984,y=-64,z=-4000,dx=15,dy=384,dz=15] run forceload remove 1984 -4000

