
#> switch:welcome/choice/moment
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/tick
#

execute if score @s switch.welcome matches 0..45 run return run function switch:welcome/choice/moment/0_45
execute if score @s switch.welcome matches 46..105 run return run function switch:welcome/choice/moment/46_105
execute if score @s switch.welcome matches 112..266 run return run function switch:welcome/choice/moment/112_266
execute if score @s switch.welcome matches 273..364 run return run function switch:welcome/choice/moment/273_364
execute if score @s switch.welcome matches 365..459 run return run function switch:welcome/choice/moment/365_459
execute if score @s switch.welcome matches 462..526 run return run function switch:welcome/choice/moment/462_526

