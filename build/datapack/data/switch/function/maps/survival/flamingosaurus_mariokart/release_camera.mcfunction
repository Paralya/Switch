
#> switch:maps/survival/flamingosaurus_mariokart/release_camera
#
# @within	switch:maps/survival/flamingosaurus_mariokart/intro_spread 195t [ scheduled ]
#

execute if score #rg_flamingosaurus_mariokart switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6544,y=-64,z=-5584,dx=15,dy=384,dz=15] run forceload remove 6544 -5584

