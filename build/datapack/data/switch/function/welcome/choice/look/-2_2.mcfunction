
#> switch:welcome/choice/look/-2_2
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look
#

execute if entity @s[y_rotation=-2.5..-1.5] run return run function switch:welcome/choice/look/-2
execute if entity @s[y_rotation=-1.5..-0.5] run return run function switch:welcome/choice/look/-1
execute if entity @s[y_rotation=-0.5..0.5] run return run function switch:welcome/choice/look/0
execute if entity @s[y_rotation=0.5..1.5] run return run function switch:welcome/choice/look/1
execute if entity @s[y_rotation=1.5..2.5] run return run function switch:welcome/choice/look/2

