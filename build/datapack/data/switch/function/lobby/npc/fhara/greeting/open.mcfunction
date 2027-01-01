
#> switch:lobby/npc/fhara/greeting/open
#
# @executed	as @n[type=interaction,tag=switch.npc.fhara]
#
# @within	switch:lobby/npc/fhara/begin
#

scoreboard players set @s switch.npc.page 8
execute if score @s switch.lang matches 0 run scoreboard players set @s switch.npc.length 26
execute if score @s switch.lang matches 1 run scoreboard players set @s switch.npc.length 27
function switch:lobby/npc/talk/turn

