
#> switch:maps/survival/switch_space/release_camera
#
# @within	switch:maps/survival/switch_space/intro_spread 195t [ scheduled ]
#

execute if score #rg_switch_space switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=32,y=-64,z=96,dx=15,dy=384,dz=15] run forceload remove 32 96

