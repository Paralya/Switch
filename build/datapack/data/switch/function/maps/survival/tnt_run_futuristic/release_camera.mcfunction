
#> switch:maps/survival/tnt_run_futuristic/release_camera
#
# @within	switch:maps/survival/tnt_run_futuristic/intro_spread 195t [ scheduled ]
#

execute if score #rg_tnt_run_futuristic switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=1984,y=-64,z=-9952,dx=15,dy=384,dz=15] run forceload remove 1984 -9952

