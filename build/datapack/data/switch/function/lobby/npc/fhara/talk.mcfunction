
#> switch:lobby/npc/fhara/talk
#
# @executed	positioned 2.49 70.26 23.07 & as @a[scores={switch.npc.page=8..11}]
#
# @within	switch:lobby/npc/talks [ positioned 2.49 70.26 23.07 & as @a[scores={switch.npc.page=8..11}] ]
#

execute unless entity @s[distance=..16] run return run function switch:lobby/npc/talk/stop
execute unless entity @s[distance=..6] unless score @s switch.npc.page matches 11 run function switch:lobby/npc/fhara/close
function switch:lobby/npc/talk/advance
execute if score @s switch.npc.page matches 8 if score @s switch.lang matches 0 run return run function switch:lobby/npc/fhara/greeting/fr
execute if score @s switch.npc.page matches 8 if score @s switch.lang matches 1 run return run function switch:lobby/npc/fhara/greeting/en
execute if score @s switch.npc.page matches 9 if score @s switch.lang matches 0 run return run function switch:lobby/npc/fhara/favorites/fr
execute if score @s switch.npc.page matches 9 if score @s switch.lang matches 1 run return run function switch:lobby/npc/fhara/favorites/en
execute if score @s switch.npc.page matches 10 if score @s switch.lang matches 0 run return run function switch:lobby/npc/fhara/advice/fr
execute if score @s switch.npc.page matches 10 if score @s switch.lang matches 1 run return run function switch:lobby/npc/fhara/advice/en
function switch:lobby/npc/fhara/closing

