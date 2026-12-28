
#> switch:maps/survival/jn_countries_castle/release_camera
#
# @within	switch:maps/survival/jn_countries_castle/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_countries_castle switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1968,y=-64,z=10096,dx=15,dy=384,dz=15] run forceload remove -1968 10096

