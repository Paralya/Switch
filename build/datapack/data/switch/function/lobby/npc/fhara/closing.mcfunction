
#> switch:lobby/npc/fhara/closing
#
# @executed	positioned 2.49 70.26 23.07 & as @a[scores={switch.npc.page=8..11}]
#
# @within	switch:lobby/npc/fhara/talk
#

execute if score @s switch.npc.tick matches ..10 run return run title @s actionbar ["",{"font":"switch:dialogue/fhara","shadow_color":0,"nbt":"now.close","storage":"switch:npc","interpret":true},{"font":"switch:dialogue/spaces","shadow_color":0,"text":""}]
execute if score @s switch.npc.hold matches 0 run return run function switch:lobby/npc/talk/stop
title @s actionbar ""

