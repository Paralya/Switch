
#> switch:maps/survival/vilarles_castillo/release_camera
#
# @within	switch:maps/survival/vilarles_castillo/intro_spread 195t [ scheduled ]
#

execute if score #rg_vilarles_castillo switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7952,y=-64,z=-7840,dx=15,dy=384,dz=15] run forceload remove -7952 -7840

