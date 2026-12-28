
#> switch:maps/survival/fireblast_cookie/release_camera
#
# @within	switch:maps/survival/fireblast_cookie/intro_spread 195t [ scheduled ]
#

execute if score #rg_fireblast_cookie switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=12016,y=-64,z=-7968,dx=15,dy=384,dz=15] run forceload remove 12016 -7968

