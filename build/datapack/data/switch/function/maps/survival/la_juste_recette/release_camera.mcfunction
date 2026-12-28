
#> switch:maps/survival/la_juste_recette/release_camera
#
# @within	switch:maps/survival/la_juste_recette/intro_spread 195t [ scheduled ]
#

execute if score #rg_la_juste_recette switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=16,y=-64,z=-8000,dx=15,dy=384,dz=15] run forceload remove 16 -8000

