
#> switch:lobby/npc/talk/turn
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/thinking/open
#			switch:lobby/npc/ofchara/which_kit/open
#			switch:lobby/npc/ofchara/question/open
#			switch:lobby/npc/ofchara/favorite/open
#			switch:lobby/npc/ofchara/worst/open
#			switch:lobby/npc/ofchara/shop/open
#			switch:lobby/npc/fhara/greeting/open
#			switch:lobby/npc/fhara/favorites/open
#			switch:lobby/npc/fhara/advice/open
#

function switch:lobby/npc/talk/start
scoreboard players set @s switch.npc.choice 0
playsound ui.button.click ambient @s ~ ~ ~ 0.25 1.6
playsound block.respawn_anchor.charge ambient @s ~ ~ ~ 0.3 1.2

