
#> switch:maps/survival/charly_murder_2018/release_camera
#
# @within	switch:maps/survival/charly_murder_2018/intro_spread 195t [ scheduled ]
#

execute if score #rg_charly_murder_2018 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7984,y=-64,z=10016,dx=15,dy=384,dz=15] run forceload remove -7984 10016

