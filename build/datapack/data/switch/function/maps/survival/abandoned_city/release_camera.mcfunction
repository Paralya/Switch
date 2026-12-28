
#> switch:maps/survival/abandoned_city/release_camera
#
# @within	switch:maps/survival/abandoned_city/intro_spread 195t [ scheduled ]
#

execute if score #rg_abandoned_city switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8624,y=-64,z=-1232,dx=15,dy=384,dz=15] run forceload remove 8624 -1232

