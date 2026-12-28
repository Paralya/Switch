
#> switch:maps/survival/the_four_elements/release_camera
#
# @within	switch:maps/survival/the_four_elements/intro_spread 195t [ scheduled ]
#

execute if score #rg_the_four_elements switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10080,y=-64,z=-8000,dx=15,dy=384,dz=15] run forceload remove 10080 -8000

