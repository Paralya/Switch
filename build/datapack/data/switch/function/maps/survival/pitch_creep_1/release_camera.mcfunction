
#> switch:maps/survival/pitch_creep_1/release_camera
#
# @within	switch:maps/survival/pitch_creep_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_pitch_creep_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3984,y=-64,z=-4000,dx=15,dy=384,dz=15] run forceload remove -3984 -4000

