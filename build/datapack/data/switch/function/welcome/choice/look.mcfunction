
#> switch:welcome/choice/look
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/tick
#

execute if entity @s[y_rotation=-179.9..-7.5] run return run function switch:welcome/choice/look/-12_-8
execute if entity @s[y_rotation=-7.5..-2.5] run return run function switch:welcome/choice/look/-7_-3
execute if entity @s[y_rotation=-2.5..2.5] run return run function switch:welcome/choice/look/-2_2
execute if entity @s[y_rotation=2.5..7.5] run return run function switch:welcome/choice/look/3_7
execute if entity @s[y_rotation=7.5..179.9] run return run function switch:welcome/choice/look/8_12

