
#> switch:lobby/npc/fhara/advice/open
#
# @executed	as @n[type=interaction,tag=switch.npc.fhara]
#
# @within	switch:lobby/npc/fhara/on_right_click
#

scoreboard players set @s switch.npc.page 10
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 27
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 28
function switch:lobby/npc/talk/turn

