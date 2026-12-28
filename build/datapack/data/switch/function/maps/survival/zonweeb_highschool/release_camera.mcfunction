
#> switch:maps/survival/zonweeb_highschool/release_camera
#
# @within	switch:maps/survival/zonweeb_highschool/intro_spread 195t [ scheduled ]
#

execute if score #rg_zonweeb_highschool switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5888,y=-64,z=-7888,dx=15,dy=384,dz=15] run forceload remove -5888 -7888

