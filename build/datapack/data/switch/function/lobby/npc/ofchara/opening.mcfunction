
#> switch:lobby/npc/ofchara/opening
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/thinking/fr
#			switch:lobby/npc/ofchara/thinking/en
#

execute if score @s switch.npc.tick matches -20 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -19 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -18 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -17 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -16 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -15 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -14 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -13 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -12 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -11 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -10 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches -9 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
title @s actionbar ["",{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"nbt":"now.box","storage":"switch:npc","interpret":true},{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"nbt":"now.face","storage":"switch:npc","interpret":true},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]

