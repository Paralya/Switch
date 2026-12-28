
#> switch:maps/survival/ctf_flowers/release_camera
#
# @within	switch:maps/survival/ctf_flowers/intro_spread 195t [ scheduled ]
#

execute if score #rg_ctf_flowers switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11936,y=-64,z=-7984,dx=15,dy=384,dz=15] run forceload remove -11936 -7984

