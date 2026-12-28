
#> switch:maps/survival/fireblast_bubulle/release_camera
#
# @within	switch:maps/survival/fireblast_bubulle/intro_spread 195t [ scheduled ]
#

execute if score #rg_fireblast_bubulle switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=12016,y=-64,z=-9968,dx=15,dy=384,dz=15] run forceload remove 12016 -9968

