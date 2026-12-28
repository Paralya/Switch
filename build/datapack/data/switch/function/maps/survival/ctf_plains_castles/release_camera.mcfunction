
#> switch:maps/survival/ctf_plains_castles/release_camera
#
# @within	switch:maps/survival/ctf_plains_castles/intro_spread 195t [ scheduled ]
#

execute if score #rg_ctf_plains_castles switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11904,y=-64,z=-3840,dx=15,dy=384,dz=15] run forceload remove -11904 -3840

