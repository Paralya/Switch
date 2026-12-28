
#> switch:maps/survival/fireblast_pork/release_camera
#
# @within	switch:maps/survival/fireblast_pork/intro_spread 195t [ scheduled ]
#

execute if score #rg_fireblast_pork switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=12032,y=-64,z=-5952,dx=15,dy=384,dz=15] run forceload remove 12032 -5952

