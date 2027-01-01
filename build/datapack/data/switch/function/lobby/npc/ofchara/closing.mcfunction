
#> switch:lobby/npc/ofchara/closing
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#

execute if score @s switch.npc.tick matches ..10 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","shadow_color":0,"nbt":"now.close","storage":"switch:npc","interpret":true},{"font":"switch:dialogue/spaces","shadow_color":0,"text":""}]
execute if score @s switch.npc.hold matches 0 run return run function switch:lobby/npc/talk/stop
title @s actionbar ""

