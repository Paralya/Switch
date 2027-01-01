
#> switch:lobby/npc/ofchara/thinking/open
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/begin
#

scoreboard players set @s switch.npc.page 1
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 16
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 16
function switch:lobby/npc/talk/turn

