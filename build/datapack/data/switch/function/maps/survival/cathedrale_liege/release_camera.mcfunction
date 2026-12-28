
#> switch:maps/survival/cathedrale_liege/release_camera
#
# @within	switch:maps/survival/cathedrale_liege/intro_spread 195t [ scheduled ]
#

execute if score #rg_cathedrale_liege switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1968,y=-64,z=-5952,dx=15,dy=384,dz=15] run forceload remove -1968 -5952

