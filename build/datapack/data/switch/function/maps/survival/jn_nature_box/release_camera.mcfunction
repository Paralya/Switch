
#> switch:maps/survival/jn_nature_box/release_camera
#
# @within	switch:maps/survival/jn_nature_box/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_nature_box switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=16,y=-64,z=10016,dx=15,dy=384,dz=15] run forceload remove 16 10016

