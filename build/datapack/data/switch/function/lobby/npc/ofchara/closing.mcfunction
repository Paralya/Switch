
#> switch:lobby/npc/ofchara/closing
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#

execute if score @s switch.npc.tick matches 0 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 1 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 2 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 3 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 4 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 5 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 6 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 7 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 8 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.tick matches 9 run return run title @s actionbar ["",{"font":"switch:dialogue/ofchara","color":"#FFFFFF","shadow_color":0,"text":""},{"font":"switch:dialogue/box","color":"#FFFFFF","shadow_color":0,"text":""}]
execute if score @s switch.npc.hold matches 0 run return run function switch:lobby/npc/talk/stop
title @s actionbar ""

