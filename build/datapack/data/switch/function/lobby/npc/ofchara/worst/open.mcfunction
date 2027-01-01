
#> switch:lobby/npc/ofchara/worst/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 5
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 30
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 31
function switch:lobby/npc/talk/turn

