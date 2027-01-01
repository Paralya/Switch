
#> switch:lobby/npc/ofchara/which_kit/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 2
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 64
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 53
function switch:lobby/npc/talk/turn

