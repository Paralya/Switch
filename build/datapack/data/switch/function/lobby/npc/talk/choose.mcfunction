
#> switch:lobby/npc/talk/choose
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/question/fr
#			switch:lobby/npc/ofchara/question/en
#			switch:lobby/npc/fhara/greeting/fr
#			switch:lobby/npc/fhara/greeting/en
#

execute store result score #slot switch.data run data get entity @s SelectedItemSlot
execute if score @s switch.npc.tick <= @s switch.npc.length run scoreboard players operation @s switch.npc.slot = #slot switch.data
execute if score #slot switch.data = @s switch.npc.slot run return 0
scoreboard players operation @s switch.npc.slot = #slot switch.data
scoreboard players add @s switch.npc.choice 1
execute if score @s switch.npc.choice matches 2.. run scoreboard players set @s switch.npc.choice 0
playsound ui.button.click ambient @s ~ ~ ~ 0.2 2

