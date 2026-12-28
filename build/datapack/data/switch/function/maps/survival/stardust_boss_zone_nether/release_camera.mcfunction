
#> switch:maps/survival/stardust_boss_zone_nether/release_camera
#
# @within	switch:maps/survival/stardust_boss_zone_nether/intro_spread 195t [ scheduled ]
#

execute if score #rg_stardust_boss_zone_nether switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5984,y=-64,z=-9872,dx=15,dy=384,dz=15] run forceload remove -5984 -9872

