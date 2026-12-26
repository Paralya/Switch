
#> switch:welcome/scenes/dig/act
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dig/play [ at @s ]
#

execute if score @s switch.data matches 0..112 run return run function switch:welcome/scenes/dig/act/0
execute if score @s switch.data matches 114..203 run return run function switch:welcome/scenes/dig/act/1
execute if score @s switch.data matches 205..317 run return run function switch:welcome/scenes/dig/act/2
execute if score @s switch.data matches 319..431 run return run function switch:welcome/scenes/dig/act/3
execute if score @s switch.data matches 433..545 run return run function switch:welcome/scenes/dig/act/4
execute if score @s switch.data matches 547..659 run return run function switch:welcome/scenes/dig/act/5

