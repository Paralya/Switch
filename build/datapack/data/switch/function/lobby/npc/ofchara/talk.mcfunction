
#> switch:lobby/npc/ofchara/talk
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/talks [ positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}] ]
#

execute unless entity @s[distance=..16] run return run function switch:lobby/npc/talk/stop
execute unless entity @s[distance=..6] unless score @s switch.npc.page matches 7 run function switch:lobby/npc/ofchara/close
function switch:lobby/npc/talk/advance
execute if score @s switch.npc.page matches 1 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/thinking/fr
execute if score @s switch.npc.page matches 1 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/thinking/en
execute if score @s switch.npc.page matches 2 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/which_kit/fr
execute if score @s switch.npc.page matches 2 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/which_kit/en
execute if score @s switch.npc.page matches 3 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/question/fr
execute if score @s switch.npc.page matches 3 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/question/en
execute if score @s switch.npc.page matches 4 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/favorite/fr
execute if score @s switch.npc.page matches 4 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/favorite/en
execute if score @s switch.npc.page matches 5 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/worst/fr
execute if score @s switch.npc.page matches 5 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/worst/en
execute if score @s switch.npc.page matches 6 if score @s switch.lang matches 0 run return run function switch:lobby/npc/ofchara/shop/fr
execute if score @s switch.npc.page matches 6 if score @s switch.lang matches 1 run return run function switch:lobby/npc/ofchara/shop/en
function switch:lobby/npc/ofchara/closing

