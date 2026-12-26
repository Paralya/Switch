
#> switch:welcome/scenes/betray/act
#
# @executed	at @s
#
# @within	switch:welcome/scenes/betray/play [ at @s ]
#

execute if score @s switch.data matches 0..116 run return run function switch:welcome/scenes/betray/act/0
execute if score @s switch.data matches 118..234 run return run function switch:welcome/scenes/betray/act/1
execute if score @s switch.data matches 236..352 run return run function switch:welcome/scenes/betray/act/2
execute if score @s switch.data matches 354..470 run return run function switch:welcome/scenes/betray/act/3
execute if score @s switch.data matches 472..588 run return run function switch:welcome/scenes/betray/act/4
execute if score @s switch.data matches 590..671 run return run function switch:welcome/scenes/betray/act/5

