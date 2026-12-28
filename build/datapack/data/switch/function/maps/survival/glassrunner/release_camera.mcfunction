
#> switch:maps/survival/glassrunner/release_camera
#
# @within	switch:maps/survival/glassrunner/intro_spread 195t [ scheduled ]
#

execute if score #rg_glassrunner switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3760,y=-64,z=-1776,dx=15,dy=384,dz=15] run forceload remove -3760 -1776

