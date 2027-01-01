
#> switch:lobby/npc/fhara/favorites/open
#
# @executed	as @n[type=interaction,tag=switch.npc.fhara]
#
# @within	switch:lobby/npc/fhara/on_right_click
#

scoreboard players set @s switch.npc.page 9
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 33
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 33
function switch:lobby/npc/talk/turn

