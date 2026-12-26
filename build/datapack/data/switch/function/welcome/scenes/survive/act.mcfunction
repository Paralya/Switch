
#> switch:welcome/scenes/survive/act
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/play [ at @s ]
#

execute if score @s switch.data matches 0..116 run return run function switch:welcome/scenes/survive/act/0
execute if score @s switch.data matches 118..234 run return run function switch:welcome/scenes/survive/act/1
execute if score @s switch.data matches 236..352 run return run function switch:welcome/scenes/survive/act/2
execute if score @s switch.data matches 354..470 run return run function switch:welcome/scenes/survive/act/3
execute if score @s switch.data matches 472..588 run return run function switch:welcome/scenes/survive/act/4
execute if score @s switch.data matches 590..706 run return run function switch:welcome/scenes/survive/act/5

