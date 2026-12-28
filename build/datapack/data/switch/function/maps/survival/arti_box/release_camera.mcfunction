
#> switch:maps/survival/arti_box/release_camera
#
# @within	switch:maps/survival/arti_box/intro_spread 195t [ scheduled ]
#

execute if score #rg_arti_box switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10000,y=-64,z=-3968,dx=15,dy=384,dz=15] run forceload remove 10000 -3968

