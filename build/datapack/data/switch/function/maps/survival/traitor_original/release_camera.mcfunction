
#> switch:maps/survival/traitor_original/release_camera
#
# @within	switch:maps/survival/traitor_original/intro_spread 195t [ scheduled ]
#

execute if score #rg_traitor_original switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2064,y=-64,z=2032,dx=15,dy=384,dz=15] run forceload remove 2064 2032

