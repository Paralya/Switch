
#> switch:maps/survival/snowball_painter/release_camera
#
# @within	switch:maps/survival/snowball_painter/intro_spread 195t [ scheduled ]
#

execute if score #rg_snowball_painter switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8032,y=-64,z=-10000,dx=15,dy=384,dz=15] run forceload remove 8032 -10000

