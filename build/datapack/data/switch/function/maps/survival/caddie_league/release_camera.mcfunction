
#> switch:maps/survival/caddie_league/release_camera
#
# @within	switch:maps/survival/caddie_league/intro_spread 195t [ scheduled ]
#

execute if score #rg_caddie_league switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3856,y=-64,z=6048,dx=15,dy=384,dz=15] run forceload remove -3856 6048

