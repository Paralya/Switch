
#> switch:lobby/npc/ofchara/favorite/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 4
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 53
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 46
function switch:lobby/npc/talk/turn

