
#> switch:maps/survival/mlg_a_coudre_1/release_camera
#
# @within	switch:maps/survival/mlg_a_coudre_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_mlg_a_coudre_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6080,y=-64,z=-1952,dx=15,dy=384,dz=15] run forceload remove 6080 -1952

