
#> switch:maps/survival/jn_one_in_the_chamber_1/release_camera
#
# @within	switch:maps/survival/jn_one_in_the_chamber_1/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9936,y=-64,z=10064,dx=15,dy=384,dz=15] run forceload remove -9936 10064

