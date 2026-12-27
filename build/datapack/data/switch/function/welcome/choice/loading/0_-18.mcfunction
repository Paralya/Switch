
#> switch:welcome/choice/loading/0_-18
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/loading
#

execute if score @s switch.welcome matches -3.. run return run function switch:welcome/choice/loading/0_-3
execute if score @s switch.welcome matches -7.. run return run function switch:welcome/choice/loading/-4_-7
execute if score @s switch.welcome matches -11.. run return run function switch:welcome/choice/loading/-8_-11
execute if score @s switch.welcome matches -15.. run return run function switch:welcome/choice/loading/-12_-15
execute if score @s switch.welcome matches -18.. run return run function switch:welcome/choice/loading/-16_-18

