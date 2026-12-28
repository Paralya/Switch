
#> switch:maps/survival/slimy_ground/release_camera
#
# @within	switch:maps/survival/slimy_ground/intro_spread 195t [ scheduled ]
#

execute if score #rg_slimy_ground switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6064,y=-64,z=-8000,dx=15,dy=384,dz=15] run forceload remove 6064 -8000

