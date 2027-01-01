
#> switch:lobby/npc/fhara/on_right_click
#
# @executed	as @n[type=interaction,tag=switch.npc.fhara]
#
# @within	switch:lobby/npc/fhara/summon { run: "function switch:lobby/npc/fhara/on_right_click", executor: "source" } [ as @n[type=interaction,tag=switch.npc.fhara] ]
#

execute if score @s switch.npc.hold matches 1.. run return run scoreboard players set @s switch.npc.hold 6
scoreboard players set @s switch.npc.hold 6

# In the middle of a dialogue: the whole text, then the next page
execute unless score @s switch.npc.page matches 8..10 run return run function switch:lobby/npc/fhara/begin
execute if score @s switch.npc.tick < @s switch.npc.length run return run scoreboard players operation @s switch.npc.tick = @s switch.npc.length
execute if score @s switch.npc.page matches 8 if score @s switch.npc.choice matches 0 run return run function switch:lobby/npc/fhara/favorites/open
execute if score @s switch.npc.page matches 8 if score @s switch.npc.choice matches 1 run return run function switch:lobby/npc/fhara/advice/open
execute if score @s switch.npc.page matches 9 run return run function switch:lobby/npc/fhara/close
execute if score @s switch.npc.page matches 10 run return run function switch:lobby/npc/fhara/close

