
#> switch:maps/survival/pitchout_halloween/release_camera
#
# @within	switch:maps/survival/pitchout_halloween/intro_spread 195t [ scheduled ]
#

execute if score #rg_pitchout_halloween switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10032,y=-64,z=10096,dx=15,dy=384,dz=15] run forceload remove 10032 10096

