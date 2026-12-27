
#> switch:welcome/choice/loading
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/hint
#

execute if score @s switch.welcome matches -18.. run return run function switch:welcome/choice/loading/0_-18
execute if score @s switch.welcome matches -37.. run return run function switch:welcome/choice/loading/-19_-37
execute if score @s switch.welcome matches -168.. run return run function switch:welcome/choice/loading/-38_-168
execute if score @s switch.welcome matches -320.. run return run function switch:welcome/choice/loading/-176_-320
execute if score @s switch.welcome matches -472.. run return run function switch:welcome/choice/loading/-328_-472
execute if score @s switch.welcome matches -600.. run return run function switch:welcome/choice/loading/-480_-600

