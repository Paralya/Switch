
#> switch:maps/survival/de_a_coudre_1/release_camera
#
# @within	switch:maps/survival/de_a_coudre_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_de_a_coudre_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4032,y=-64,z=-5968,dx=15,dy=384,dz=15] run forceload remove 4032 -5968

