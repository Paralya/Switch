
#> switch:modes/_common/process_end/winner_title
#
# @executed	as @a[tag=switch.end_winner]
#
# @within	switch:modes/_common/process_end/stage [ as @a[tag=switch.end_winner] ]
#

execute store result score #health switch.data run data get entity @s Health
title @a[tag=!detached] times 10 60 20
title @a[tag=!detached,scores={switch.lang=0}] subtitle ["",{"score":{"name":"#health","objective":"switch.data"},"color":"#FFE60A"},{"text":" points de vie restants"}]
title @a[tag=!detached,scores={switch.lang=1}] subtitle ["",{"score":{"name":"#health","objective":"switch.data"},"color":"#FFE60A"},{"text":" health points left"}]
title @a[tag=!detached] title {"selector":"@s","color":"#FFE60A","bold":true}

