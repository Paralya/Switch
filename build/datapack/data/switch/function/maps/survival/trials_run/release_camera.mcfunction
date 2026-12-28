
#> switch:maps/survival/trials_run/release_camera
#
# @within	switch:maps/survival/trials_run/intro_spread 195t [ scheduled ]
#

execute if score #rg_trials_run switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4064,y=-64,z=8192,dx=15,dy=384,dz=15] run forceload remove 4064 8192

