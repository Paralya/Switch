
#> switch:lobby/npc/talk/stop
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#			switch:lobby/npc/ofchara/closing
#			switch:lobby/npc/fhara/talk
#			switch:lobby/npc/fhara/closing
#

scoreboard players set @s switch.npc.page 0
scoreboard players set @s switch.npc.hold 0
title @s actionbar ""

