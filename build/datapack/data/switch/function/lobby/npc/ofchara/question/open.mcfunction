
#> switch:lobby/npc/ofchara/question/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 3
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 20
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 20
function switch:lobby/npc/talk/turn

