
#> switch:lobby/npc/talks
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:lobby/tick
#

execute positioned -22 69.8 3 as @a[scores={switch.npc.page=1..7}] run function switch:lobby/npc/ofchara/talk

execute positioned 2.49 70.26 23.07 as @a[scores={switch.npc.page=8..11}] run function switch:lobby/npc/fhara/talk

