
#> switch:maps/survival/smithed_summit_2024/release_camera
#
# @within	switch:maps/survival/smithed_summit_2024/intro_spread 195t [ scheduled ]
#

execute if score #rg_smithed_summit_2024 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6272,y=-64,z=8352,dx=15,dy=384,dz=15] run forceload remove 6272 8352

