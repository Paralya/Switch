
#> switch:competitive/objects/coup/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/choose
#

data modify storage switch:competitive coup set from storage switch:competitive temp.entry
scoreboard players set #voting_timer switch.data -1
scoreboard players set #reveal switch.competitive 0

# The end of the fight gives no points, even after a game that was cancelled
scoreboard players set #captured switch.competitive 1
tag @a remove switch.coupdetat
tag @s add switch.coupdetat
dialog clear @a[tag=!detached]
title @a[tag=!detached] actionbar ""

# The mode reads the names of the game in storage main coupdetat
data modify storage switch:main coupdetat set value {}
data modify storage switch:competitive temp.aimed set value {color:"yellow"}
data modify storage switch:main coupdetat.name_fr set from storage switch:competitive coup.display_name_fr.text
data modify storage switch:competitive temp.aimed.fr set from storage switch:competitive coup.display_name_fr.text
data modify storage switch:main coupdetat.name_en set from storage switch:competitive coup.display_name_en.text
data modify storage switch:competitive temp.aimed.en set from storage switch:competitive coup.display_name_en.text
data modify storage switch:competitive temp.deed set value {key:"coup",refund:0b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
execute as @a[tag=!detached] run function switch:competitive/objects/proclaim/coup
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耣","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " lance un coup d'État pour ", {"nbt": "coup.display_name_fr", "storage": "switch:competitive", "interpret": true}]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耣","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " starts a coup d'état for ", {"nbt": "coup.display_name_en", "storage": "switch:competitive", "interpret": true}]
function switch:competitive/history/refund
scoreboard players set #coup_step switch.data 0
scoreboard players set #coup_ticks switch.data 0
scoreboard players set #coup_active switch.data 1

