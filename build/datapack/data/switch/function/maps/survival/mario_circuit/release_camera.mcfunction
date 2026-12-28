
#> switch:maps/survival/mario_circuit/release_camera
#
# @within	switch:maps/survival/mario_circuit/intro_spread 195t [ scheduled ]
#

execute if score #rg_mario_circuit switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=7056,y=-64,z=-5840,dx=15,dy=384,dz=15] run forceload remove 7056 -5840

