
#> switch:maps/survival/luxio_fish_fight/release_camera
#
# @within	switch:maps/survival/luxio_fish_fight/intro_spread 195t [ scheduled ]
#

execute if score #rg_luxio_fish_fight switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-10000,y=-64,z=-11984,dx=15,dy=384,dz=15] run forceload remove -10000 -11984

