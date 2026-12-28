
#> switch:maps/survival/sudoku_craft/release_camera
#
# @within	switch:maps/survival/sudoku_craft/intro_spread 195t [ scheduled ]
#

execute if score #rg_sudoku_craft switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1984,y=-64,z=-7984,dx=15,dy=384,dz=15] run forceload remove -1984 -7984

