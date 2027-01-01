
#> switch:lobby/npc/talk/start
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/close
#			switch:lobby/npc/fhara/close
#			switch:lobby/npc/talk/turn
#

scoreboard players set @s switch.npc.tick -1
execute store result score @s switch.npc.start run time query gametime
scoreboard players operation @s switch.npc.start %= #npc_clock switch.data

