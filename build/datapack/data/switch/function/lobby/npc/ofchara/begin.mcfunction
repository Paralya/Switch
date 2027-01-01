
#> switch:lobby/npc/ofchara/begin
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/on_right_click
#

function switch:lobby/npc/ofchara/thinking/open
scoreboard players set @s switch.npc.tick -21
advancement grant @s only switch:visible/105

playsound entity.villager.ambient ambient @s ~ ~ ~
playsound entity.breeze.slide ambient @s ~ ~ ~ 0.35 1.5

