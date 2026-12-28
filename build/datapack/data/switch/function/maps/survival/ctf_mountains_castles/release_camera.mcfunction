
#> switch:maps/survival/ctf_mountains_castles/release_camera
#
# @within	switch:maps/survival/ctf_mountains_castles/intro_spread 195t [ scheduled ]
#

execute if score #rg_ctf_mountains_castles switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-11792,y=-64,z=-5968,dx=15,dy=384,dz=15] run forceload remove -11792 -5968

