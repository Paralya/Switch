
#> switch:lobby/npc/fhara/begin
#
# @executed	as @n[type=interaction,tag=switch.npc.fhara]
#
# @within	switch:lobby/npc/fhara/on_right_click
#

function switch:lobby/npc/fhara/greeting/open
scoreboard players set @s switch.npc.tick -21
advancement grant @s only switch:visible/105

playsound entity.villager.ambient ambient @s ~ ~ ~
playsound entity.breeze.slide ambient @s ~ ~ ~ 0.35 1.5

