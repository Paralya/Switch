
#> switch:maps/survival/clock_circuit/release_camera
#
# @within	switch:maps/survival/clock_circuit/intro_spread 195t [ scheduled ]
#

execute if score #rg_clock_circuit switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6080,y=-64,z=-5088,dx=15,dy=384,dz=15] run forceload remove 6080 -5088

