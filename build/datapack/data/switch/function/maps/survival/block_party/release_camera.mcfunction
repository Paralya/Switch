
#> switch:maps/survival/block_party/release_camera
#
# @within	switch:maps/survival/block_party/intro_spread 195t [ scheduled ]
#

execute if score #rg_block_party switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4032,y=-64,z=-9936,dx=15,dy=384,dz=15] run forceload remove 4032 -9936

