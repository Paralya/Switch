
#> switch:lobby/npc/talk/turn
#
# @executed	as @n[type=interaction,tag=switch.npc]
#
# @within	switch:lobby/npc/ofchara/thinking/open
#			switch:lobby/npc/ofchara/which_kit/open
#			switch:lobby/npc/ofchara/question/open
#			switch:lobby/npc/ofchara/favorite/open
#			switch:lobby/npc/ofchara/worst/open
#			switch:lobby/npc/ofchara/shop/open
#

scoreboard players set @s switch.npc.tick -1
scoreboard players set @s switch.npc.choice 0
playsound ui.button.click ambient @s ~ ~ ~ 0.25 1.6
playsound block.respawn_anchor.charge ambient @s ~ ~ ~ 0.3 1.2

