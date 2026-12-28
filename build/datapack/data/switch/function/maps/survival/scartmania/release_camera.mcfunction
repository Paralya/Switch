
#> switch:maps/survival/scartmania/release_camera
#
# @within	switch:maps/survival/scartmania/intro_spread 195t [ scheduled ]
#

execute if score #rg_scartmania switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2096,y=-64,z=-7968,dx=15,dy=384,dz=15] run forceload remove 2096 -7968

