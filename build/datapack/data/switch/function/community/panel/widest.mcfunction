
#> switch:community/panel/widest
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:community/panel/second
#

scoreboard players set #widest switch.community 0
scoreboard players operation #widest switch.community > #games switch.community
scoreboard players operation #widest switch.community > #kills switch.community
scoreboard players operation #widest switch.community > #deaths switch.community
scoreboard players operation #widest switch.community > #wins switch.community
scoreboard players operation #widest switch.community > #hours switch.community
scoreboard players operation #widest switch.community > #advancements switch.community
scoreboard players operation #widest switch.community > #ratings switch.community
scoreboard players operation #widest switch.community > #players switch.community
scoreboard players operation #widest switch.community > #online_record switch.community
scoreboard players operation #widest switch.community > #winners switch.community
scoreboard players operation #widest switch.community > #jumpers switch.community
scoreboard players operation #widest switch.community > #world_tour switch.community
scoreboard players operation #widest switch.community > #sapphires_spent switch.community
execute if score #widest switch.community matches 1.. run scoreboard players set #widest_digits switch.community 1
execute if score #widest switch.community matches 10.. run scoreboard players set #widest_digits switch.community 2
execute if score #widest switch.community matches 100.. run scoreboard players set #widest_digits switch.community 3
execute if score #widest switch.community matches 1000.. run scoreboard players set #widest_digits switch.community 4
execute if score #widest switch.community matches 10000.. run scoreboard players set #widest_digits switch.community 5
execute if score #widest switch.community matches 100000.. run scoreboard players set #widest_digits switch.community 6
execute if score #widest switch.community matches 1000000.. run scoreboard players set #widest_digits switch.community 7
execute if score #widest_digits switch.community matches 1 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 2 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 3 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 4 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 5 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 6 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}
execute if score #widest_digits switch.community matches 7 run data modify storage switch:community title set value {text:"★ Community goals ★\n",color:"gold"}

