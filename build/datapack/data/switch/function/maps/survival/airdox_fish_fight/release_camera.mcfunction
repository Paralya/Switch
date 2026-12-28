
#> switch:maps/survival/airdox_fish_fight/release_camera
#
# @within	switch:maps/survival/airdox_fish_fight/intro_spread 195t [ scheduled ]
#

execute if score #rg_airdox_fish_fight switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=96,y=-64,z=-11920,dx=15,dy=384,dz=15] run forceload remove 96 -11920

