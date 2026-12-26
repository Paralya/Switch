
#> switch:welcome/scenes/shoot/act
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/play [ at @s ]
#

execute if score @s switch.data matches 0..112 run return run function switch:welcome/scenes/shoot/act/0
execute if score @s switch.data matches 114..226 run return run function switch:welcome/scenes/shoot/act/1
execute if score @s switch.data matches 228..340 run return run function switch:welcome/scenes/shoot/act/2
execute if score @s switch.data matches 342..454 run return run function switch:welcome/scenes/shoot/act/3
execute if score @s switch.data matches 456..568 run return run function switch:welcome/scenes/shoot/act/4
execute if score @s switch.data matches 570..682 run return run function switch:welcome/scenes/shoot/act/5
execute if score @s switch.data matches 684..796 run return run function switch:welcome/scenes/shoot/act/6
execute if score @s switch.data matches 798..910 run return run function switch:welcome/scenes/shoot/act/7
execute if score @s switch.data matches 912..1024 run return run function switch:welcome/scenes/shoot/act/8

