
#> switch:lobby/npc/ofchara/close
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#			switch:lobby/npc/ofchara/on_right_click
#

scoreboard players set @s switch.npc.page 7
scoreboard players set @s switch.npc.tick -1
playsound entity.enderman.teleport ambient @s ~ ~ ~ 0.3 1.2

