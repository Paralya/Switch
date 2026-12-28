
#> switch:maps/survival/jn_sakura_pvpbox/release_camera
#
# @within	switch:maps/survival/jn_sakura_pvpbox/intro_spread 195t [ scheduled ]
#

execute if score #rg_jn_sakura_pvpbox switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5936,y=-64,z=10080,dx=15,dy=384,dz=15] run forceload remove -5936 10080

