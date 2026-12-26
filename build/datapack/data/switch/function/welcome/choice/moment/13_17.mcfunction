
#> switch:welcome/choice/moment/13_17
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_45
#

execute if score @s switch.welcome matches 13..13 run return run function switch:welcome/choice/moment/13
execute if score @s switch.welcome matches 14..14 run return run function switch:welcome/choice/moment/14
execute if score @s switch.welcome matches 15..15 run return run function switch:welcome/choice/moment/15
execute if score @s switch.welcome matches 17..17 run return run function switch:welcome/choice/moment/17

