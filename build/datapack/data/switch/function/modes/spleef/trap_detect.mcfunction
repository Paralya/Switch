
#> switch:modes/spleef/trap_detect
#
# @executed	as @a[tag=!detached,gamemode=survival] & at @s
#
# @within	switch:modes/spleef/tick [ as @a[tag=!detached,gamemode=survival] & at @s ]
#

scoreboard players set @s switch.temp.trapped_timer 40
execute align xyz positioned ~.5 ~.5 ~.5 store result score @s switch.temp.trapper run scoreboard players get @n[type=marker,tag=switch.spleef_powder,distance=...1] switch.id
title @s[scores={switch.lang=0}] actionbar {"text":"⚠ Piégé dans de la neige poudreuse !","color":"#00E5FF"}
title @s[scores={switch.lang=1}] actionbar {"text":"⚠ Stuck in powder snow!","color":"#00E5FF"}

