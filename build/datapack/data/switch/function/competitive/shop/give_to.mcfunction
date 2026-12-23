
#> switch:competitive/shop/give_to
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/give with storage switch:competitive temp
#
# @args		receiver (unknown)
#

$execute unless data storage switch:competitive members[{group:$(receiver)}] run return fail
execute if score #value switch.competitive matches 0 run scoreboard players set #cost switch.competitive 1
execute if score #value switch.competitive matches 1 run scoreboard players set #cost switch.competitive 2
execute if score #value switch.competitive matches 2 run scoreboard players set #cost switch.competitive 3
execute if score #value switch.competitive matches 3 run scoreboard players set #cost switch.competitive 5
execute if score #value switch.competitive matches 4 run scoreboard players set #cost switch.competitive 10
execute if score #value switch.competitive matches 5 run scoreboard players set #cost switch.competitive 20
function switch:competitive/topaz/read
execute if score #cost switch.competitive > #gift switch.competitive run function switch:competitive/shop/notice/limit
execute if score #cost switch.competitive > #gift switch.competitive run return run function switch:competitive/shop/show_amounts
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/show_amounts
$scoreboard players operation #group_$(receiver) switch.competitive.topaz += #cost switch.competitive
$data modify storage switch:competitive temp.aimed set from storage switch:competitive groups.$(receiver)
function switch:competitive/shop/read_giver with storage switch:competitive temp
data modify storage switch:competitive temp.deed set value {key:"gift",refund:0b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
execute store result storage switch:competitive temp.deed.amount int 1 run scoreboard players get #cost switch.competitive
data modify storage switch:competitive temp.unit set value "points"
execute if score #cost switch.competitive matches ..1 run data modify storage switch:competitive temp.unit set value "point"
data modify storage switch:competitive temp.deed.unit set from storage switch:competitive temp.unit
function switch:competitive/history/note
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "donne ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}, "\nIl reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à votre groupe"]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "gives ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " to ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}, "\nYour group has ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left"]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 0.35 1.1
$scoreboard players set #group switch.competitive $(receiver)
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"nbt": "temp.giver.label_fr", "storage": "switch:competitive", "interpret": true}, " vous donne ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"nbt": "temp.giver.label_en", "storage": "switch:competitive", "interpret": true}, " gives you ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 0.5 1.4
function switch:competitive/shop/show_amounts

