
#> switch:maps/survival/adraik_big_ball/release_camera
#
# @within	switch:maps/survival/adraik_big_ball/intro_spread 195t [ scheduled ]
#

execute if score #rg_adraik_big_ball switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6144,y=-64,z=2064,dx=15,dy=384,dz=15] run forceload remove 6144 2064

