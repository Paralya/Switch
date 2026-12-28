
#> switch:maps/survival/hider_mansion/release_camera
#
# @within	switch:maps/survival/hider_mansion/intro_spread 195t [ scheduled ]
#

execute if score #rg_hider_mansion switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1856,y=-64,z=8032,dx=15,dy=384,dz=15] run forceload remove -1856 8032

