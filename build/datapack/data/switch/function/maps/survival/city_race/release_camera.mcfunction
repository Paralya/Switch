
#> switch:maps/survival/city_race/release_camera
#
# @within	switch:maps/survival/city_race/intro_spread 195t [ scheduled ]
#

execute if score #rg_city_race switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6400,y=-64,z=-5808,dx=15,dy=384,dz=15] run forceload remove 6400 -5808

