
#> switch:maps/survival/enchanting_island/release_camera
#
# @within	switch:maps/survival/enchanting_island/intro_spread 195t [ scheduled ]
#

execute if score #rg_enchanting_island switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4048,y=-64,z=-4000,dx=15,dy=384,dz=15] run forceload remove 4048 -4000

