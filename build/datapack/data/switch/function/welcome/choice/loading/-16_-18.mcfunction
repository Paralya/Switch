
#> switch:welcome/choice/loading/-16_-18
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/loading/0_-18
#

execute if score @s switch.welcome matches -16.. run return run function switch:welcome/choice/loading/-16
execute if score @s switch.welcome matches -17.. run return run function switch:welcome/choice/loading/-17
execute if score @s switch.welcome matches -18.. run return run function switch:welcome/choice/loading/-18

