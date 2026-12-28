
#> switch:maps/survival/ctf_nether/release_camera
#
# @within	switch:maps/survival/ctf_nether/intro_spread 195t [ scheduled ]
#

execute if score #rg_ctf_nether switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11952,y=-64,z=-9808,dx=15,dy=384,dz=15] run forceload remove -11952 -9808

