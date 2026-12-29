
#> switch:border/closing
#
# @within	switch:border/second
#

title @a[tag=!detached] times 5 40 15
title @a[tag=!detached,scores={switch.lang=0}] subtitle {"text":"La zone se referme !","color":"#FF3347"}
title @a[tag=!detached,scores={switch.lang=1}] subtitle {"text":"The zone is closing!","color":"#FF3347"}
title @a[tag=!detached] title ""
execute as @a[tag=!detached] at @s run playsound minecraft:entity.wither.spawn ambient @s ~ ~ ~ 0.3 1.4

