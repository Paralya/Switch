
#> switch:maps/survival/pitchout_1/release_camera
#
# @within	switch:maps/survival/pitchout_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_pitchout_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2080,y=-64,z=64,dx=15,dy=384,dz=15] run forceload remove 2080 64

