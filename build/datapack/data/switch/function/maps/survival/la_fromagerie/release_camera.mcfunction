
#> switch:maps/survival/la_fromagerie/release_camera
#
# @within	switch:maps/survival/la_fromagerie/intro_spread 195t [ scheduled ]
#

execute if score #rg_la_fromagerie switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4064,y=-64,z=-7920,dx=15,dy=384,dz=15] run forceload remove 4064 -7920

