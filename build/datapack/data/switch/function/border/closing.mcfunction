
#> switch:border/closing
#
# @within	switch:border/second
#

execute as @e[type=item_display,tag=switch.border] run data modify entity @s item.components."minecraft:custom_model_data".colors[0] set value 16777215
title @a[tag=!detached] times 5 40 15
title @a[tag=!detached,scores={switch.lang=0}] subtitle {"text":"La zone se referme !","color":"#FF3347"}
title @a[tag=!detached,scores={switch.lang=1}] subtitle {"text":"The zone is closing!","color":"#FF3347"}
title @a[tag=!detached] title ""
execute as @a[tag=!detached] at @s run playsound minecraft:entity.wither.spawn ambient @s ~ ~ ~ 0.3 1.4

