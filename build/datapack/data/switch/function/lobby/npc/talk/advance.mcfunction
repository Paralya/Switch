
#> switch:lobby/npc/talk/advance
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#

scoreboard players add @s switch.npc.tick 1
scoreboard players add @s switch.npc.phase 1
execute if score @s switch.npc.tick matches 1..14 run scoreboard players add @s switch.npc.phase 2
execute if score @s switch.npc.phase matches 152.. run scoreboard players remove @s switch.npc.phase 152
execute if score @s switch.npc.hold matches 1.. run scoreboard players remove @s switch.npc.hold 1
execute store result storage switch:npc phase int 1 run scoreboard players get @s switch.npc.phase
function switch:lobby/npc/talk/read_loop with storage switch:npc

