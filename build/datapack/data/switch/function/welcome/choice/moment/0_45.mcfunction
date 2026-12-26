
#> switch:welcome/choice/moment/0_45
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment
#

execute if score @s switch.welcome matches 0..11 run return run function switch:welcome/choice/moment/0_11
execute if score @s switch.welcome matches 13..17 run return run function switch:welcome/choice/moment/13_17
execute if score @s switch.welcome matches 19..25 run return run function switch:welcome/choice/moment/19_25
execute if score @s switch.welcome matches 27..31 run return run function switch:welcome/choice/moment/27_31
execute if score @s switch.welcome matches 33..42 run return run function switch:welcome/choice/moment/33_42
execute if score @s switch.welcome matches 43..45 run return run function switch:welcome/choice/moment/43_45

