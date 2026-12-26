
#> switch:welcome/scenes/pillars/act
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/play [ at @s ]
#

execute if score @s switch.data matches 0..112 run return run function switch:welcome/scenes/pillars/act/0
execute if score @s switch.data matches 114..226 run return run function switch:welcome/scenes/pillars/act/1
execute if score @s switch.data matches 228..340 run return run function switch:welcome/scenes/pillars/act/2
execute if score @s switch.data matches 342..454 run return run function switch:welcome/scenes/pillars/act/3
execute if score @s switch.data matches 456..568 run return run function switch:welcome/scenes/pillars/act/4
execute if score @s switch.data matches 570..682 run return run function switch:welcome/scenes/pillars/act/5

