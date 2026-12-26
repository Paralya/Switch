
#> switch:modes/_common/process_end/winner_health
#
# @executed	as @a[tag=switch.end_winner]
#
# @within	switch:modes/_common/process_end/winner_title
#

execute store result score #health switch.data run data get entity @s Health
title @a[tag=!detached,scores={switch.lang=0}] subtitle ["",{"score":{"name":"#health","objective":"switch.data"},"color":"#FFE60A"},{"text":" points de vie restants"}]
title @a[tag=!detached,scores={switch.lang=1}] subtitle ["",{"score":{"name":"#health","objective":"switch.data"},"color":"#FFE60A"},{"text":" health points left"}]

