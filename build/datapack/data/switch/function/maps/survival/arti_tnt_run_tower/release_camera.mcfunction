
#> switch:maps/survival/arti_tnt_run_tower/release_camera
#
# @within	switch:maps/survival/arti_tnt_run_tower/intro_spread 195t [ scheduled ]
#

execute if score #rg_arti_tnt_run_tower switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7968,y=-64,z=-11952,dx=15,dy=384,dz=15] run forceload remove -7968 -11952

