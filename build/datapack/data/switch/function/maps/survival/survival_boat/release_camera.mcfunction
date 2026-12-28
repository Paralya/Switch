
#> switch:maps/survival/survival_boat/release_camera
#
# @within	switch:maps/survival/survival_boat/intro_spread 195t [ scheduled ]
#

execute if score #rg_survival_boat switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7984,y=-64,z=6032,dx=15,dy=384,dz=15] run forceload remove -7984 6032

