
#> switch:lobby/npc/ofchara/shop/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 6
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 44
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 38
function switch:lobby/npc/talk/turn

