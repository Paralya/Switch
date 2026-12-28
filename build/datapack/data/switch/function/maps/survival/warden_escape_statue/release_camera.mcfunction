
#> switch:maps/survival/warden_escape_statue/release_camera
#
# @within	switch:maps/survival/warden_escape_statue/intro_spread 195t [ scheduled ]
#

execute if score #rg_warden_escape_statue switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=16,y=-64,z=8064,dx=15,dy=384,dz=15] run forceload remove 16 8064

