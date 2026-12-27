
#> switch:welcome/choice/loading/0_-3
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/loading/0_-18
#

execute if score @s switch.welcome matches 0.. run return run function switch:welcome/choice/loading/0
execute if score @s switch.welcome matches -1.. run return run function switch:welcome/choice/loading/-1
execute if score @s switch.welcome matches -2.. run return run function switch:welcome/choice/loading/-2
execute if score @s switch.welcome matches -3.. run return run function switch:welcome/choice/loading/-3

