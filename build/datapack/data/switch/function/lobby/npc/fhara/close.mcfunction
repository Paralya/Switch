
#> switch:lobby/npc/fhara/close
#
# @executed	positioned 2.49 70.26 23.07 & as @a[scores={switch.npc.page=8..11}]
#
# @within	switch:lobby/npc/fhara/talk
#			switch:lobby/npc/fhara/on_right_click
#

scoreboard players set @s switch.npc.page 11
function switch:lobby/npc/talk/start
playsound entity.enderman.teleport ambient @s ~ ~ ~ 0.3 1.2

