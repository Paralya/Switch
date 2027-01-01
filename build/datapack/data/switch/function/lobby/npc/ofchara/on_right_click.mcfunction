
#> switch:lobby/npc/ofchara/on_right_click
#
# @executed	as @n[type=interaction,tag=switch.npc.ofchara]
#
# @within	switch:lobby/npc/ofchara/summon { run: "function switch:lobby/npc/ofchara/on_right_click", executor: "source" } [ as @n[type=interaction,tag=switch.npc.ofchara] ]
#

execute if score @s switch.npc.hold matches 1.. run return run scoreboard players set @s switch.npc.hold 6
scoreboard players set @s switch.npc.hold 6

# In the middle of a dialogue: the whole text, then the next page
execute unless score @s switch.npc.page matches 1..6 run return run function switch:lobby/npc/ofchara/begin
execute if score @s switch.npc.tick < @s switch.npc.length run return run scoreboard players operation @s switch.npc.tick = @s switch.npc.length
execute if score @s switch.npc.page matches 1 if score @s switch.npc.choice matches 0 run return run function switch:lobby/npc/ofchara/which_kit/open
execute if score @s switch.npc.page matches 2 run return run function switch:lobby/npc/ofchara/question/open
execute if score @s switch.npc.page matches 3 if score @s switch.npc.choice matches 0 run return run function switch:lobby/npc/ofchara/favorite/open
execute if score @s switch.npc.page matches 3 if score @s switch.npc.choice matches 1 run return run function switch:lobby/npc/ofchara/worst/open
execute if score @s switch.npc.page matches 4 run return run function switch:lobby/npc/ofchara/shop/open
execute if score @s switch.npc.page matches 5 run return run function switch:lobby/npc/ofchara/shop/open
execute if score @s switch.npc.page matches 6 run return run function switch:lobby/npc/ofchara/close

