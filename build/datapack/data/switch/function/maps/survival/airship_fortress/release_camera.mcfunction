
#> switch:maps/survival/airship_fortress/release_camera
#
# @within	switch:maps/survival/airship_fortress/intro_spread 195t [ scheduled ]
#

execute if score #rg_airship_fortress switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=7200,y=-64,z=-5008,dx=15,dy=384,dz=15] run forceload remove 7200 -5008

