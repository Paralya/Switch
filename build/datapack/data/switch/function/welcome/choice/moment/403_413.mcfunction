
#> switch:welcome/choice/moment/403_413
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/365_459
#

execute if score @s switch.welcome matches 403..403 run return run function switch:welcome/choice/moment/403
execute if score @s switch.welcome matches 406..406 run return run function switch:welcome/choice/moment/406
execute if score @s switch.welcome matches 410..410 run return run function switch:welcome/choice/moment/410
execute if score @s switch.welcome matches 413..413 run return run function switch:welcome/choice/moment/413

