
#> switch:maps/survival/jn_murder_mystery/release_camera
#
# @within	switch:maps/survival/jn_murder_mystery/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_murder_mystery switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3888,y=-64,z=10080,dx=15,dy=384,dz=15] run forceload remove -3888 10080

