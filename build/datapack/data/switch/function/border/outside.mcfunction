
#> switch:border/outside
#
# @within	switch:border/check
#

damage @s 2 switch:border
title @s times 0 25 5
title @s[scores={switch.lang=0}] subtitle {"text":"Revenez dans la zone !","color":"#FF3347"}
title @s[scores={switch.lang=1}] subtitle {"text":"Get back in the zone!","color":"#FF3347"}
title @s title ""
execute at @s run playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 1 0.6

