
#> switch:maps/survival/ctf_forest_castles/release_camera
#
# @within	switch:maps/survival/ctf_forest_castles/intro_spread 195t [ scheduled ]
#

execute if score #rg_ctf_forest_castles switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11984,y=-64,z=-11936,dx=15,dy=384,dz=15] run forceload remove -11984 -11936

