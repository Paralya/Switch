
#> switch:maps/survival/remelta_cluedo/release_camera
#
# @within	switch:maps/survival/remelta_cluedo/intro_spread 195t [ scheduled ]
#

execute if score #rg_remelta_cluedo switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10016,y=-64,z=-5984,dx=15,dy=384,dz=15] run forceload remove 10016 -5984

