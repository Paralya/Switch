
#> switch:competitive/objects/use_halve_slot
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_halve with storage switch:competitive temp
#
# @args		slot (unknown)
#

$scoreboard players operation #taken switch.competitive = #halve_$(slot) switch.competitive
execute if score #taken switch.competitive matches 1.. run function switch:competitive/objects/notice/halve
execute if score #taken switch.competitive matches 1.. run return run function switch:competitive/objects/main
$scoreboard players operation #halve_$(slot) switch.competitive = @s switch.competitive.group
function switch:competitive/objects/read_game with storage switch:competitive temp
data modify storage switch:competitive temp.deed set value {key:"halve",refund:1b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耥","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "divise par 2 les votes de "}, {"nbt": "temp.aimed.fr", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耥","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "halves the votes of "}, {"nbt": "temp.aimed.en", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.enchantment_table.use ambient @s ~ ~ ~ 0.5 1.3
dialog clear @s

