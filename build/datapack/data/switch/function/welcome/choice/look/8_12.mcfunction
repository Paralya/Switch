
#> switch:welcome/choice/look/8_12
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look
#

execute if entity @s[y_rotation=7.5..8.5] run return run function switch:welcome/choice/look/8
execute if entity @s[y_rotation=8.5..9.5] run return run function switch:welcome/choice/look/9
execute if entity @s[y_rotation=9.5..10.5] run return run function switch:welcome/choice/look/10
execute if entity @s[y_rotation=10.5..11.5] run return run function switch:welcome/choice/look/11
execute if entity @s[y_rotation=11.5..179.9] run return run function switch:welcome/choice/look/12

