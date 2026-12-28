
#> switch:maps/survival/luxium_spectres_remake/release_camera
#
# @within	switch:maps/survival/luxium_spectres_remake/intro_spread 195t [ scheduled ]
#

execute if score #rg_luxium_spectres_remake switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9904,y=-64,z=4064,dx=15,dy=384,dz=15] run forceload remove -9904 4064

