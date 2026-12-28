
#> switch:maps/survival/bowser_castle/release_camera
#
# @within	switch:maps/survival/bowser_castle/intro_spread 195t [ scheduled ]
#

execute if score #rg_bowser_castle switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5936,y=-64,z=-1872,dx=15,dy=384,dz=15] run forceload remove -5936 -1872

