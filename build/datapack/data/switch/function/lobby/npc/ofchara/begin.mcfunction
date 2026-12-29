
#> switch:lobby/npc/ofchara/begin
#
# @executed	as @n[type=interaction,tag=switch.npc]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

function switch:lobby/npc/ofchara/thinking/open
scoreboard players set @s switch.npc.tick -21
scoreboard players set @s switch.npc.phase -1

playsound entity.villager.ambient ambient @s ~ ~ ~
playsound entity.breeze.slide ambient @s ~ ~ ~ 0.35 1.5

